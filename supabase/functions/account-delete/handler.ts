/**
 * Deletes the caller's account with all of its server data (package 3.3).
 *
 * `POST` with the user's access token. The function looks the user up from
 * the token, removes the storage objects of their workspaces, then deletes
 * the auth user; the database cascades to profile, devices, workspaces and
 * every business row. A store subscription is not touched: the answer tells
 * the app to point the user to the store.
 */

/** The services the handler needs, swapped for fakes in tests. */
export interface Deps {
  /** The id of the user behind [token], or null for an invalid token. */
  userId(token: string): Promise<string | null>;
  /** Counts a call under `key`; false once the limit is reached. */
  allow(key: string): Promise<boolean>;
  /** Storage objects of the user's workspaces, already queued for cleanup. */
  files(userId: string): Promise<{ bucket: string; path: string }[]>;
  /** Removes [paths] from [bucket]; throws when the storage call fails. */
  remove(bucket: string, paths: string[]): Promise<void>;
  /** Deletes the auth user, which cascades to all of their rows. */
  deleteUser(userId: string): Promise<void>;
  /** Logs a problem that does not stop the deletion. */
  warn(message: string, error: unknown): void;
}

const headers = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
  "Access-Control-Allow-Headers":
    "authorization, apikey, content-type, x-client-info, x-region",
  "Content-Type": "application/json",
  "Cache-Control": "no-store",
};

function answer(status: number, body: unknown): Response {
  return new Response(JSON.stringify(body), { status, headers });
}

function bearer(req: Request): string | null {
  const value = req.headers.get("authorization") ?? "";
  const match = /^Bearer\s+(.+)$/i.exec(value);
  return match ? match[1] : null;
}

async function removeFiles(
  deps: Deps,
  files: { bucket: string; path: string }[],
) {
  const buckets = new Map<string, string[]>();
  for (const file of files) {
    buckets.set(file.bucket, [...(buckets.get(file.bucket) ?? []), file.path]);
  }
  for (const [bucket, paths] of buckets) {
    try {
      await deps.remove(bucket, paths);
    } catch (error) {
      // The paths stay in storage_cleanup and are removed later.
      deps.warn(`could not remove ${paths.length} files from ${bucket}`, error);
    }
  }
}

/** Answers one request. */
export async function handle(req: Request, deps: Deps): Promise<Response> {
  if (req.method === "OPTIONS") return new Response(null, { headers });
  if (req.method !== "POST") return answer(405, { error: "method" });

  const token = bearer(req);
  const userId = token ? await deps.userId(token) : null;
  if (!userId) return answer(401, { error: "unauthorized" });
  if (!(await deps.allow(`account-delete:${userId}`))) {
    return answer(429, { error: "rate_limited" });
  }

  await removeFiles(deps, await deps.files(userId));
  await deps.deleteUser(userId);
  return answer(200, { deleted: true, cancel_store_subscription: true });
}
