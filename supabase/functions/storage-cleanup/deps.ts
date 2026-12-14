import { createClient } from "npm:@supabase/supabase-js@2";
import type { Deps } from "./handler.ts";

/** Connects the handler to the queue and storage behind [url]. */
export function supabaseDeps(url: string, serviceKey: string): Deps {
  const client = createClient(url, serviceKey, {
    auth: { persistSession: false, autoRefreshToken: false },
  });
  return {
    serviceKey,
    async next(max) {
      const { data, error } = await client.rpc("next_storage_cleanup", {
        max_rows: max,
      });
      if (error) throw error;
      return (data ?? []) as { bucket: string; path: string }[];
    },
    async remove(bucket, paths) {
      const { error } = await client.storage.from(bucket).remove(paths);
      if (error) throw error;
    },
    async done(bucket, paths) {
      const { error } = await client.rpc("storage_cleanup_done", {
        bucket,
        paths,
      });
      if (error) throw error;
    },
    warn(message, error) {
      console.warn(`storage-cleanup: ${message}`, error);
    },
  };
}
