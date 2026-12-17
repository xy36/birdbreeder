/**
 * The health report end to end against the local Supabase. Skipped unless
 * SUPABASE_URL and SUPABASE_SERVICE_ROLE_KEY are set (see supabase/README.md).
 */
import { assertEquals } from "jsr:@std/assert@1";
import { supabaseDeps } from "./deps.ts";
import { handle } from "./handler.ts";

const url = Deno.env.get("SUPABASE_URL");
const service = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY");

Deno.test({
  name: "the report lists every check with a status",
  ignore: !url || !service,
  sanitizeOps: false,
  sanitizeResources: false,
  async fn() {
    const response = await handle(
      new Request("http://localhost/health"),
      supabaseDeps(url!, service!),
    );
    const body = await response.json();
    assertEquals(
      body.checks.map((c: { name: string }) => c.name),
      [
        "failed_jobs",
        "storage_cleanup_backlog",
        "mail_backlog",
        "database_bytes",
        "storage_bytes",
      ],
    );
    assertEquals(response.status, body.ok ? 200 : 503);
  },
});
