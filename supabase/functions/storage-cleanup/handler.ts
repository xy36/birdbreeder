/**
 * Removes the files queued in `storage_cleanup` (package 4.3).
 *
 * Internal: only a caller with the service role key may run it, such as a
 * scheduled job. Each run takes the oldest queued paths, removes them from
 * their bucket in batches and drops the removed ones from the queue. Paths
 * whose removal fails stay queued for the next run.
 */

/** A queued file. */
export interface Queued {
  bucket: string;
  path: string;
}

/** The services the handler needs, swapped for fakes in tests. */
export interface Deps {
  /** The service role key callers must present. */
  serviceKey: string;
  /** The next [max] queued files, oldest first. */
  next(max: number): Promise<Queued[]>;
  /** Removes [paths] from [bucket]; throws when the storage call fails. */
  remove(bucket: string, paths: string[]): Promise<void>;
  /** Drops [paths] of [bucket] from the queue. */
  done(bucket: string, paths: string[]): Promise<void>;
  /** Logs a removal that failed and is retried later. */
  warn(message: string, error: unknown): void;
}

/** Paths taken per run. */
export const perRun = 1000;

/** Paths removed per storage call. */
export const perBatch = 100;

const headers = {
  "Content-Type": "application/json",
  "Cache-Control": "no-store",
};

function answer(status: number, body: unknown): Response {
  return new Response(JSON.stringify(body), { status, headers });
}

function authorized(req: Request, serviceKey: string): boolean {
  const value = req.headers.get("authorization") ?? "";
  return serviceKey.length > 0 && value === `Bearer ${serviceKey}`;
}

/** Answers one request. */
export async function handle(req: Request, deps: Deps): Promise<Response> {
  if (req.method !== "POST") return answer(405, { error: "method" });
  if (!authorized(req, deps.serviceKey)) {
    return answer(401, { error: "unauthorized" });
  }

  const buckets = new Map<string, string[]>();
  for (const file of await deps.next(perRun)) {
    buckets.set(file.bucket, [...(buckets.get(file.bucket) ?? []), file.path]);
  }
  let removed = 0;
  let failed = 0;
  for (const [bucket, paths] of buckets) {
    for (let i = 0; i < paths.length; i += perBatch) {
      const batch = paths.slice(i, i + perBatch);
      try {
        await deps.remove(bucket, batch);
        await deps.done(bucket, batch);
        removed += batch.length;
      } catch (error) {
        failed += batch.length;
        deps.warn(
          `could not remove ${batch.length} files from ${bucket}`,
          error,
        );
      }
    }
  }
  return answer(200, { removed, failed });
}
