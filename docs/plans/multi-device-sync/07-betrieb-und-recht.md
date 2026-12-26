# 07 Betrieb und Recht

> Dieses Kapitel ist eine Planungs-Checkliste, keine Rechtsberatung. Steuer-
> und Rechtsfragen vor dem Abo-Start mit einer Steuerberatung bzw. einem
> Rechtstext-Dienst klären.

## Gewerbe und Steuern (B-52)

- Vor dem Abo-Start (Gate G2): Gewerbe anmelden, steuerliche Einordnung klären
  (Kleinunternehmerregelung ja/nein), Fragebogen zur steuerlichen Erfassung.
- **Verkäufer sind Apple, Google und Paddle** (B-51). Sie führen die
  Umsatzsteuer gegenüber den Kunden ab und zahlen netto aus. Das vereinfacht die
  Buchhaltung deutlich.
- Apple Small Business Program und Google-Regelung für 15 % beantragen.
- Bankkonto bzw. Auszahlungsdaten in App Store Connect, Play Console, Paddle.

## Rechtstexte

Vor Phase 3 (erste personenbezogene Daten auf dem Server) braucht es:

| Text | Wo |
|---|---|
| Impressum | Webseite, App (Konto-Bereich) |
| Datenschutzerklärung | Webseite, App, Store-Einträge |
| AGB / Nutzungsbedingungen | Webseite, App, Paywall |
| Widerrufshinweise | Webseite. Für Käufe gelten die Regeln von Apple/Google/Paddle als Verkäufer. |

Am einfachsten über einen Rechtstext-Dienst mit Update-Service. Die Texte sind
mehrsprachig, mindestens DE/EN.

## Datenschutz (DSGVO)

Was die App tatsächlich verarbeitet, steht in
[12 – Angaben für die Rechtstexte](12-datenschutz-angaben.md).

- **Anbieter und Verträge zur Auftragsverarbeitung:**

  | Anbieter | Zweck | Region |
  |---|---|---|
  | Supabase | Datenbank, Auth, Storage, Funktionen | EU (Frankfurt) |
  | RevenueCat | Abo-Verwaltung | USA (DPF/SCC) |
  | Paddle | Zahlung im Web (eigener Verantwortlicher als Verkäufer) | UK/EU |
  | Sentry | Fehlerberichte | EU-Region |
  | Cloudflare | Hosting Webseite/Web-App | weltweit (DPF/SCC) |
  | Brevo | Auth-Mails | EU |
  | Hetzner | verschlüsselte Backups | Deutschland |
  | GitHub | führt das nächtliche Backup aus | USA |
  | Google (Anmeldung, freiwillig) | Anmelden mit Google-Konto | EU/USA (DPF) |
  | Google (FCM, Phase 6) | Push | USA (DPF/SCC) |

- **Verzeichnis der Verarbeitungstätigkeiten** und technische und
  organisatorische Maßnahmen (TOMs) dokumentieren, als kurzes Dokument im
  privaten Bereich.
- **Datensparsamkeit:**
  - Profil nur mit Anzeigename und E-Mail.
  - Kein Tracking in der App (B-56).
  - Sentry ohne IP-Adressen und ohne Inhalte, nur technische Daten.
- **Betroffenenrechte:**
  - Datenexport in App und Web, erstellt von der App selbst (Backup-Bundle bzw. Download im Web).
  - Konto löschen in App und Web (`account-delete`).
  - Berichtigung direkt in der App.
- **Kontakte des Züchters** (Käufer, Verkäufer) sind Daten Dritter. Der Nutzer
  ist dafür verantwortlich, wir verarbeiten sie im Auftrag. Das gehört in die
  AGB/Datenschutzerklärung.
- **Fristen:** Server-Bestand, solange das Konto besteht (B-97). Offene Übergabe-Pakete
  7 Tage. Logs und Fehlerberichte 30–90 Tage.

## Store-Regeln

