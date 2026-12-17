/**
 * Edge Function `health`.
 *
 * Deployed without the gateway's JWT check (`--no-verify-jwt`), because
 * uptime monitors call it without a key and it reveals no user data.
 */
import { supabaseDeps } from "./deps.ts";
import { handle } from "./handler.ts";

const deps = supabaseDeps(
  Deno.env.get("SUPABASE_URL")!,
  Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!,
);

Deno.serve((req) => handle(req, deps));
