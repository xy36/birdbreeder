import { locales, type Lang } from './i18n';

/**
 * The plans shown on the pricing page (B-09, chapter 01).
 *
 * `plan` is the server's name in `plan_limits`; a test checks the limits
 * against the migrations, so the page never promises more than the server
 * allows. Prices are in euro cents, VAT included.
 */
export interface Plan {
  plan: 'free' | 'sync_s' | 'sync_m' | 'sync_l';
  /** Active birds a user can have before adding more needs a bigger plan;
   *  `null` means no limit. */
  activeBirds: number | null;
  /** Photos per bird in the sync. */
  imagesPerBird: number;
  monthly: number;
  yearly: number;
}

export const plans: readonly Plan[] = [
  { plan: 'free', activeBirds: 10, imagesPerBird: 1, monthly: 0, yearly: 0 },
  { plan: 'sync_s', activeBirds: 50, imagesPerBird: 3, monthly: 299, yearly: 2999 },
  { plan: 'sync_m', activeBirds: 200, imagesPerBird: 5, monthly: 499, yearly: 4999 },
  { plan: 'sync_l', activeBirds: null, imagesPerBird: 10, monthly: 899, yearly: 8999 },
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
    description: 'Gratis bis 10 aktive Vögel, Abos ab 2,99 € im Monat. Alle Funktionen in jeder Stufe.',
    headline: 'Preise',
    lead: 'Alle Funktionen der App sind in jeder Stufe enthalten, auch der Abgleich zwischen deinen Geräten. Die Stufen unterscheiden sich nur darin, wie viele aktive Vögel und Fotos pro Vogel dazugehören.',
    names: { free: 'Gratis-Konto', sync_s: 'Abo S', sync_m: 'Abo M', sync_l: 'Abo L' },
    free: 'kostenlos',
    perMonth: 'im Monat',
    perYear: (amount: string) => `oder ${amount} im Jahr`,
    birds: (n: number | null) => (n === null ? 'Aktive Vögel ohne Grenze' : `Bis ${n} aktive Vögel`),
    images: (n: number) => (n === 1 ? '1 Foto pro Vogel im Sync' : `${n} Fotos pro Vogel im Sync`),
    extras: 'Web-App, Übergaben per Link und QR-Code, Server-Backup',
    notes: [
      'Preise inklusive Mehrwertsteuer. Das Jahresabo kostet etwa zehn Monatsbeiträge.',
      `Jede Abo-Stufe kannst du einmal ${trialDays} Tage kostenlos testen.`,
      'Aktiv sind Vögel, die weder verstorben noch verkauft oder abgegeben sind. Externe Ahnen zählen nicht.',
      'Kündigst du, bleibt alles erhalten: Du siehst und bearbeitest weiter jeden Vogel. Neue aktive Vögel legst du dann erst wieder an, wenn du unter 10 bist.',
      'Die Abos starten mit den Store-Versionen. Bis dahin gibt es das Gratis-Konto.',
    ],
  },
  en: {
    title: 'Pricing – Birdbreeder',
    description: 'Free up to 10 active birds, plans from €2.99 a month. All features in every plan.',
    headline: 'Pricing',
    lead: 'Every plan has all features of the app, including the sync between your devices. The plans only differ in how many active birds and photos per bird are included.',
    names: { free: 'Free account', sync_s: 'Plan S', sync_m: 'Plan M', sync_l: 'Plan L' },
    free: 'free',
    perMonth: 'a month',
    perYear: (amount: string) => `or ${amount} a year`,
    birds: (n: number | null) => (n === null ? 'No limit on active birds' : `Up to ${n} active birds`),
    images: (n: number) => (n === 1 ? '1 photo per bird in the sync' : `${n} photos per bird in the sync`),
    extras: 'Web app, hand over by link and QR code, server backup',
    notes: [
      'Prices include VAT. The yearly plan costs about ten monthly fees.',
      `You can try every paid plan once for ${trialDays} days for free.`,
      'Active birds are those neither dead nor sold or given away. External ancestors do not count.',
      'If you cancel, everything stays: you can still view and edit every bird. You can only add new active birds again once you have fewer than 10.',
      'Paid plans start with the store versions. Until then the free account is available.',
    ],
  },
  es: {
    title: 'Precios – Birdbreeder',
    description: 'Gratis hasta 10 aves activas, planes desde 2,99 € al mes. Todas las funciones en cada plan.',
    headline: 'Precios',
    lead: 'Todos los planes incluyen todas las funciones de la app, también la sincronización entre tus dispositivos. Solo se diferencian en cuántas aves activas y fotos por ave incluyen.',
    names: { free: 'Cuenta gratuita', sync_s: 'Plan S', sync_m: 'Plan M', sync_l: 'Plan L' },
    free: 'gratis',
    perMonth: 'al mes',
    perYear: (amount: string) => `o ${amount} al año`,
    birds: (n: number | null) => (n === null ? 'Aves activas sin límite' : `Hasta ${n} aves activas`),
    images: (n: number) => (n === 1 ? '1 foto por ave en la sincronización' : `${n} fotos por ave en la sincronización`),
    extras: 'App web, entrega por enlace y código QR, copia de seguridad en el servidor',
    notes: [
      'Precios con IVA incluido. El plan anual cuesta unas diez cuotas mensuales.',
      `Puedes probar cada plan de pago una vez durante ${trialDays} días gratis.`,
      'Son activas las aves que no han muerto ni se han vendido o cedido. Los ancestros externos no cuentan.',
      'Si cancelas, todo se conserva: sigues viendo y editando cada ave. Solo podrás añadir nuevas aves activas cuando tengas menos de 10.',
      'Los planes de pago empiezan con las versiones de las tiendas. Hasta entonces está disponible la cuenta gratuita.',
    ],
  },
  fr: {
    title: 'Tarifs – Birdbreeder',
    description: 'Gratuit jusqu’à 10 oiseaux actifs, forfaits à partir de 2,99 € par mois. Toutes les fonctions dans chaque forfait.',
    headline: 'Tarifs',
    lead: 'Chaque forfait comprend toutes les fonctions de l’app, y compris la synchronisation entre vos appareils. Les forfaits ne diffèrent que par le nombre d’oiseaux actifs et de photos par oiseau.',
    names: { free: 'Compte gratuit', sync_s: 'Forfait S', sync_m: 'Forfait M', sync_l: 'Forfait L' },
    free: 'gratuit',
    perMonth: 'par mois',
    perYear: (amount: string) => `ou ${amount} par an`,
    birds: (n: number | null) => (n === null ? 'Oiseaux actifs sans limite' : `Jusqu’à ${n} oiseaux actifs`),
    images: (n: number) => (n === 1 ? '1 photo par oiseau dans la synchronisation' : `${n} photos par oiseau dans la synchronisation`),
    extras: 'App web, cession par lien et QR code, sauvegarde sur le serveur',
    notes: [
      'Prix TTC. Le forfait annuel coûte environ dix mensualités.',
      `Vous pouvez essayer chaque forfait payant une fois gratuitement pendant ${trialDays} jours.`,
      'Sont actifs les oiseaux qui ne sont ni morts, ni vendus, ni cédés. Les ancêtres externes ne comptent pas.',
      'Si vous résiliez, tout est conservé : vous pouvez toujours consulter et modifier chaque oiseau. Vous ne pourrez ajouter de nouveaux oiseaux actifs que lorsque vous en aurez moins de 10.',
      'Les forfaits payants démarrent avec les versions des stores. D’ici là, le compte gratuit est disponible.',
    ],
  },
  it: {
    title: 'Prezzi – Birdbreeder',
    description: 'Gratis fino a 10 uccelli attivi, piani da 2,99 € al mese. Tutte le funzioni in ogni piano.',
    headline: 'Prezzi',
    lead: 'Ogni piano include tutte le funzioni dell’app, compresa la sincronizzazione tra i tuoi dispositivi. I piani differiscono solo per il numero di uccelli attivi e di foto per uccello.',
    names: { free: 'Account gratuito', sync_s: 'Piano S', sync_m: 'Piano M', sync_l: 'Piano L' },
    free: 'gratis',
    perMonth: 'al mese',
    perYear: (amount: string) => `o ${amount} all’anno`,
    birds: (n: number | null) => (n === null ? 'Uccelli attivi senza limiti' : `Fino a ${n} uccelli attivi`),
    images: (n: number) => (n === 1 ? '1 foto per uccello nella sincronizzazione' : `${n} foto per uccello nella sincronizzazione`),
    extras: 'App web, cessione tramite link e codice QR, backup sul server',
    notes: [
      'Prezzi IVA inclusa. Il piano annuale costa circa dieci mensilità.',
      `Puoi provare gratis ogni piano a pagamento una volta per ${trialDays} giorni.`,
      'Sono attivi gli uccelli che non sono morti né venduti o ceduti. Gli antenati esterni non contano.',
      'Se disdici, tutto resta: puoi ancora vedere e modificare ogni uccello. Potrai aggiungere nuovi uccelli attivi solo quando ne avrai meno di 10.',
      'I piani a pagamento partono con le versioni negli store. Fino ad allora è disponibile l’account gratuito.',
    ],
  },
  nl: {
    title: 'Prijzen – Birdbreeder',
    description: 'Gratis tot 10 actieve vogels, abonnementen vanaf € 2,99 per maand. Alle functies in elk abonnement.',
    headline: 'Prijzen',
    lead: 'Elk abonnement bevat alle functies van de app, ook de synchronisatie tussen je apparaten. De abonnementen verschillen alleen in hoeveel actieve vogels en foto’s per vogel erbij horen.',
    names: { free: 'Gratis account', sync_s: 'Abonnement S', sync_m: 'Abonnement M', sync_l: 'Abonnement L' },
    free: 'gratis',
    perMonth: 'per maand',
    perYear: (amount: string) => `of ${amount} per jaar`,
    birds: (n: number | null) => (n === null ? 'Onbeperkt actieve vogels' : `Tot ${n} actieve vogels`),
    images: (n: number) => (n === 1 ? '1 foto per vogel in de synchronisatie' : `${n} foto’s per vogel in de synchronisatie`),
    extras: 'Web-app, overdracht via link en QR-code, back-up op de server',
    notes: [
      'Prijzen inclusief btw. Het jaarabonnement kost ongeveer tien maandbedragen.',
      `Elk betaald abonnement kun je één keer ${trialDays} dagen gratis proberen.`,
      'Actief zijn vogels die niet overleden, verkocht of weggegeven zijn. Externe voorouders tellen niet mee.',
      'Zeg je op, dan blijft alles bewaard: je kunt elke vogel blijven bekijken en bewerken. Nieuwe actieve vogels voeg je pas weer toe als je er minder dan 10 hebt.',
      'Betaalde abonnementen starten met de versies in de stores. Tot dan is het gratis account beschikbaar.',
    ],
  },
} as const;
