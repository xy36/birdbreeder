import { assertEquals } from "jsr:@std/assert@1";
import { type Deps, handle } from "./handler.ts";

function fakes(overrides: Partial<Deps> = {}) {
  const calls: string[] = [];
  const deps: Deps = {
    userId: (token) => Promise.resolve(token === "good" ? "u1" : null),
    allow: (key) => {
      calls.push(`allow ${key}`);
      return Promise.resolve(true);
    },
    files: () =>
      Promise.resolve([
        { bucket: "transfers", path: "t1/package.bbpass.zip" },
        { bucket: "transfers", path: "t1/preview.jpg" },
      ]),
    remove: (bucket, paths) => {
      calls.push(`remove ${bucket} ${paths.join(",")}`);
      return Promise.resolve();
    },
    deleteUser: (id) => {
      calls.push(`delete ${id}`);
      return Promise.resolve();
    },
    warn: (message) => calls.push(`warn ${message}`),
    ...overrides,
  };
  return { deps, calls };
}

const post = (token?: string) =>
  new Request("http://localhost/account-delete", {
    method: "POST",
    headers: token ? { Authorization: `Bearer ${token}` } : {},
  });

Deno.test("deletes files, then the user", async () => {
  const { deps, calls } = fakes();
  const response = await handle(post("good"), deps);
  assertEquals(response.status, 200);
  assertEquals(await response.json(), {
    deleted: true,
    cancel_store_subscription: true,
  });
  assertEquals(calls, [
    "allow account-delete:u1",
    "remove transfers t1/package.bbpass.zip,t1/preview.jpg",
    "delete u1",
  ]);
});

Deno.test("rejects a missing or invalid token", async () => {
  const { deps, calls } = fakes();
  assertEquals((await handle(post(), deps)).status, 401);
  assertEquals((await handle(post("bad"), deps)).status, 401);
  assertEquals(calls, []);
});

Deno.test("only accepts POST", async () => {
  const { deps } = fakes();
  const response = await handle(
    new Request("http://localhost/account-delete"),
    deps,
  );
  assertEquals(response.status, 405);
  await response.body?.cancel();
});

Deno.test("answers the CORS preflight", async () => {
  const { deps } = fakes();
  const response = await handle(
    new Request("http://localhost/account-delete", { method: "OPTIONS" }),
    deps,
  );
  assertEquals(response.status, 200);
  assertEquals(
    response.headers.get("access-control-allow-methods"),
    "POST, OPTIONS",
  );
  // The app names the region; a browser asks for leave first.
  assertEquals(
    response.headers.get("access-control-allow-headers")?.includes("x-region"),
    true,
  );
});

Deno.test("stops at the rate limit before deleting anything", async () => {
  const { deps, calls } = fakes({ allow: () => Promise.resolve(false) });
  const response = await handle(post("good"), deps);
  assertEquals(response.status, 429);
  await response.body?.cancel();
  assertEquals(calls, []);
});

Deno.test("still deletes the user when storage fails", async () => {
  const { deps, calls } = fakes({
    remove: () => Promise.reject(new Error("storage down")),
  });
  const response = await handle(post("good"), deps);
  assertEquals(response.status, 200);
  await response.body?.cancel();
  assertEquals(calls, [
    "allow account-delete:u1",
    "warn could not remove 2 files from transfers",
    "delete u1",
  ]);
});
