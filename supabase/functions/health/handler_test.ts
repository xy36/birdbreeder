import { assertEquals } from "jsr:@std/assert@1";
import { type Deps, handle, type Report } from "./handler.ts";

function fakes(report: Report | Error) {
  const warnings: string[] = [];
  const deps: Deps = {
    report: () =>
      report instanceof Error
        ? Promise.reject(report)
        : Promise.resolve(report),
    warn: (message) => warnings.push(message),
  };
  return { deps, warnings };
}

const get = () => new Request("http://localhost/health");
const check = (ok: boolean) => ({
  name: "failed_jobs",
  ok,
  value: 0,
  limit: 0,
});

Deno.test("answers 200 while every check is ok", async () => {
  const { deps } = fakes({ ok: true, checks: [check(true)] });
  const response = await handle(get(), deps);
  assertEquals(response.status, 200);
  assertEquals((await response.json()).checks.length, 1);
});

Deno.test("answers 503 when a check needs attention", async () => {
  const { deps } = fakes({ ok: false, checks: [check(false)] });
  assertEquals((await handle(get(), deps)).status, 503);
});

Deno.test("answers 503 and logs when the database is unreachable", async () => {
  const { deps, warnings } = fakes(new Error("down"));
  const response = await handle(get(), deps);
  assertEquals(response.status, 503);
  assertEquals(await response.json(), { ok: false, error: "database" });
  assertEquals(warnings.length, 1);
});

Deno.test("accepts only GET", async () => {
  const { deps } = fakes({ ok: true, checks: [] });
  const post = new Request("http://localhost/health", { method: "POST" });
  assertEquals((await handle(post, deps)).status, 405);
});
