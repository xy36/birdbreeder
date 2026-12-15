import { createClient } from "npm:@supabase/supabase-js@2";
import type { Deps } from "./handler.ts";

/** Connects the handler to the database behind [url]. */
export function supabaseDeps(
  url: string,
  serviceKey: string,
  secret: string,
  applySandbox: boolean,
): Deps {
  const client = createClient(url, serviceKey, {
    auth: { persistSession: false, autoRefreshToken: false },
  });
  return {
    secret,
    applySandbox,
    async apply(event, applyPlan) {
      const { data, error } = await client.rpc("apply_subscription_event", {
        event,
        apply_plan: applyPlan,
      });
      if (error) throw error;
      return data as string;
    },
    warn(message, error) {
      console.warn(`revenuecat-webhook: ${message}`, error);
    },
  };
}
