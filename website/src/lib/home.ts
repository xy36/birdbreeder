/** Texts of the start page in both languages. */
export const home = {
  de: {
    title: 'Birdbreeder – Zuchtverwaltung für Vogelzüchter',
    description:
      'Bestand, Zuchtpaare, Bruten, Stammbaum, Gesundheit und Finanzen – lokal auf dem Gerät oder mit Konto auf allen Geräten.',
    headline: 'Deine Zucht. Übersichtlich, auf jedem Gerät.',
    open: 'Im Browser öffnen',
    soon: 'Bald im App Store und bei Google Play.',
    featuresTitle: 'Was Birdbreeder kann',
    features: [
      ['Bestand', 'Vögel mit Ringnummer, Art, Farbe, Käfig und Fotos.'],
      ['Zucht', 'Zuchtpaare, Bruten, Eier und Erinnerungen an Termine.'],
      ['Stammbaum', 'Ahnentafel und Inzuchtwert für jede Verpaarung.'],
      ['Gesundheit', 'Behandlungen, Impfungen und Befunde pro Vogel.'],
      ['Finanzen', 'Einnahmen und Ausgaben, Auswertungen und Export.'],
      ['Übergabe', 'Vogel samt Ahnen und Fotos per Code an Käufer übergeben.'],
    ],
    modesTitle: 'Lokal oder mit Konto',
    modes: [
      ['Lokal, kostenlos', 'Alle Daten bleiben auf deinem Gerät. Kein Konto nötig.'],
      ['Mit Konto', 'Sync zwischen Handy, Tablet und Browser. Gratis bis 10 aktive Vögel, darüber ab 2,99 € im Monat.'],
    ],
    pricingLink: 'Alle Preise und Stufen',
    faqLink: 'Fragen und Antworten',
  },
  en: {
    title: 'Birdbreeder – breeding records for bird breeders',
    description:
      'Birds, pairs, clutches, pedigree, health and finances – on your device or, with an account, on all your devices.',
    headline: 'Your breeding records. Clear, on every device.',
    open: 'Open in the browser',
    soon: 'Coming soon to the App Store and Google Play.',
    featuresTitle: 'What Birdbreeder does',
    features: [
      ['Birds', 'Ring number, species, colour, cage and photos.'],
      ['Breeding', 'Pairs, clutches, eggs and reminders.'],
      ['Pedigree', 'Family tree and inbreeding coefficient for every pairing.'],
      ['Health', 'Treatments, vaccinations and findings per bird.'],
      ['Finances', 'Income and expenses, reports and export.'],
      ['Hand over', 'Pass a bird with ancestors and photos to a buyer by code.'],
    ],
    modesTitle: 'Local or with an account',
    modes: [
      ['Local, free', 'All data stays on your device. No account needed.'],
      ['With an account', 'Sync between phone, tablet and browser. Free up to 10 active birds, from €2.99 a month beyond.'],
    ],
    pricingLink: 'All plans and prices',
    faqLink: 'Questions and answers',
  },
} as const;
