/**
 * Account deletion end to end against the local Supabase. Skipped unless
 * SUPABASE_URL, SUPABASE_ANON_KEY and SUPABASE_SERVICE_ROLE_KEY are set
 * (see supabase/README.md).
 */
import { assert, assertEquals } from "jsr:@std/assert@1";
import { supabaseDeps } from "./deps.ts";
import { handle } from "./handler.ts";

const url = Deno.env.get("SUPABASE_URL");
const anon = Deno.env.get("SUPABASE_ANON_KEY");
const service = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY");
const ignore = !url || !anon || !service;

async function signUp(email: string, password: string): Promise<string> {
  const response = await fetch(`${url}/auth/v1/signup`, {
    method: "POST",
    headers: { apikey: anon!, "Content-Type": "application/json" },
    body: JSON.stringify({ email, password }),
  });
  assertEquals(response.status, 200);
  return (await response.json()).access_token;
}

async function signIn(email: string, password: string) {
  const response = await fetch(`${url}/auth/v1/token?grant_type=password`, {
    method: "POST",
    headers: { apikey: anon!, "Content-Type": "application/json" },
    body: JSON.stringify({ email, password }),
  });
  await response.body?.cancel();
  return response.status;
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

async function exists(path: string) {
  const response = await fetch(
    `${url}/storage/v1/object/info/authenticated/transfers/${path}`,
    { headers: { Authorization: `Bearer ${service}`, apikey: service! } },
  );
  await response.body?.cancel();
  return response.ok;
}

const deleteRequest = (token: string) =>
  new Request("https://x/account-delete", {
    method: "POST",
    headers: { Authorization: `Bearer ${token}` },
  });

Deno.test({
  name: "deleting an account removes the user, its data and its files",
  ignore,
  async fn() {
    const email = `delete-${crypto.randomUUID()}@example.com`;
    const password = `prototype-${crypto.randomUUID()}`;
    const token = await signUp(email, password);
    await rpc(token, "link_workspace", { ws: crypto.randomUUID() });
    const transfer = await rpc(token, "create_transfer", {
      bird_id: "bird-1",
      options: {},
      price: null,
      currency: null,
      preview: {},
    });
    const upload = await fetch(
      `${url}/storage/v1/object/transfers/${transfer.package_path}`,
      {
        method: "POST",
        headers: {
          Authorization: `Bearer ${token}`,
          "Content-Type": "application/zip",
        },
        body: new TextEncoder().encode("PK package"),
      },
    );
    await upload.body?.cancel();
    assertEquals(upload.status, 200);
    assert(await exists(transfer.package_path));

    const response = await handle(
      deleteRequest(token),
      supabaseDeps(url!, service!),
    );
    assertEquals(response.status, 200);
    assertEquals((await response.json()).deleted, true);

    assertEquals(await exists(transfer.package_path), false);
    assertEquals(await signIn(email, password), 400);
  },
});

Deno.test({
  name: "an invalid token is rejected",
  ignore,
  async fn() {
    const response = await handle(
      deleteRequest("not-a-token"),
      supabaseDeps(url!, service!),
    );
    assertEquals(response.status, 401);
    await response.body?.cancel();
  },
});
