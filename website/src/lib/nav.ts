/** Addresses and labels of the header links in both languages. */
export const nav = {
  de: {
    home: '/',
    open: 'Im Browser öffnen',
    pages: [
      ['/preise/', 'Preise'],
      ['/faq/', 'FAQ'],
    ],
  },
  en: {
    home: '/en/',
    open: 'Open in the browser',
    pages: [
      ['/en/pricing/', 'Pricing'],
      ['/en/faq/', 'FAQ'],
    ],
  },
} as const;
