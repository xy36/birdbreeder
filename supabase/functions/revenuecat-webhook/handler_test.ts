import { assertEquals } from "jsr:@std/assert@1";
import { type Deps, handle } from "./handler.ts";

function fakes(options: { fail?: boolean; applySandbox?: boolean } = {}) {
  const calls: { id: unknown; applyPlan: boolean }[] = [];
  const deps: Deps = {
    secret: "hook-secret",
    applySandbox: options.applySandbox ?? false,
    apply: (event, applyPlan) => {
      if (options.fail) return Promise.reject(new Error("down"));
      calls.push({ id: event.id, applyPlan });
      return Promise.resolve("applied");
    },
    warn: () => {},
  };
  return { deps, calls };
}

const post = (body: unknown, auth?: string) =>
  new Request("http://localhost/revenuecat-webhook", {
    method: "POST",
    headers: auth ? { Authorization: auth } : {},
    body: JSON.stringify(body),
  });

const purchase = (environment = "PRODUCTION") => ({
  api_version: "1.0",
  event: { id: "evt-1", type: "INITIAL_PURCHASE", environment },
});

Deno.test("refuses calls without the webhook secret", async () => {
  const { deps, calls } = fakes();
  assertEquals((await handle(post(purchase()), deps)).status, 401);
  assertEquals((await handle(post(purchase(), "wrong"), deps)).status, 401);
  assertEquals(calls.length, 0);
});

Deno.test("refuses everything when no secret is configured", async () => {
  const { deps } = fakes();
  deps.secret = "";
  assertEquals((await handle(post(purchase(), ""), deps)).status, 401);
  assertEquals((await handle(post(purchase(), "Bearer "), deps)).status, 401);
});

Deno.test("accepts the secret with or without Bearer", async () => {
  const { deps, calls } = fakes();
  assertEquals(
    (await handle(post(purchase(), "hook-secret"), deps)).status,
    200,
  );
  assertEquals(
    (await handle(post(purchase(), "Bearer hook-secret"), deps)).status,
    200,
  );
  assertEquals(calls, [
    { id: "evt-1", applyPlan: true },
    { id: "evt-1", applyPlan: true },
  ]);
});

Deno.test("logs sandbox events without changing plans on prod", async () => {
  const { deps, calls } = fakes();
  await handle(post(purchase("SANDBOX"), "hook-secret"), deps);
  assertEquals(calls, [{ id: "evt-1", applyPlan: false }]);
});

Deno.test("applies sandbox events where allowed", async () => {
  const { deps, calls } = fakes({ applySandbox: true });
  await handle(post(purchase("SANDBOX"), "hook-secret"), deps);
  assertEquals(calls, [{ id: "evt-1", applyPlan: true }]);
});

Deno.test("rejects bodies without an event id", async () => {
  const { deps, calls } = fakes();
  assertEquals((await handle(post({}, "hook-secret"), deps)).status, 400);
  assertEquals(
    (await handle(post({ event: { type: "TEST" } }, "hook-secret"), deps))
      .status,
    400,
  );
  const broken = new Request("http://localhost/", {
    method: "POST",
    headers: { Authorization: "hook-secret" },
    body: "{",
  });
  assertEquals((await handle(broken, deps)).status, 400);
  assertEquals(calls.length, 0);
});

Deno.test("answers 500 so RevenueCat retries when the database fails", async () => {
  const { deps } = fakes({ fail: true });
  assertEquals(
    (await handle(post(purchase(), "hook-secret"), deps)).status,
    500,
  );
});

Deno.test("only takes POST", async () => {
  const { deps } = fakes();
  const get = new Request("http://localhost/", {
    headers: { Authorization: "hook-secret" },
  });
  assertEquals((await handle(get, deps)).status, 405);
});
