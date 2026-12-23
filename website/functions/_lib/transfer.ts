/**
 * The transfer page `/t/<code>` (B-35, chapter 06).
 *
 * Rendered on the server so WhatsApp, mail and others find title, text and
 * image in the Open Graph tags. The browser never talks to the server API:
 * preview, photo and download all go through these functions, which call the
 * edge function `transfer-public` with the visitor's address for its limits.
 */

/** Settings the Pages project provides. */
export interface Env {
  SUPABASE_URL?: string;
  SUPABASE_PUBLISHABLE_KEY?: string;
  PUBLIC_APP_URL?: string;
  PUBLIC_APP_STORE_URL?: string;
  PUBLIC_PLAY_STORE_URL?: string;
}

/** What `transfer-public` tells about an open transfer. */
export interface TransferPreview {
  preview: Record<string, unknown>;
  price: number | null;
  currency: string | null;
  expires_at: string;
  preview_url: string | null;
}

/** The outcome of asking `transfer-public`. */
export type Lookup<T> =
  | { kind: 'ok'; value: T }
  | { kind: 'gone' }
  | { kind: 'limited' }
  | { kind: 'unavailable' };

const codePattern = /^[A-Za-z0-9-]{8,16}$/;

/** Whether [code] can be a transfer code at all. */
export const isCode = (code: string) => codePattern.test(code);

/** Asks `transfer-public` for [action] on [code] on behalf of [visitor]. */
export async function askServer<T>(
  env: Env,
  code: string,
  action: 'preview' | 'download',
  visitor: string,
  fetcher: typeof fetch = fetch,
): Promise<Lookup<T>> {
  if (!env.SUPABASE_URL || !env.SUPABASE_PUBLISHABLE_KEY) {
    return { kind: 'unavailable' };
  }
  const url = new URL('/functions/v1/transfer-public', env.SUPABASE_URL);
  url.searchParams.set('code', code);
  url.searchParams.set('action', action);
  try {
    const response = await fetcher(url, {
      headers: {
        apikey: env.SUPABASE_PUBLISHABLE_KEY,
        'x-forwarded-for': visitor,
        // The data stays in Frankfurt (B-14); without this, Supabase picks a
        // region near the Cloudflare server that asks.
        'x-region': 'eu-central-1',
      },
    });
    if (response.status === 404) return { kind: 'gone' };
    if (response.status === 429) return { kind: 'limited' };
    if (!response.ok) return { kind: 'unavailable' };
    return { kind: 'ok', value: (await response.json()) as T };
  } catch {
    return { kind: 'unavailable' };
  }
}

/** The visitor's address as Cloudflare saw it. */
export const visitorOf = (request: Request) =>
  request.headers.get('cf-connecting-ip') ?? 'unknown';

/** Page language: English unless the browser prefers German. */
export function languageOf(request: Request): Lang {
  const accept = request.headers.get('accept-language') ?? '';
  const first = accept.split(',')[0]?.trim().toLowerCase() ?? '';
  return first === '' || first.startsWith('de') ? 'de' : 'en';
}

/** Supported page languages. */
export type Lang = 'de' | 'en';

const texts = {
  de: {
    title: (bird: string) => `Übergabe: ${bird}`,
    intro: (seller: string | null) =>
      seller
        ? `${seller} übergibt dir diesen Vogel mit Birdbreeder.`
        : 'Dieser Vogel wird dir mit Birdbreeder übergeben.',
    bird: 'Vogel',
    ring: 'Ringnummer',
    species: 'Art',
    color: 'Farbe',
    sex: 'Geschlecht',
    hatched: 'Schlupfjahr',
    ancestors: 'Ahnen',
    price: 'Preis',
    expires: 'Gültig bis',
    male: 'Hahn',
    female: 'Henne',
    unknown: 'unbekannt',
    openApp: 'In der App öffnen',
    openAppHint:
      'Mit Konto: In Birdbreeder unter Konto → Übergabe annehmen den Code eingeben.',
    code: 'Code',
    openWeb: 'Im Browser annehmen',
    download: 'Als Datei herunterladen',
    downloadHint:
      'Ohne Konto: Die Datei in Birdbreeder unter Mehr → Vogelpass importieren öffnen. Danach ist der Code verbraucht.',
    install: 'Birdbreeder installieren',
    goneTitle: 'Übergabe nicht gefunden',
    goneText:
      'Dieser Code ist abgelaufen, wurde zurückgezogen oder schon angenommen. Frag den Verkäufer nach einem neuen Code.',
    limitedTitle: 'Zu viele Aufrufe',
    limitedText: 'Bitte versuch es in einer Stunde noch einmal.',
    downTitle: 'Gerade nicht erreichbar',
    downText: 'Der Dienst ist gerade nicht erreichbar. Bitte versuch es später.',
    home: 'Zur Startseite',
  },
  en: {
    title: (bird: string) => `Transfer: ${bird}`,
    intro: (seller: string | null) =>
      seller
        ? `${seller} is handing this bird over to you with Birdbreeder.`
        : 'This bird is being handed over to you with Birdbreeder.',
    bird: 'Bird',
    ring: 'Ring number',
    species: 'Species',
    color: 'Colour',
    sex: 'Sex',
    hatched: 'Hatched',
    ancestors: 'Ancestors',
    price: 'Price',
    expires: 'Valid until',
    male: 'Male',
    female: 'Female',
    unknown: 'unknown',
    openApp: 'Open in the app',
    openAppHint:
      'With an account: in Birdbreeder go to Account → Accept transfer and enter the code.',
    code: 'Code',
    openWeb: 'Accept in the browser',
    download: 'Download as file',
    downloadHint:
      'Without an account: open the file in Birdbreeder under More → Import bird passport. The code is used up afterwards.',
    install: 'Install Birdbreeder',
    goneTitle: 'Transfer not found',
    goneText:
      'This code has expired, was withdrawn or was already accepted. Ask the seller for a new code.',
    limitedTitle: 'Too many requests',
    limitedText: 'Please try again in an hour.',
    downTitle: 'Not reachable right now',
    downText: 'The service is not reachable right now. Please try later.',
    home: 'Home',
  },
} as const;

