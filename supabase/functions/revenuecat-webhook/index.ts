/**
 * Edge Function `revenuecat-webhook`.
 *
 * Deployed with `--no-verify-jwt`: RevenueCat is no Supabase user. The
 * handler checks RevenueCat's own secret instead.
 *
 * Secrets: `REVENUECAT_WEBHOOK_SECRET` (required) and
 * `REVENUECAT_APPLY_SANDBOX` (`true` on dev, unset on prod).
 */
import { supabaseDeps } from "./deps.ts";
import { handle } from "./handler.ts";

const deps = supabaseDeps(
  Deno.env.get("SUPABASE_URL")!,
  Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!,
  Deno.env.get("REVENUECAT_WEBHOOK_SECRET") ?? "",
  Deno.env.get("REVENUECAT_APPLY_SANDBOX") === "true",
);

Deno.serve((req) => handle(req, deps));