- **Apple:**
  - Sign in with Apple, weil Google-Login angeboten wird.
  - Konto löschen in der App.
  - Käufe wiederherstellen.
  - Pflichtangaben in der Paywall (Preis, Laufzeit, automatische Verlängerung,
    AGB-/Datenschutz-Link).
  - Datenschutz-Angaben (Privacy Nutrition Label), Privacy Manifest.
  - Keine Hinweise auf günstigere Web-Käufe in der App, sofern das für den
    jeweiligen Markt nicht ausdrücklich erlaubt ist.
- **Google:** Formular zur Datensicherheit, Konto löschen per In-App-Funktion
  **und** Web-Link, Play Billing für digitale Abos.
- **Associated Domains / App Links** für `<domain>`.

## Betrieb

| Thema | Umsetzung |
|---|---|
| Fehlerberichte | Sentry (EU) für App, Web-App, Edge Functions (B-55) |
| Überwachung | Supabase-Dashboard und -Logs, externer Uptime-Check für `<domain>`, `app.<domain>` und eine Health-Funktion |
| Alarme | Mail bei Fehlerspitzen, fehlgeschlagenen Webhooks, Speicher > 80 % des Plans |
| Backups | Ab R3 ein eigener `pg_dump` + Storage-Kopie in einen getrennten EU-Speicher per GitHub Action, verschlüsselt: nächtlich, solange `prod` im Free-Plan ist, danach wöchentlich zusätzlich zu den täglichen Supabase-Backups (Pro). Wiederherstellung einmal pro Quartal in `dev` testen (B-57). |
| Mindestversion | `app_config.min_version` pro Plattform, um alte Apps vom Sync auszuschließen, wenn das Schema es erfordert |
| Notfall-Runbook | Kurze Anleitungen: Supabase down, Sync-Fehler, Webhook-Ausfall, Wiederherstellung, Schlüssel austauschen |
| Support | `support@<domain>`, FAQ, in der App „Problem melden“ mit App-Version, Gerät und Sync-Status (ohne Inhalte) |
| Sicherheit | Service-Role-Schlüssel nur serverseitig, Secrets in GitHub Environments, RLS-Tests in CI, Rate-Limits auf öffentlichen Funktionen, Abhängigkeiten aktualisieren (Dependabot) |

## Laufende Kosten (Größenordnung, vor dem Start prüfen)

Die Rechnung für 1.000 und 10.000 Konten steht in
[11 – Kostenmodell](11-kostenmodell.md).

Free-Plan von Supabase (Stand Dezember 2026, vor Nutzung prüfen): 500 MB
Datenbank, 1 GB Dateispeicher, 5 GB Traffic, keine Backups, Pausierung nach
einer Woche ohne Zugriffe. Für Entwicklung, R3 und eine kleine Beta reicht das;
die Pausierung betrifft ein Projekt mit echten Nutzern praktisch nicht, `dev`
wird bei Bedarf im Dashboard wieder gestartet.

| Posten | Start | Bemerkung |
|---|---|---|
| Supabase `prod` | 0, ab R5 ca. 25 $/Monat | Free-Plan bis zum öffentlichen Abo-Start, dann Pro (B-66). Pro enthält u. a. 8 GB Datenbank, 100 GB Dateispeicher, tägliche Backups |
| Supabase `dev` | 0 | Free-Plan |
| RevenueCat | 0 bis zu einem Umsatz-Freibetrag, danach ca. 1 % | |
| Paddle | ca. 5 % + 0,50 $ pro Web-Transaktion | |
| Apple / Google Store-Anteil | 15 % (Small Business / Abos) | |
| Apple Developer | 99 $/Jahr | entfällt, falls schon vorhanden |
| Cloudflare Pages | 0 | |
| Sentry | 0 (Developer-Plan) | |
| SMTP | 0–15 €/Monat | je nach Volumen |
| Rechtstexte | ca. 5–15 €/Monat | Rechtstext-Dienst |
| Domain | vorhanden | |

Bis R4 (Beta) liegen die Fixkosten fast bei null. Ab dem öffentlichen Start (R5) grob **30–110 $/Monat**. Ein Abo S bringt netto ca.
2,14 €, ein Abo M ca. 3,57 € (B-09). Bei gemischten Stufen sind die Fixkosten
nach etwa 15–40 zahlenden Nutzern gedeckt.