/** Escapes [value] for HTML text and attributes. */
export function escapeHtml(value: unknown): string {
  return String(value ?? '')
    .replaceAll('&', '&amp;')
    .replaceAll('<', '&lt;')
    .replaceAll('>', '&gt;')
    .replaceAll('"', '&quot;')
    .replaceAll("'", '&#39;');
}

const text = (value: unknown) =>
  typeof value === 'string' && value.trim() !== '' ? value.trim() : null;

/** Groups the code in fives, as the app shows it. */
export const formatCode = (code: string) =>
  code.replaceAll('-', '').toUpperCase().replace(/^(.{5})(.+)$/, '$1-$2');

function money(amount: number, currency: string | null, lang: Lang) {
  try {
    return new Intl.NumberFormat(lang === 'de' ? 'de-DE' : 'en-GB', {
      style: 'currency',
      currency: currency ?? 'EUR',
    }).format(amount);
  } catch {
    return `${amount} ${currency ?? ''}`.trim();
  }
}

function date(iso: string, lang: Lang) {
  const parsed = new Date(iso);
  if (Number.isNaN(parsed.getTime())) return iso;
  return new Intl.DateTimeFormat(lang === 'de' ? 'de-DE' : 'en-GB', {
    dateStyle: 'long',
    timeZone: 'Europe/Berlin',
  }).format(parsed);
}

const style = `
:root{color-scheme:light dark;--bg:#f6f4ee;--card:#fff;--ink:#1d2a22;--soft:#56645b;--accent:#2f6b4f;--line:#dfe3dc}
@media (prefers-color-scheme:dark){:root{--bg:#121713;--card:#1b231d;--ink:#e8efe9;--soft:#a5b3a9;--accent:#7cc39c;--line:#2c3830}}
*{box-sizing:border-box}body{margin:0;font:16px/1.5 system-ui,-apple-system,'Segoe UI',Roboto,sans-serif;background:var(--bg);color:var(--ink)}
main{max-width:34rem;margin:0 auto;padding:2rem 1rem}
.card{background:var(--card);border:1px solid var(--line);border-radius:18px;padding:1.5rem;box-shadow:0 1px 2px rgba(0,0,0,.06),0 12px 32px rgba(0,0,0,.08)}
h1{font-size:1.6rem;line-height:1.2;margin:0 0 .5rem}p{margin:.5rem 0}.soft{color:var(--soft)}
img.photo{width:100%;max-height:22rem;object-fit:cover;border-radius:12px;margin:.5rem 0 1rem}
dl{display:grid;grid-template-columns:auto 1fr;gap:.35rem 1rem;margin:1rem 0}dt{color:var(--soft)}dd{margin:0;font-weight:600}
.code{font:700 1.4rem/1 ui-monospace,monospace;letter-spacing:.08em}
.actions{display:grid;gap:.6rem;margin-top:1.25rem}
.button{display:block;width:100%;text-align:center;padding:.8rem 1rem;border-radius:12px;border:1px solid var(--accent);font:600 1rem system-ui,sans-serif;text-decoration:none;cursor:pointer}
.primary{background:var(--accent);color:var(--card);box-shadow:0 4px 14px color-mix(in srgb,var(--accent) 40%,transparent)}
.secondary{background:transparent;color:var(--accent)}
.brand{font-weight:700;color:var(--accent);text-decoration:none}
`;

function page(lang: Lang, title: string, head: string, body: string) {
  return `<!doctype html>
<html lang="${lang}">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<meta name="robots" content="noindex">
<title>${escapeHtml(title)}</title>
${head}
<style>${style}</style>
</head>
<body><main>
<p><a class="brand" href="/">Birdbreeder</a></p>
${body}
</main></body>
</html>`;
}

/**
 * Opens the installed app on this transfer.
 *
 * A tap on a link to the page itself does not open the app (iOS ignores
 * universal links within the same site), so the button uses the app's own
 * scheme, which the app registers with its deep links (package 3.7).
 */
