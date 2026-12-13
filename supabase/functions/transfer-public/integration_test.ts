/**
 * Transfers end to end against the local Supabase: RPCs, storage access and
 * the public lookup. Skipped unless SUPABASE_URL, SUPABASE_ANON_KEY and
 * SUPABASE_SERVICE_ROLE_KEY are set (see supabase/README.md).
 */
import { assert, assertEquals } from "jsr:@std/assert@1";
import { supabaseDeps } from "./deps.ts";
import { handle } from "./handler.ts";

const url = Deno.env.get("SUPABASE_URL");
const anon = Deno.env.get("SUPABASE_ANON_KEY");
const service = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY");
const ignore = !url || !anon || !service;

async function signUp(): Promise<string> {
  const response = await fetch(`${url}/auth/v1/signup`, {
    method: "POST",
    headers: { apikey: anon!, "Content-Type": "application/json" },
    body: JSON.stringify({
      email: `transfer-${crypto.randomUUID()}@example.com`,
      password: `prototype-${crypto.randomUUID()}`,
    }),
  });
  assertEquals(response.status, 200);
  return (await response.json()).access_token;
}

async function rpc(token: string, name: string, args: unknown) {
  const response = await fetch(`${url}/rest/v1/rpc/${name}`, {
    method: "POST",
    headers: {
      apikey: anon!,
      Authorization: `Bearer ${token}`,
      "Content-Type": "application/json",
    },
    body: JSON.stringify(args),
  });
  const text = await response.text();
  assert(response.ok, `${name}: ${response.status} ${text}`);
  return text ? JSON.parse(text) : null;
}

async function upload(
  token: string,
  path: string,
  body: Uint8Array<ArrayBuffer>,
) {
  const response = await fetch(`${url}/storage/v1/object/transfers/${path}`, {
    method: "POST",
    headers: {
      Authorization: `Bearer ${token}`,
      "Content-Type": "application/zip",
    },
    body,
  });
  await response.body?.cancel();
  return response.status;
}

async function download(token: string, path: string) {
  const response = await fetch(
    `${url}/storage/v1/object/authenticated/transfers/${path}`,
    { headers: { Authorization: `Bearer ${token}` } },
  );
  return response.ok
    ? new Uint8Array(await response.arrayBuffer())
    : (await response.body?.cancel(), null);
}

const get = (query: string) =>
  new Request(`https://x/transfer-public?${query}`, {
    headers: {
      "x-forwarded-for": `198.51.100.${Math.floor(Math.random() * 250)}`,
    },
  });

Deno.test({
  name: "a seller hands a package to a buyer, nobody else reads it",
  ignore,
  async fn() {
    const [seller, buyer, stranger] = await Promise.all(
      [signUp(), signUp(), signUp()],
    );
    for (const token of [seller, buyer, stranger]) {
      await rpc(token, "link_workspace", { ws: crypto.randomUUID() });
    }
    const transfer = await rpc(seller, "create_transfer", {
      bird_id: "bird-1",
      options: { ancestors: 3 },
      price: 120,
      currency: "EUR",
      preview: { ringnumber: "DE 1" },
    });
    const bytes = new TextEncoder().encode("PK fake package");

    assertEquals(await upload(seller, transfer.package_path, bytes), 200);
    assert(
      await upload(seller, `${transfer.id}/other.zip`, bytes) >= 400,
      "only the known file names",
    );
    assert(
      await upload(buyer, transfer.package_path, bytes) >= 400,
      "only the seller writes",
    );
    assertEquals(await download(buyer, transfer.package_path), null);

    await rpc(buyer, "accept_transfer", {
      code: transfer.code,
      buyer_profile: null,
    });
    assertEquals(await download(buyer, transfer.package_path), bytes);
    assertEquals(await download(stranger, transfer.package_path), null);
  },
});

Deno.test({
  name: "the public page previews and downloads once",
  ignore,
  async fn() {
    const seller = await signUp();
    await rpc(seller, "link_workspace", { ws: crypto.randomUUID() });
    const transfer = await rpc(seller, "create_transfer", {
      bird_id: "bird-2",
      options: {},
      price: null,
      currency: null,
      preview: { ringnumber: "DE 2" },
    });
    const bytes = new TextEncoder().encode("PK another package");
    assertEquals(await upload(seller, transfer.package_path, bytes), 200);
    const deps = supabaseDeps(url!, service!);

    const preview = await handle(get(`code=${transfer.code}`), deps);
    assertEquals(preview.status, 200);
    assertEquals((await preview.json()).preview, { ringnumber: "DE 2" });

    const taken = await handle(
      get(`code=${transfer.code}&action=download`),
      deps,
    );
    const link = (await taken.json()).package_url;
    const file = await fetch(link);
    assertEquals(new Uint8Array(await file.arrayBuffer()), bytes);

    const again = await handle(get(`code=${transfer.code}`), deps);
    assertEquals(again.status, 404);
    await again.body?.cancel();
  },
});
