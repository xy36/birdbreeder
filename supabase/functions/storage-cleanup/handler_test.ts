import { assertEquals } from "jsr:@std/assert@1";
import { type Deps, handle, perBatch, type Queued } from "./handler.ts";

function fakes(queued: Queued[], failBucket?: string) {
  const calls: string[] = [];
  const left = [...queued];
  const deps: Deps = {
    serviceKey: "service",
    next: (max) => Promise.resolve(left.slice(0, max)),
    remove: (bucket, paths) => {
      if (bucket === failBucket) return Promise.reject(new Error("down"));
      calls.push(`remove ${bucket} ${paths.length}`);
      return Promise.resolve();
    },
    done: (bucket, paths) => {
      for (const path of paths) {
        left.splice(
          left.findIndex((q) => q.bucket === bucket && q.path === path),
          1,
        );
      }
      return Promise.resolve();
    },
    warn: (message) => calls.push(`warn ${message}`),
  };
  return { deps, calls, left };
}

const post = (key?: string) =>
  new Request("http://localhost/storage-cleanup", {
    method: "POST",
    headers: key ? { Authorization: `Bearer ${key}` } : {},
  });

Deno.test("refuses callers without the service key", async () => {
  const { deps } = fakes([]);
  assertEquals((await handle(post(), deps)).status, 401);
  assertEquals((await handle(post("user-token"), deps)).status, 401);
});

Deno.test("refuses everything when no key is configured", async () => {
  const { deps } = fakes([]);
  deps.serviceKey = "";
  assertEquals((await handle(post(""), deps)).status, 401);
});

Deno.test("removes queued files in batches and empties the queue", async () => {
  const queued = Array.from({ length: perBatch + 5 }, (_, i) => ({
    bucket: "bird-images",
    path: `w/${i}.jpg`,
  }));
  const { deps, calls, left } = fakes(queued);
  const response = await handle(post("service"), deps);
  assertEquals(response.status, 200);
  assertEquals(await response.json(), { removed: perBatch + 5, failed: 0 });
  assertEquals(calls, [
    `remove bird-images ${perBatch}`,
    "remove bird-images 5",
  ]);
  assertEquals(left, []);
});

Deno.test("keeps files queued whose removal fails", async () => {
  const { deps, left } = fakes([
    { bucket: "bird-images", path: "w/a.jpg" },
    { bucket: "transfers", path: "t/package.bbpass.zip" },
  ], "transfers");
  const response = await handle(post("service"), deps);
  assertEquals(await response.json(), { removed: 1, failed: 1 });
  assertEquals(left, [{ bucket: "transfers", path: "t/package.bbpass.zip" }]);
});
