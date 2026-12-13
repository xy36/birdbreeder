import { createClient } from "npm:@supabase/supabase-js@2";
import type { Deps, PublicTransfer } from "./handler.ts";

/** Connects the handler to the database and storage behind [url]. */
export function supabaseDeps(url: string, serviceKey: string): Deps {
  const client = createClient(url, serviceKey, {
    auth: { persistSession: false },
  });
  return {
    async lookup(code, download) {
      const { data, error } = await client.rpc("public_transfer", {
        code,
        download,
      });
      if (error) throw error;
      return data as PublicTransfer | null;
    },
    async allow(key) {
      const { data, error } = await client.rpc("check_rate_limit", {
        key,
        max_calls: 60,
        per: "1 hour",
      });
      if (error) throw error;
      return data === true;
    },
    async signedUrl(path, seconds) {
      const { data, error } = await client.storage.from("transfers")
        .createSignedUrl(path, seconds);
      return error ? null : data.signedUrl;
    },
  };
}
