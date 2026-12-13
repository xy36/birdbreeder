import { createClient } from "npm:@supabase/supabase-js@2";
import type { Deps } from "./handler.ts";

/** Connects the handler to auth, database and storage behind [url]. */
export function supabaseDeps(url: string, serviceKey: string): Deps {
  const client = createClient(url, serviceKey, {
    auth: { persistSession: false, autoRefreshToken: false },
  });
  return {
    async userId(token) {
      const { data, error } = await client.auth.getUser(token);
      return error || !data.user ? null : data.user.id;
    },
    async allow(key) {
      const { data, error } = await client.rpc("check_rate_limit", {
        key,
        max_calls: 5,
        per: "1 hour",
      });
      if (error) throw error;
      return data === true;
    },
    async files(userId) {
      const { data, error } = await client.rpc("account_files", {
        user_id: userId,
      });
      if (error) throw error;
      return (data ?? []) as { bucket: string; path: string }[];
    },
    async remove(bucket, paths) {
      const { error } = await client.storage.from(bucket).remove(paths);
      if (error) throw error;
    },
    async deleteUser(userId) {
      const { error } = await client.auth.admin.deleteUser(userId);
      if (error) throw error;
    },
    warn(message, error) {
      console.warn(`account-delete: ${message}`, error);
    },
  };
}
