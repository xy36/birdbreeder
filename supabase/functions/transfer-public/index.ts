/**
 * Edge Function `transfer-public` for the page `/t/<code>`.
 *
 * Deployed without JWT checks (`--no-verify-jwt`), because the page calls it
 * without an account. It acts with the service role, which only it holds.
 */
import { supabaseDeps } from "./deps.ts";
import { handle } from "./handler.ts";

const deps = supabaseDeps(
  Deno.env.get("SUPABASE_URL")!,
  Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!,
);

Deno.serve((req) => handle(req, deps));
