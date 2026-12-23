import { describe, expect, it } from 'vitest';
import {
  appLink,
  askServer,
  escapeHtml,
  formatCode,
  isCode,
  languageOf,
  problemPage,
  transferPage,
  type TransferPreview,
} from '../functions/_lib/transfer';

const env = {
  SUPABASE_URL: 'https://db.example.org',
  SUPABASE_PUBLISHABLE_KEY: 'sb_publishable_test',
  PUBLIC_APP_URL: 'https://app.example.org',
};

const preview: TransferPreview = {
  preview: {
    ring_number: 'DE 1234',
    species: 'Kanarie',
    color: 'gelb',
    sex: 'male',
    hatch_year: 2025,
    seller: 'Erika Muster',
    ancestors: 14,
  },
  price: 80,
  currency: 'EUR',
  expires_at: '2026-12-20T10:00:00Z',
  preview_url: 'https://db.example.org/storage/signed/preview.jpg?token=x',
};

const render = (transfer = preview, lang: 'de' | 'en' = 'de') =>
  transferPage({
    lang,
    code: 'ABCDEFGHJK',
    pageUrl: 'https://example.org/t/ABCDEFGHJK',
    transfer,
    env,
  });

describe('transfer page', () => {
  it('carries the link preview in Open Graph tags', () => {
    const html = render();
    expect(html).toContain(
      '<meta property="og:title" content="Übergabe: Kanarie DE 1234">',
    );
    expect(html).toContain('Erika Muster übergibt dir diesen Vogel');
    expect(html).toContain(
      '<meta property="og:image" content="https://example.org/t/ABCDEFGHJK/preview.jpg">',
    );
    expect(html).toContain('summary_large_image');
  });

  it('never exposes the short-lived storage link', () => {
    expect(render()).not.toContain('token=x');
  });

  it('shows the facts, the grouped code and every way to accept', () => {
    const html = render();
    for (const fact of ['DE 1234', 'Hahn', '2025', '14', '20. Dezember 2026']) {
      expect(html).toContain(fact);
    }
    // Intl separates amount and currency with a no-break space.
    expect(html).toMatch(/80,00\s€/u);
    expect(html).toContain('ABCDE-FGHJK');
    expect(html).toContain(`href="${appLink('ABCDEFGHJK')}"`);
    expect(html).toContain('https://app.example.org/transfer/ABCDEFGHJK');
    expect(html).toContain('<form method="post" action="/t/ABCDEFGHJK/download">');
  });

  it('leaves out what the seller did not give', () => {
    const html = render({
      ...preview,
      preview: { ring_number: 'DE 9' },
      price: null,
      preview_url: null,
    });
    expect(html).toContain('Dieser Vogel wird dir mit Birdbreeder übergeben.');
    expect(html).not.toContain('og:image');
    expect(html).not.toContain('Preis');
  });

  it('escapes what the seller typed', () => {
    const html = render({
      ...preview,
      preview: { ...preview.preview, seller: '<script>alert(1)</script>' },
    });
    expect(html).not.toContain('<script>alert(1)');
    expect(html).toContain('&lt;script&gt;');
  });

  it('speaks English to English browsers', () => {
    expect(render(preview, 'en')).toContain('Transfer: Kanarie DE 1234');
    const english = new Request('https://x/', {
      headers: { 'accept-language': 'en-GB,en;q=0.9' },
    });
    const german = new Request('https://x/', {
      headers: { 'accept-language': 'de-DE,de;q=0.9' },
    });
    expect(languageOf(english)).toBe('en');
    expect(languageOf(german)).toBe('de');
    expect(languageOf(new Request('https://x/'))).toBe('de');
  });

  it('explains gone, limited and unreachable transfers', () => {
    expect(problemPage('de', 'gone')).toContain('Übergabe nicht gefunden');
    expect(problemPage('en', 'limited')).toContain('Too many requests');
    expect(problemPage('de', 'unavailable')).toContain('nicht erreichbar');
  });
});

describe('server call', () => {
  const ask = (status: number, body: unknown = {}) => {
    const seen: { url?: string; headers?: Headers } = {};
    const fetcher = (async (url: URL, init?: RequestInit) => {
      seen.url = String(url);
      seen.headers = new Headers(init?.headers);
      return new Response(JSON.stringify(body), { status });
    }) as unknown as typeof fetch;
    return { seen, run: () => askServer(env, 'ABCDEFGHJK', 'preview', '203.0.113.7', fetcher) };
  };

  it('passes the visitor on for the rate limit', async () => {
    const { seen, run } = ask(200, preview);
    expect(await run()).toEqual({ kind: 'ok', value: preview });
    expect(seen.url).toBe(
      'https://db.example.org/functions/v1/transfer-public?code=ABCDEFGHJK&action=preview',
    );
    expect(seen.headers?.get('x-forwarded-for')).toBe('203.0.113.7');
    expect(seen.headers?.get('apikey')).toBe('sb_publishable_test');
    expect(seen.headers?.get('x-region')).toBe('eu-central-1');
  });

  it('maps not found, limit and errors', async () => {
    expect(await ask(404).run()).toEqual({ kind: 'gone' });
    expect(await ask(429).run()).toEqual({ kind: 'limited' });
    expect(await ask(500).run()).toEqual({ kind: 'unavailable' });
  });

  it('stays calm without server settings', async () => {
    expect(await askServer({}, 'ABCDEFGHJK', 'preview', 'x')).toEqual({
      kind: 'unavailable',
    });
  });
});

describe('helpers', () => {
  it('checks and formats codes like the app', () => {
    expect(isCode('ABCDE-FGHJK')).toBe(true);
    expect(isCode('../etc/passwd')).toBe(false);
    expect(formatCode('abcdefghjk')).toBe('ABCDE-FGHJK');
    expect(escapeHtml(`"'&`)).toBe('&quot;&#39;&amp;');
  });
});
