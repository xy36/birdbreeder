import { describe, expect, it } from 'vitest';
import { faq } from '../src/lib/faq';
import { home } from '../src/lib/home';
import { href, langs, slugs } from '../src/lib/i18n';
import { pricing } from '../src/lib/pricing';

/** The shape of a text module: keys, and lengths of lists. */
function shape(value: unknown): unknown {
  if (Array.isArray(value)) return value.map(shape);
  if (typeof value === 'function') return 'function';
  if (value && typeof value === 'object') {
    return Object.fromEntries(Object.entries(value).map(([k, v]) => [k, shape(v)]));
  }
  return typeof value;
}

describe('website languages', () => {
  for (const [name, texts] of Object.entries({ home, pricing, faq })) {
    it(`${name} has the same texts in every language`, () => {
      expect(Object.keys(texts).sort()).toEqual([...langs].sort());
      for (const lang of langs) {
        expect(shape(texts[lang]), `${name}.${lang}`).toEqual(shape(texts.de));
      }
    });
  }

  it('gives every page its own address per language', () => {
    const all = langs.flatMap((lang) => [href('home', lang), href('pricing', lang), href('faq', lang)]);
    expect(new Set(all).size).toBe(all.length);
    expect(href('home', 'de')).toBe('/');
    expect(href('pricing', 'de')).toBe('/preise/');
    expect(href('pricing', 'en')).toBe('/en/pricing/');
    for (const page of Object.values(slugs)) {
      for (const slug of Object.values(page)) expect(slug).toMatch(/^[a-z]+$/);
    }
  });

  it('formats prices for every language', () => {
    for (const lang of langs) {
      expect(pricing[lang].perYear('x')).toContain('x');
      expect(pricing[lang].birds(50)).toContain('50');
      expect(pricing[lang].images(3)).toContain('3');
    }
  });
});
