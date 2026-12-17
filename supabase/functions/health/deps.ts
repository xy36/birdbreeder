import { createClient } from "npm:@supabase/supabase-js@2";
import type { Deps, Report } from "./handler.ts";

/** Connects the handler to the database behind [url]. */
export function supabaseDeps(url: string, serviceKey: string): Deps {
  const client = createClient(url, serviceKey, {
    auth: { persistSession: false, autoRefreshToken: false },
  });
  return {
    async report() {
      const { data, error } = await client.rpc("health_report");
      if (error) throw error;
      return data as Report;
    },
    warn(message, error) {
      console.warn(`health: ${message}`, error);
    },
  };
}