export const appLink = (code: string) => `birdbreeder://t/${code}`;

/** Everything the transfer page shows. */
export interface PageInput {
  lang: Lang;
  code: string;
  pageUrl: string;
  transfer: TransferPreview;
  env: Env;
}

/** The page for an open transfer. */
export function transferPage(input: PageInput): string {
  const { lang, code, pageUrl, transfer, env } = input;
  const t = texts[lang];
  const p = transfer.preview;
  const ring = text(p.ring_number);
  const species = text(p.species);
  const color = text(p.color);
  const seller = text(p.seller);
  const birdName = [species, ring].filter(Boolean).join(' ') || t.bird;
  const title = t.title(birdName);
  const description = [color, t.intro(seller)].filter(Boolean).join(' · ');
  const sex = p.sex === 'male' ? t.male : p.sex === 'female' ? t.female : null;
  const ancestors = typeof p.ancestors === 'number' ? p.ancestors : null;
  const imageUrl = transfer.preview_url ? `${pageUrl}/preview.jpg` : null;

  const rows: [string, string | null][] = [
    [t.ring, ring],
    [t.species, species],
    [t.color, color],
    [t.sex, sex],
    [t.hatched, text(String(p.hatch_year ?? ''))],
    [t.ancestors, ancestors ? String(ancestors) : null],
    [
      t.price,
      transfer.price === null ? null : money(transfer.price, transfer.currency, lang),
    ],
    [t.expires, date(transfer.expires_at, lang)],
  ];
  const facts = rows
    .filter(([, value]) => value !== null)
    .map(([key, value]) => `<dt>${escapeHtml(key)}</dt><dd>${escapeHtml(value)}</dd>`)
    .join('');

  const head = [
    `<meta name="description" content="${escapeHtml(description)}">`,
    `<meta property="og:type" content="website">`,
    `<meta property="og:site_name" content="Birdbreeder">`,
    `<meta property="og:title" content="${escapeHtml(title)}">`,
    `<meta property="og:description" content="${escapeHtml(description)}">`,
    `<meta property="og:url" content="${escapeHtml(pageUrl)}">`,
    imageUrl
      ? `<meta property="og:image" content="${escapeHtml(imageUrl)}">
<meta name="twitter:card" content="summary_large_image">`
      : `<meta name="twitter:card" content="summary">`,
  ].join('\n');

  const appUrl = text(env.PUBLIC_APP_URL);
  const stores = [
    [text(env.PUBLIC_APP_STORE_URL), 'App Store'],
    [text(env.PUBLIC_PLAY_STORE_URL), 'Google Play'],
  ].filter(([url]) => url);

  const body = `<article class="card">
<h1>${escapeHtml(title)}</h1>
<p class="soft">${escapeHtml(t.intro(seller))}</p>
${imageUrl ? `<img class="photo" src="/t/${escapeHtml(code)}/preview.jpg" alt="${escapeHtml(birdName)}">` : ''}
<dl>${facts}</dl>
<p>${escapeHtml(t.code)}: <span class="code">${escapeHtml(formatCode(code))}</span></p>
<div class="actions">
<a class="button primary" href="${escapeHtml(appLink(code))}">${escapeHtml(t.openApp)}</a>
<p class="soft">${escapeHtml(t.openAppHint)}</p>
${appUrl ? `<a class="button secondary" href="${escapeHtml(`${appUrl}/transfer/${code}`)}">${escapeHtml(t.openWeb)}</a>` : ''}
<form method="post" action="/t/${escapeHtml(code)}/download">
<button class="button secondary" type="submit">${escapeHtml(t.download)}</button>
</form>
<p class="soft">${escapeHtml(t.downloadHint)}</p>
${stores.map(([url, name]) => `<a class="button secondary" href="${escapeHtml(url)}">${escapeHtml(t.install)} · ${escapeHtml(name)}</a>`).join('\n')}
</div>
</article>`;
  return page(lang, title, head, body);
}

/** A friendly page when the transfer cannot be shown. */
export function problemPage(lang: Lang, kind: 'gone' | 'limited' | 'unavailable') {
  const t = texts[lang];
  const [title, message] = {
    gone: [t.goneTitle, t.goneText],
    limited: [t.limitedTitle, t.limitedText],
    unavailable: [t.downTitle, t.downText],
  }[kind];
  return page(
    lang,
    title,
    '',
    `<article class="card"><h1>${escapeHtml(title)}</h1><p>${escapeHtml(message)}</p>
<p><a class="button secondary" href="/">${escapeHtml(t.home)}</a></p></article>`,
  );
}

/** HTTP status for a problem page. */
export const problemStatus = { gone: 404, limited: 429, unavailable: 503 } as const;

/** Headers for every HTML answer. */
export const htmlHeaders = {
  'Content-Type': 'text/html; charset=utf-8',
  'Cache-Control': 'no-store',
  'X-Robots-Tag': 'noindex',
};
