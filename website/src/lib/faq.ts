/**
 * Questions and answers of the FAQ page, in the same order in both
 * languages. Answers describe what the app does today; keep them in step
 * with the plan in `docs/plans/multi-device-sync/`.
 */
export const faq = {
  de: {
    title: 'Fragen und Antworten – Birdbreeder',
    description: 'Sync, Datenexport, Konto löschen, Übergaben und die Web-App.',
    headline: 'Fragen und Antworten',
    items: [
      ['Brauche ich ein Konto?',
        'Nein. Ohne Konto bleiben alle Daten auf deinem Gerät, und du kannst jede Funktion nutzen. Ein Konto brauchst du für den Sync zwischen mehreren Geräten und für Übergaben per Link oder QR-Code.'],
      ['Wie funktioniert der Sync?',
        'Melde dich unter Mehr → Konto an und tippe bei „Sync“ auf „Einschalten“. Danach gleicht die App Änderungen von selbst ab. Ohne Verbindung arbeitest du normal weiter, abgeglichen wird, sobald das Gerät wieder online ist. Ändern zwei Geräte dasselbe Feld, gilt die letzte Änderung; Änderungen an verschiedenen Feldern bleiben beide erhalten.'],
      ['Was passiert, wenn ich mehr Vögel habe, als meine Stufe erlaubt?',
        'Mit dem Gratis-Konto gibt es dann keinen Sync, sondern einen Hinweis auf die Abos; Konto und Übergaben funktionieren weiter. Mit einem Abo bekommst du zuerst einen Hinweis und 14 Tage Zeit, danach pausiert der Sync. Auf dem Gerät kannst du immer weiterarbeiten.'],
      ['Wo liegen meine Daten?',
        'Immer auf deinem Gerät. Mit Konto und Sync liegt zusätzlich eine Kopie auf unserem Server bei Supabase in der EU (Frankfurt).'],
      ['Wie exportiere ich meine Daten?',
        'In der App unter Mehr → Konto → „Daten exportieren“ oder „Manuelles Backup“. Du bekommst eine Backup-Datei mit allen Daten und Fotos, die du jederzeit wieder einspielen kannst. Im Browser wird die Datei heruntergeladen; sehr viele Fotos lädst du dort getrennt als Zip-Dateien herunter.'],
      ['Wie lösche ich mein Konto?',
        'In der App unter Mehr → Konto → „Konto löschen“. Dein Konto und alle Daten auf dem Server werden sofort gelöscht, auch offene Übergaben. Die Daten auf deinem Gerät bleiben erhalten. Ein Abo im App Store oder bei Google Play kündigst du dort.'],
      ['Was passiert, wenn ich mein Abo kündige?',
        'Deine Daten bleiben auf allen Geräten. Der Bestand auf dem Server bleibt 12 Monate erhalten und wird erst nach einer Ankündigung gelöscht.'],
      ['Wie übergebe ich einen Vogel an einen Käufer?',
        'Öffne den Vogel und wähle „Übergeben“. Mit Konto bekommst du einen Code, einen Link und einen QR-Code; der Käufer nimmt den Vogel samt Ahnen und Fotos in der App oder im Browser an. Ohne Konto erstellst du einen Vogelpass als Datei, den der Käufer unter „Vogelpass importieren“ einliest. Nach der Annahme steht der Vogel bei dir als verkauft.'],
      ['Kann ich Birdbreeder im Browser nutzen?',
        'Ja, mit „Im Browser öffnen“ auf der Startseite. Die Daten liegen dann im Speicher des Browsers; mit Konto werden sie mit deinen anderen Geräten abgeglichen. Nutze die App in einem Tab zur Zeit; ein zweiter Tab bietet an, sie dorthin zu holen.'],
    ],
  },
  en: {
    title: 'Questions and answers – Birdbreeder',
    description: 'Sync, data export, deleting your account, handing over birds and the web app.',
    headline: 'Questions and answers',
    items: [
      ['Do I need an account?',
        'No. Without an account all data stays on your device and every feature works. You need an account to sync between devices and to hand over birds by link or QR code.'],
      ['How does the sync work?',
        'Sign in under More → Account and tap “Turn on” next to “Sync”. From then on the app syncs changes by itself. Offline you keep working as usual; the sync catches up once the device is online again. If two devices change the same field, the latest change wins; changes to different fields are both kept.'],
      ['What happens if I have more birds than my plan allows?',
        'With the free account there is no sync then, only a pointer to the paid plans; the account and handovers keep working. With a paid plan you first get a notice and 14 days, then the sync pauses. You can always keep working on the device.'],
      ['Where is my data stored?',
        'Always on your device. With an account and sync, a copy is also kept on our server at Supabase in the EU (Frankfurt).'],
      ['How do I export my data?',
        'In the app under More → Account → “Export data” or “Manual backup”. You get a backup file with all data and photos that you can restore at any time. In the browser the file is downloaded; a large number of photos is downloaded separately as zip files there.'],
      ['How do I delete my account?',
        'In the app under More → Account → “Delete account”. Your account and all data on the server are deleted right away, open handovers included. The data on your device stays. Cancel an App Store or Google Play subscription in the store.'],
      ['What happens if I cancel my plan?',
        'Your data stays on all your devices. The server copy is kept for 12 months and only deleted after notice.'],
      ['How do I hand over a bird to a buyer?',
        'Open the bird and choose “Hand over”. With an account you get a code, a link and a QR code; the buyer accepts the bird with its ancestors and photos in the app or in the browser. Without an account you create a bird passport file that the buyer reads in with “Import bird passport”. Once accepted, the bird is marked as sold on your side.'],
      ['Can I use Birdbreeder in the browser?',
        'Yes, with “Open in the browser” on the start page. The data is then kept in the browser’s storage; with an account it is synced with your other devices. Use the app in one tab at a time; a second tab offers to move it there.'],
    ],
  },
} as const;
