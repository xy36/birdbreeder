/**
 * The languages of the website, the same six as the app.
 *
 * German is the base language and lives at the root; every other language
 * lives under `/<code>/`. Each page has a slug per language so links between
 * the languages always land on the same page.
 */
export const langs = ['de', 'en', 'es', 'fr', 'it', 'nl'] as const;

/** One of the website's languages. */
export type Lang = (typeof langs)[number];

/** The pages that exist in every language. */
export type Page = 'home' | 'pricing' | 'faq';

/** Each language's name in that language, for the language switcher. */
export const endonyms: Record<Lang, string> = {
  de: 'Deutsch',
  en: 'English',
  es: 'Español',
  fr: 'Français',
  it: 'Italiano',
  nl: 'Nederlands',
};

/** The locale used for numbers and currency in each language. */
export const locales: Record<Lang, string> = {
  de: 'de-DE',
  en: 'en-IE',
  es: 'es-ES',
  fr: 'fr-FR',
  it: 'it-IT',
  nl: 'nl-NL',
};

/** The last path segment of a page per language; empty for the start page. */
export const slugs: Record<Exclude<Page, 'home'>, Record<Lang, string>> = {
  pricing: { de: 'preise', en: 'pricing', es: 'precios', fr: 'tarifs', it: 'prezzi', nl: 'prijzen' },
  faq: { de: 'faq', en: 'faq', es: 'faq', fr: 'faq', it: 'faq', nl: 'faq' },
};

/** The address of [page] in [lang], e.g. `/fr/tarifs/`. */
export function href(page: Page, lang: Lang): string {
  const base = lang === 'de' ? '/' : `/${lang}/`;
  return page === 'home' ? base : `${base}${slugs[page][lang]}/`;
}
