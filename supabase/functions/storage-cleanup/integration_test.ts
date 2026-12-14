/**
 * The cleanup end to end against the local Supabase: a queued photo leaves
 * storage and the queue. Skipped unless SUPABASE_URL and
 * SUPABASE_SERVICE_ROLE_KEY are set (see supabase/README.md).
 */
import { assertEquals } from "jsr:@std/assert@1";
import { createClient } from "npm:@supabase/supabase-js@2";
import { supabaseDeps } from "./deps.ts";
import { handle } from "./handler.ts";

const url = Deno.env.get("SUPABASE_URL");
const service = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY");
const ignore = !url || !service;

Deno.test({
  name: "a queued photo is removed from storage and from the queue",
  ignore,
  sanitizeOps: false,
  sanitizeResources: false,
  async fn() {
    const admin = createClient(url!, service!, {
      auth: { persistSession: false, autoRefreshToken: false },
    });
    const path = `${crypto.randomUUID()}/${"d".repeat(64)}.jpg`;
    const upload = await admin.storage.from("bird-images").upload(
      path,
      new Uint8Array([0xff, 0xd8, 0xff, 0xd9]),
      { contentType: "image/jpeg" },
    );
    assertEquals(upload.error, null);
    const queued = await admin.from("storage_cleanup").insert({
      bucket: "bird-images",
      path,
    });
    assertEquals(queued.error, null);

    const response = await handle(
      new Request("http://localhost/storage-cleanup", {
        method: "POST",
        headers: { Authorization: `Bearer ${service}` },
      }),
      supabaseDeps(url!, service!),
    );
    assertEquals(response.status, 200);
    await response.body?.cancel();

    const left = await admin.storage.from("bird-images").list(
      path.split("/")[0],
    );
    assertEquals(left.data, []);
    const stillQueued = await admin.from("storage_cleanup").select("path")
      .eq("path", path);
    assertEquals(stillQueued.data, []);
  },
});
