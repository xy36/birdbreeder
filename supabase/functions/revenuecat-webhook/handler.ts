/**
 * Receives RevenueCat webhooks and updates the buyer's plan (package 4.5).
 *
 * RevenueCat sends the value set as "Authorization header" in its dashboard;
 * the same value lives in the secret `REVENUECAT_WEBHOOK_SECRET`. Each event
 * goes to the database function `apply_subscription_event`, which records it
 * once and applies it in order (chapter 04).
 *
 * Answers 200 for every event the database took, including duplicates and
 * events about unknown users, so RevenueCat does not resend them. A database
 * error answers 500 and RevenueCat retries later.
 */

/** The services the handler needs, swapped for fakes in tests. */
export interface Deps {
  /** The secret RevenueCat must send; empty refuses every call. */
  secret: string;
  /** Whether sandbox purchases change plans (dev yes, prod no). */
  applySandbox: boolean;
  /** Records and applies one event; returns the database's verdict. */
  apply(event: Record<string, unknown>, applyPlan: boolean): Promise<string>;
  /** Logs a failure. */
  warn(message: string, error?: unknown): void;
}

const headers = {
  "Content-Type": "application/json",
  "Cache-Control": "no-store",
};

function answer(status: number, body: unknown): Response {
  return new Response(JSON.stringify(body), { status, headers });
}

/** Compares in constant time, so the secret cannot be guessed by timing. */
function sameSecret(given: string, expected: string): boolean {
  const a = new TextEncoder().encode(given);
  const b = new TextEncoder().encode(expected);
  let diff = a.length ^ b.length;
  for (let i = 0; i < b.length; i++) diff |= (a[i] ?? 0) ^ b[i];
  return diff === 0;
}

function authorized(req: Request, secret: string): boolean {
  if (secret.length === 0) return false;
  const value = req.headers.get("authorization") ?? "";
  return sameSecret(value, secret) || sameSecret(value, `Bearer ${secret}`);
}

/** Answers one request. */
export async function handle(req: Request, deps: Deps): Promise<Response> {
  if (req.method !== "POST") return answer(405, { error: "method" });
  if (!authorized(req, deps.secret)) {
    return answer(401, { error: "unauthorized" });
  }

  let event: Record<string, unknown>;
  try {
    const body = await req.json();
    event = body?.event;
  } catch {
    return answer(400, { error: "body" });
  }
  if (typeof event !== "object" || event === null || !event.id) {
    return answer(400, { error: "event" });
  }

  const sandbox = event.environment === "SANDBOX";
  try {
    const result = await deps.apply(event, !sandbox || deps.applySandbox);
    return answer(200, { result });
  } catch (error) {
    deps.warn(`could not apply event ${event.id}`, error);
    return answer(500, { error: "database" });
  }
}
