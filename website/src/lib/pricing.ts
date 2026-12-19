/**
 * The plans shown on the pricing page (B-09, chapter 01).
 *
 * `plan` is the server's name in `plan_limits`; a test checks the limits
 * against the migrations, so the page never promises more than the server
 * syncs. Prices are in euro cents, VAT included.
 */
export interface Plan {
  plan: 'local' | 'free' | 'sync_s' | 'sync_m' | 'sync_l';
  /** Active birds the sync carries; `null` means no limit, `0` no sync. */
  activeBirds: number | null;
  /** Photos per bird in the sync; `null` means no limit. */
  imagesPerBird: number | null;
  monthly: number;
  yearly: number;
  account: boolean;
}

export const plans: readonly Plan[] = [
  { plan: 'local', activeBirds: 0, imagesPerBird: null, monthly: 0, yearly: 0, account: false },
  { plan: 'free', activeBirds: 10, imagesPerBird: 1, monthly: 0, yearly: 0, account: true },
  { plan: 'sync_s', activeBirds: 50, imagesPerBird: 3, monthly: 299, yearly: 2999, account: true },
  { plan: 'sync_m', activeBirds: 200, imagesPerBird: 5, monthly: 499, yearly: 4999, account: true },
  { plan: 'sync_l', activeBirds: null, imagesPerBird: 10, monthly: 899, yearly: 8999, account: true },
];

/** Days of the free trial, once per user and plan (B-09a). */
export const trialDays = 14;

/** Formats [cents] as a euro amount in [lang]. */
export function euro(cents: number, lang: 'de' | 'en'): string {
  return new Intl.NumberFormat(lang === 'de' ? 'de-DE' : 'en-IE', {
    style: 'currency',
    currency: 'EUR',
  }).format(cents / 100);
}

/** Texts of the pricing page. */
export const pricing = {
  de: {
    title: 'Preise – Birdbreeder',
    description: 'Lokal kostenlos, mit Konto gratis bis 10 aktive Vögel, Abos ab 2,99 € im Monat.',
    headline: 'Preise',
    lead: 'Alle Funktionen der App sind in jeder Stufe enthalten. Die Stufen unterscheiden sich nur darin, wie viel der Sync zwischen deinen Geräten trägt.',
    names: { local: 'Lokal', free: 'Gratis-Konto', sync_s: 'Abo S', sync_m: 'Abo M', sync_l: 'Abo L' },
    free: 'kostenlos',
    perMonth: 'im Monat',
    perYear: (amount: string) => `oder ${amount} im Jahr`,
    noAccount: 'Ohne Konto, alle Daten bleiben auf dem Gerät',
    noSync: 'Kein Sync, Übergaben per Datei',
    birds: (n: number | null) => (n === null ? 'Sync ohne Grenze für aktive Vögel' : `Sync bis ${n} aktive Vögel`),
    images: (n: number | null) => (n === null ? 'Fotos unbegrenzt auf dem Gerät' : n === 1 ? '1 Foto pro Vogel im Sync' : `${n} Fotos pro Vogel im Sync`),
    extras: 'Web-App, Übergaben per Link und QR-Code, Server-Backup',
    notes: [
      'Preise inklusive Mehrwertsteuer. Das Jahresabo kostet etwa zehn Monatsbeiträge.',
      `Jede Abo-Stufe kannst du einmal ${trialDays} Tage kostenlos testen.`,
      'Aktiv sind Vögel, die weder verstorben noch verkauft oder abgegeben sind. Externe Ahnen zählen nicht.',
      'Kündigst du, bleiben deine Daten auf allen Geräten. Der Bestand auf dem Server bleibt 12 Monate erhalten.',
      'Die Abos starten mit den Store-Versionen. Bis dahin gibt es das Gratis-Konto.',
    ],
  },
  en: {
    title: 'Pricing – Birdbreeder',
    description: 'Free on your device, free account up to 10 active birds, plans from €2.99 a month.',
    headline: 'Pricing',
    lead: 'Every plan has all features of the app. The plans only differ in how much the sync between your devices carries.',
    names: { local: 'Local', free: 'Free account', sync_s: 'Plan S', sync_m: 'Plan M', sync_l: 'Plan L' },
    free: 'free',
    perMonth: 'a month',
    perYear: (amount: string) => `or ${amount} a year`,
    noAccount: 'No account, all data stays on the device',
    noSync: 'No sync, hand over by file',
    birds: (n: number | null) => (n === null ? 'Sync with no limit on active birds' : `Sync up to ${n} active birds`),
    images: (n: number | null) => (n === null ? 'Unlimited photos on the device' : n === 1 ? '1 photo per bird in the sync' : `${n} photos per bird in the sync`),
    extras: 'Web app, hand over by link and QR code, server backup',
    notes: [
      'Prices include VAT. The yearly plan costs about ten monthly fees.',
      `You can try every paid plan once for ${trialDays} days for free.`,
      'Active birds are those neither dead nor sold or given away. External ancestors do not count.',
      'If you cancel, your data stays on all your devices. The server copy is kept for 12 months.',
      'Paid plans start with the store versions. Until then the free account is available.',
    ],
  },
} as const;
