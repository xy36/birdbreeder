/**
 * Reports whether the server needs attention (package 4.8).
 *
 * Public, so an uptime check can call it without a key: it answers only
 * counts and sizes from `health_report()`, never user data. The status is
 * 200 while every check is ok and 503 otherwise, also when the database
 * cannot be reached, so a monitor needs to read nothing but the status.
 */

/** One check of the report. */
export interface Check {
  name: string;
  ok: boolean;
  value: number;
  limit: number | null;
}

/** The database's answer. */
export interface Report {
  ok: boolean;
  checks: Check[];
}

/** The services the handler needs, swapped for fakes in tests. */
export interface Deps {
  /** Runs `health_report()`; throws when the database is unreachable. */
  report(): Promise<Report>;
  /** Logs a failed report. */
  warn(message: string, error: unknown): void;
}

const headers = {
  "Content-Type": "application/json",
  "Cache-Control": "no-store",
};

function answer(status: number, body: unknown): Response {
  return new Response(JSON.stringify(body), { status, headers });
}

/** Answers one request. */
export async function handle(req: Request, deps: Deps): Promise<Response> {
  if (req.method !== "GET") return answer(405, { error: "method" });
  try {
    const report = await deps.report();
    return answer(report.ok ? 200 : 503, report);
  } catch (error) {
    deps.warn("health report failed", error);
    return answer(503, { ok: false, error: "database" });
  }
}
