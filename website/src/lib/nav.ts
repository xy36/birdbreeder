import { href, type Lang } from './i18n';

/** Labels of the header and footer links per language. */
const labels: Record<Lang, { pricing: string; faq: string; open: string; imprint: string; privacy: string }> = {
  de: { pricing: 'Preise', faq: 'FAQ', open: 'Im Browser öffnen', imprint: 'Impressum', privacy: 'Datenschutz' },
  en: { pricing: 'Pricing', faq: 'FAQ', open: 'Open in the browser', imprint: 'Imprint', privacy: 'Privacy' },
  es: { pricing: 'Precios', faq: 'Preguntas', open: 'Abrir en el navegador', imprint: 'Aviso legal', privacy: 'Privacidad' },
  fr: { pricing: 'Tarifs', faq: 'FAQ', open: 'Ouvrir dans le navigateur', imprint: 'Mentions légales', privacy: 'Confidentialité' },
  it: { pricing: 'Prezzi', faq: 'FAQ', open: 'Apri nel browser', imprint: 'Note legali', privacy: 'Privacy' },
  nl: { pricing: 'Prijzen', faq: 'FAQ', open: 'Openen in de browser', imprint: 'Colofon', privacy: 'Privacy' },
};

/** Addresses and labels of the header links in [lang]. */
export function nav(lang: Lang) {
  const l = labels[lang];
  return {
    ...l,
    home: href('home', lang),
    pages: [
      [href('pricing', lang), l.pricing],
      [href('faq', lang), l.faq],
    ] as const,
  };
}
