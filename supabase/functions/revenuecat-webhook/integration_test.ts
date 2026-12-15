/**
 * The webhook end to end against the local Supabase: a sandbox purchase sets
 * the plan of the buyer's Bestand, and resending it changes nothing. Skipped
 * unless SUPABASE_URL and SUPABASE_SERVICE_ROLE_KEY are set (see
 * supabase/README.md).
 */
import { assertEquals } from "jsr:@std/assert@1";
import { createClient } from "npm:@supabase/supabase-js@2";
import { supabaseDeps } from "./deps.ts";
import { handle } from "./handler.ts";

const url = Deno.env.get("SUPABASE_URL");
const service = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY");
const ignore = !url || !service;

Deno.test({
  name: "a sandbox purchase sets the plan once",
  ignore,
  sanitizeOps: false,
  sanitizeResources: false,
  async fn() {
    const admin = createClient(url!, service!, {
      auth: { persistSession: false, autoRefreshToken: false },
    });
    const created = await admin.auth.admin.createUser({
      email: `buyer-${crypto.randomUUID()}@test.local`,
      password: crypto.randomUUID(),
      email_confirm: true,
    });
    assertEquals(created.error, null);
    const buyer = created.data.user!.id;
    const workspace = crypto.randomUUID();
    assertEquals(
      (await admin.from("workspaces").insert({
        id: workspace,
        owner_id: buyer,
      })).error,
      null,
    );

    const deps = supabaseDeps(url!, service!, "hook-secret", true);
    const send = async () => {
      const response = await handle(
        new Request("http://localhost/revenuecat-webhook", {
          method: "POST",
          headers: { Authorization: "Bearer hook-secret" },
          body: JSON.stringify({
            api_version: "1.0",
            event: {
              id: `evt-${workspace}`,
              type: "INITIAL_PURCHASE",
              app_user_id: buyer,
              original_app_user_id: buyer,
              aliases: [buyer],
              entitlement_ids: ["sync_m"],
              environment: "SANDBOX",
              event_timestamp_ms: Date.now(),
              expiration_at_ms: Date.now() + 30 * 86_400_000,
            },
          }),
        }),
        deps,
      );
      return await response.json();
    };

    assertEquals(await send(), { result: "applied" });
    assertEquals(await send(), { result: "duplicate" });
    const { data } = await admin.from("workspaces").select("plan").eq(
      "id",
      workspace,
    ).single();
    assertEquals(data?.plan, "sync_m");

    await admin.auth.admin.deleteUser(buyer);
  },
});
