import { assertEquals } from "jsr:@std/assert@1";
import { type Deps, handle, type PublicTransfer } from "./handler.ts";

const transfer: PublicTransfer = {
  preview: { ringnumber: "DE 1" },
  price: 120,
  currency: "EUR",
  expires_at: "2026-12-20T00:00:00Z",
  package_path: "t1/package.bbpass.zip",
  preview_path: "t1/preview.jpg",
};

function fakes(overrides: Partial<Deps> = {}) {
  const calls: string[] = [];
  const deps: Deps = {
    lookup: (code, download) => {
      calls.push(`lookup ${code} ${download}`);
      return Promise.resolve(code === "ABCDEFGHJK" ? transfer : null);
    },
    allow: (key) => {
      calls.push(`allow ${key}`);
      return Promise.resolve(true);
    },
    signedUrl: (path) => Promise.resolve(`https://signed/${path}`),
    ...overrides,
  };
  return { deps, calls };
}

const get = (query: string) =>
  new Request(`https://x/transfer-public?${query}`, {
    headers: { "x-forwarded-for": "203.0.113.5, 10.0.0.1" },
  });

Deno.test("preview shows the seller's preview and a photo link", async () => {
  const { deps, calls } = fakes();
  const response = await handle(get("code=ABCDEFGHJK"), deps);
  assertEquals(response.status, 200);
  assertEquals(await response.json(), {
    preview: { ringnumber: "DE 1" },
    price: 120,
    currency: "EUR",
    expires_at: "2026-12-20T00:00:00Z",
    preview_url: "https://signed/t1/preview.jpg",
  });
  assertEquals(calls, [
    "allow transfer-public:203.0.113.5",
    "lookup ABCDEFGHJK false",
  ]);
});

Deno.test("download signs the package and then takes the transfer", async () => {
  const { deps, calls } = fakes();
  const response = await handle(
    get("code=ABCDEFGHJK&action=download"),
    deps,
  );
  assertEquals(await response.json(), {
    package_url: "https://signed/t1/package.bbpass.zip",
  });
  assertEquals(calls.at(-1), "lookup ABCDEFGHJK true");
});

Deno.test("a missing package does not use up the code", async () => {
  const { deps, calls } = fakes({ signedUrl: () => Promise.resolve(null) });
  const response = await handle(
    get("code=ABCDEFGHJK&action=download"),
    deps,
  );
  assertEquals(response.status, 404);
  assertEquals(calls.includes("lookup ABCDEFGHJK true"), false);
});

Deno.test("unknown codes answer 404", async () => {
  const response = await handle(get("code=ZZZZZZZZZZ"), fakes().deps);
  assertEquals(response.status, 404);
});

Deno.test("malformed requests answer 400 before any lookup", async () => {
  const { deps, calls } = fakes();
  for (const query of ["", "code=x", "code=ABCDEFGHJK&action=delete"]) {
    assertEquals((await handle(get(query), deps)).status, 400);
  }
  assertEquals(calls, []);
});

Deno.test("callers over the limit answer 429", async () => {
  const { deps, calls } = fakes({ allow: () => Promise.resolve(false) });
  const response = await handle(get("code=ABCDEFGHJK"), deps);
  assertEquals(response.status, 429);
  assertEquals(calls, []);
});

Deno.test("only GET and the CORS preflight are served", async () => {
  const { deps } = fakes();
  const post = new Request("https://x/transfer-public?code=ABCDEFGHJK", {
    method: "POST",
  });
  assertEquals((await handle(post, deps)).status, 405);
  const preflight = new Request("https://x/transfer-public", {
    method: "OPTIONS",
  });
  const response = await handle(preflight, deps);
  assertEquals(response.status, 200);
  assertEquals(response.headers.get("Access-Control-Allow-Origin"), "*");
});
