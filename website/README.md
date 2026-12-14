# Website

The public site for `<domain>` (chapter 06 of the plan, B-41, B-43): start
page in German and English, imprint, privacy policy, the transfer page
`/t/<code>` and the deep-link files under `/.well-known/`.

Everything is static (Astro) except the transfer page. That one lives in
`functions/` as Cloudflare Pages Functions and is rendered on the server, so
WhatsApp, mail and others show a link preview:

| Path | What |
|---|---|
| `GET /t/<code>` | Page with Open Graph tags, bird facts and the ways to accept |
| `GET /t/<code>/preview.jpg` | The preview photo under a stable address |
| `POST /t/<code>/download` | Hands out the package and uses the code up (a form post, so crawlers cannot take it) |

The browser never talks to Supabase. The functions call the edge function
`transfer-public` with the visitor's address for its rate limit.

## Commands

```bash
npm ci
npm test          # vitest
npm run check     # astro check, also type-checks functions/
npm run build     # static site into dist/
```

Run site and functions together against a local server:

```bash
npx wrangler pages dev dist --binding SUPABASE_URL=http://127.0.0.1:54321 --binding SUPABASE_PUBLISHABLE_KEY=<local key>
```

## Settings

Build time (repository variables in GitHub):

| Variable | Use |
|---|---|
| `WEBSITE_URL` → `PUBLIC_SITE_URL` | Canonical address of the site |
| `WEB_APP_URL` → `PUBLIC_APP_URL` | Web app, for "Open in the browser" |
| `APPLE_TEAM_ID` | `apple-app-site-association` |
| `ANDROID_CERT_SHA256` | `assetlinks.json`, comma-separated fingerprints |
| `PUBLIC_SITE_ENV=production` | Only for the real domain: allows indexing and requires the imprint details |
| `PUBLIC_OPERATOR_NAME`, `_STREET`, `_CITY`, `_EMAIL`, `_VAT_ID` | Imprint; a production build fails without them |

Runtime (written into `wrangler.toml` by the deploy step): `SUPABASE_URL`,
`SUPABASE_PUBLISHABLE_KEY`, `PUBLIC_APP_URL`. The publishable key is public by
design; the service-role key stays in Supabase.

Without Cloudflare secrets the CI job only tests and builds.
