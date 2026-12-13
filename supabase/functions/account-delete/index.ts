/**
 * Edge Function `account-delete`.
 *
 * Deployed with JWT checks (the default): only a signed-in user can call it,
 * and only for themselves. It acts with the service role, which only it holds.
 */
import { supabaseDeps } from "./deps.ts";
import { handle } from "./handler.ts";

const deps = supabaseDeps(
  Deno.env.get("SUPABASE_URL")!,
  Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!,
);

Deno.serve((req) => handle(req, deps));
