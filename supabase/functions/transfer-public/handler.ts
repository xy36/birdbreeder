/**
 * Public lookup of a transfer for the page `/t/<code>` (package 3.4).
 *
 * `GET ?code=…&action=preview` returns the preview the seller's app made and
 * a short-lived link to the preview photo. `action=download` returns a
 * short-lived link to the package and marks the transfer as accepted by
 * file (B-35). Callers are counted per address (B-64).
 */

/** What the database tells about an open transfer. */
export interface PublicTransfer {
  preview: Record<string, unknown>;
  price: number | null;
  currency: string | null;
  expires_at: string;
  package_path: string;
  preview_path: string;
}

/** The services the handler needs, swapped for fakes in tests. */
export interface Deps {
  /** Finds an open transfer; with `download` it is marked accepted. */
  lookup(code: string, download: boolean): Promise<PublicTransfer | null>;
  /** Counts a call under `key`; false once the limit is reached. */
  allow(key: string): Promise<boolean>;
  /** A link to `path` in the bucket `transfers`, valid for `seconds`. */
  signedUrl(path: string, seconds: number): Promise<string | null>;
}

const linkSeconds = 600;
const codePattern = /^[A-Za-z0-9-]{8,16}$/;

const headers = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Methods": "GET, OPTIONS",
  "Content-Type": "application/json",
  "Cache-Control": "no-store",
};

function answer(status: number, body: unknown): Response {
  return new Response(JSON.stringify(body), { status, headers });
}

function caller(req: Request): string {
  const forwarded = req.headers.get("x-forwarded-for") ?? "";
  return forwarded.split(",")[0].trim() || "unknown";
}

/** Answers one request. */
export async function handle(req: Request, deps: Deps): Promise<Response> {
  if (req.method === "OPTIONS") return new Response(null, { headers });
  if (req.method !== "GET") return answer(405, { error: "method" });

  const params = new URL(req.url).searchParams;
  const code = params.get("code") ?? "";
  const action = params.get("action") ?? "preview";
  if (!codePattern.test(code) || !["preview", "download"].includes(action)) {
    return answer(400, { error: "bad_request" });
  }
  if (!(await deps.allow(`transfer-public:${caller(req)}`))) {
    return answer(429, { error: "rate_limited" });
  }

  const transfer = await deps.lookup(code, false);
  if (transfer === null) return answer(404, { error: "not_found" });

  if (action === "preview") {
    return answer(200, {
      preview: transfer.preview,
      price: transfer.price,
      currency: transfer.currency,
      expires_at: transfer.expires_at,
      preview_url: await deps.signedUrl(transfer.preview_path, linkSeconds),
    });
  }

  // Sign first: a transfer only counts as taken once the link exists.
  const packageUrl = await deps.signedUrl(transfer.package_path, linkSeconds);
  if (packageUrl === null) return answer(404, { error: "no_package" });
  if ((await deps.lookup(code, true)) === null) {
    return answer(404, { error: "not_found" });
  }
  return answer(200, { package_url: packageUrl });
}
