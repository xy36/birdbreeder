import { locales, type Lang } from './i18n';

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
export function euro(cents: number, lang: Lang): string {
  return new Intl.NumberFormat(locales[lang], {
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
  es: {
    title: 'Precios – Birdbreeder',
    description: 'Gratis en tu dispositivo, cuenta gratuita hasta 10 aves activas, planes desde 2,99 € al mes.',
    headline: 'Precios',
    lead: 'Todos los planes incluyen todas las funciones de la app. Solo se diferencian en cuánto lleva la sincronización entre tus dispositivos.',
    names: { local: 'Local', free: 'Cuenta gratuita', sync_s: 'Plan S', sync_m: 'Plan M', sync_l: 'Plan L' },
    free: 'gratis',
    perMonth: 'al mes',
    perYear: (amount: string) => `o ${amount} al año`,
    noAccount: 'Sin cuenta, todos los datos se quedan en el dispositivo',
    noSync: 'Sin sincronización, entrega mediante archivo',
    birds: (n: number | null) => (n === null ? 'Sincronización sin límite de aves activas' : `Sincronización de hasta ${n} aves activas`),
    images: (n: number | null) => (n === null ? 'Fotos ilimitadas en el dispositivo' : n === 1 ? '1 foto por ave en la sincronización' : `${n} fotos por ave en la sincronización`),
    extras: 'App web, entrega por enlace y código QR, copia de seguridad en el servidor',
    notes: [
      'Precios con IVA incluido. El plan anual cuesta unas diez cuotas mensuales.',
      `Puedes probar cada plan de pago una vez durante ${trialDays} días gratis.`,
      'Son activas las aves que no han muerto ni se han vendido o cedido. Los ancestros externos no cuentan.',
      'Si cancelas, tus datos se quedan en todos tus dispositivos. La copia del servidor se conserva 12 meses.',
      'Los planes de pago empiezan con las versiones de las tiendas. Hasta entonces está disponible la cuenta gratuita.',
    ],
  },
  fr: {
    title: 'Tarifs – Birdbreeder',
    description: 'Gratuit sur votre appareil, compte gratuit jusqu’à 10 oiseaux actifs, forfaits à partir de 2,99 € par mois.',
    headline: 'Tarifs',
    lead: 'Chaque forfait comprend toutes les fonctions de l’app. Les forfaits ne diffèrent que par ce que la synchronisation entre vos appareils prend en charge.',
    names: { local: 'Local', free: 'Compte gratuit', sync_s: 'Forfait S', sync_m: 'Forfait M', sync_l: 'Forfait L' },
    free: 'gratuit',
    perMonth: 'par mois',
    perYear: (amount: string) => `ou ${amount} par an`,
    noAccount: 'Sans compte, toutes les données restent sur l’appareil',
    noSync: 'Pas de synchronisation, cession par fichier',
    birds: (n: number | null) => (n === null ? 'Synchronisation sans limite d’oiseaux actifs' : `Synchronisation jusqu’à ${n} oiseaux actifs`),
    images: (n: number | null) => (n === null ? 'Photos illimitées sur l’appareil' : n === 1 ? '1 photo par oiseau dans la synchronisation' : `${n} photos par oiseau dans la synchronisation`),
    extras: 'App web, cession par lien et QR code, sauvegarde sur le serveur',
    notes: [
      'Prix TTC. Le forfait annuel coûte environ dix mensualités.',
      `Vous pouvez essayer chaque forfait payant une fois gratuitement pendant ${trialDays} jours.`,
      'Sont actifs les oiseaux qui ne sont ni morts, ni vendus, ni cédés. Les ancêtres externes ne comptent pas.',
      'Si vous résiliez, vos données restent sur tous vos appareils. La copie sur le serveur est conservée 12 mois.',
      'Les forfaits payants démarrent avec les versions des stores. D’ici là, le compte gratuit est disponible.',
    ],
  },
  it: {
    title: 'Prezzi – Birdbreeder',
    description: 'Gratis sul tuo dispositivo, account gratuito fino a 10 uccelli attivi, piani da 2,99 € al mese.',
    headline: 'Prezzi',
    lead: 'Ogni piano include tutte le funzioni dell’app. I piani differiscono solo per quanto porta la sincronizzazione tra i tuoi dispositivi.',
    names: { local: 'Locale', free: 'Account gratuito', sync_s: 'Piano S', sync_m: 'Piano M', sync_l: 'Piano L' },
    free: 'gratis',
    perMonth: 'al mese',
    perYear: (amount: string) => `o ${amount} all’anno`,
    noAccount: 'Senza account, tutti i dati restano sul dispositivo',
    noSync: 'Nessuna sincronizzazione, cessione tramite file',
    birds: (n: number | null) => (n === null ? 'Sincronizzazione senza limiti di uccelli attivi' : `Sincronizzazione fino a ${n} uccelli attivi`),
    images: (n: number | null) => (n === null ? 'Foto illimitate sul dispositivo' : n === 1 ? '1 foto per uccello nella sincronizzazione' : `${n} foto per uccello nella sincronizzazione`),
    extras: 'App web, cessione tramite link e codice QR, backup sul server',
    notes: [
      'Prezzi IVA inclusa. Il piano annuale costa circa dieci mensilità.',
      `Puoi provare gratis ogni piano a pagamento una volta per ${trialDays} giorni.`,
      'Sono attivi gli uccelli che non sono morti né venduti o ceduti. Gli antenati esterni non contano.',
      'Se disdici, i tuoi dati restano su tutti i tuoi dispositivi. La copia sul server viene conservata per 12 mesi.',
      'I piani a pagamento partono con le versioni negli store. Fino ad allora è disponibile l’account gratuito.',
    ],
  },
  nl: {
    title: 'Prijzen – Birdbreeder',
    description: 'Gratis op je apparaat, gratis account tot 10 actieve vogels, abonnementen vanaf € 2,99 per maand.',
    headline: 'Prijzen',
    lead: 'Elk abonnement bevat alle functies van de app. De abonnementen verschillen alleen in hoeveel de synchronisatie tussen je apparaten meeneemt.',
    names: { local: 'Lokaal', free: 'Gratis account', sync_s: 'Abonnement S', sync_m: 'Abonnement M', sync_l: 'Abonnement L' },
    free: 'gratis',
    perMonth: 'per maand',
    perYear: (amount: string) => `of ${amount} per jaar`,
    noAccount: 'Geen account, alle gegevens blijven op het apparaat',
    noSync: 'Geen synchronisatie, overdracht via bestand',
    birds: (n: number | null) => (n === null ? 'Synchronisatie zonder limiet op actieve vogels' : `Synchronisatie tot ${n} actieve vogels`),
    images: (n: number | null) => (n === null ? 'Onbeperkt foto’s op het apparaat' : n === 1 ? '1 foto per vogel in de synchronisatie' : `${n} foto’s per vogel in de synchronisatie`),
    extras: 'Web-app, overdracht via link en QR-code, back-up op de server',
    notes: [
      'Prijzen inclusief btw. Het jaarabonnement kost ongeveer tien maandbedragen.',
      `Elk betaald abonnement kun je één keer ${trialDays} dagen gratis proberen.`,
      'Actief zijn vogels die niet overleden, verkocht of weggegeven zijn. Externe voorouders tellen niet mee.',
      'Zeg je op, dan blijven je gegevens op al je apparaten. De kopie op de server blijft 12 maanden bewaard.',
      'Betaalde abonnementen starten met de versies in de stores. Tot dan is het gratis account beschikbaar.',
    ],
  },
} as const;
