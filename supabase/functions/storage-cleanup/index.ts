/**
 * Edge Function `storage-cleanup`.
 *
 * Deployed without the gateway's JWT check (`--no-verify-jwt`), because the
 * handler itself accepts only the service role key.
 */
import { supabaseDeps } from "./deps.ts";
import { handle } from "./handler.ts";

const deps = supabaseDeps(
  Deno.env.get("SUPABASE_URL")!,
  Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!,
);

Deno.serve((req) => handle(req, deps));
