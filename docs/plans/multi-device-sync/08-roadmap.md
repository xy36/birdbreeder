# 08 Roadmap

Aufwand grob in Personentagen (PT) für eine Person mit Projektkenntnis. Bei
Teilzeit verlängern sich die Phasen entsprechend. Phase 0 und Phase 1 können
parallel laufen.

```
Phase 0  Prototyp eigener Sync ──G1──────┐
Phase 1  Vorbereitung (ohne Server) ─────┤──► Phase 2 Datenmodell ──► Phase 3 Konto + Übergabe
                                         │                                  │
                                         │          G2 (Recht/Gewerbe) ──►  ▼
                                         └───────────────────────────► Phase 4 Sync + Abo (Beta) ──G3──► Phase 5 Web ──► Phase 6 Ausbau
```

Die Pakete stehen als GitHub-Issues mit dem Label
[`roadmap`](https://github.com/xy36/birdbreeder/issues?q=label%3Aroadmap) im
Repository, je Phase ein Milestone; die Gates haben das Label `gate`.

## Phase 0: Prototyp eigener Sync und Entscheidungen (≈ 10–14 PT)

| Nr. | Arbeitspaket | Ergebnis |
|---|---|---|
| 0.1 | Supabase `dev` anlegen (EU), lokale Supabase-Umgebung im Repository (`supabase/`) | lauffähiges Backend für den Prototyp |
| 0.2 | Prototyp eigener Sync (B-15a) für `birds` + `bird_images`: `sync_push`/`sync_pull` in SQL, Outbox, Hybrid Logical Clock, Zeitstempel pro Feld, Löschmarkierung; Migration einer Schema-8-Datenbank; Drift-Streams | Messergebnisse zu K2, K3, K5 |
| 0.3 | Sync-Konvergenz-Testtreiber (B-75) | Entscheidungsgrundlage K1 |
| 0.4 | Web-Test: Cross-Origin-Header zusammen mit OAuth-Weiterleitung und Paddle-Checkout | Befund zu K4 |
| 0.4a | Edge Functions: Region festlegen (Liste der gültigen Regionen), prüfen, ob RevenueCat-Webhooks eigene Header erlauben | Befund für Kapitel 04 |
| 0.5 | Kostenmodell für 1.000 / 10.000 Nutzer (Supabase-Kontingente: Datenbank, Speicher, Traffic, Funktionsaufrufe) | Grundlage für B-66 |
| 0.6 | Rahmen: Rechtstext-Dienst auswählen, Verträge zur Auftragsverarbeitung sichten, Store-Regeln zusammenfassen | Checkliste für G2 |

**Gate G1:** Go/No-Go für den eigenen Sync anhand von K1–K5 (Kapitel 03).
Entschieden am 25.12.2026: Go (B-108).
Scheitert er, wird PowerSync als Reserve geprüft.

## Phase 1: Vorbereitung ohne Server (≈ 20–30 PT) → Release R1

| Nr. | Arbeitspaket | Abnahme |
|---|---|---|
| 1.0 | CI aufsetzen: `ci.yml` (Analyse, Format, alle bestehenden Tests inklusive Migrationstests „Schema N → neueste“ für alle N, B-19a), Branch-Schutz auf `main`, Secret Scanning/Push Protection, Dependabot | Jeder PR wird automatisch geprüft |
| 1.1 | Reaktive Repositories (`watchAll`/`watchById`), `BirdBreederCubit` auf Streams umstellen | Eine Änderung in der Datenbank erscheint ohne Neustart in der UI. Bestehende Tests sind grün. |
| 1.2 | Repository setzt `created`/`updated` zuverlässig. Neue IDs als UUIDv7. | Unit-Tests |
| 1.3 | `dart:io` hinter Schnittstellen (`lib/services/platform/`), 21 betroffene Dateien | `flutter build web` kompiliert. Mobile verhält sich unverändert. |
| 1.4 | Tablet-Layout (B-45): seitliche Navigation, Master-Detail für Vögel, Paare, Bruten, breite Tabellen | Bedienbar auf dem iPad im Hoch- und Querformat |
| 1.5 | Vorschaubilder erzeugen (neu und nachträglich im Hintergrund) | Listen laden Vorschaubilder statt Originale |
| 1.6 | Vogelpass v1: Format, Export, Import mit Vorschau, Zuordnung von Arten/Farben und Verkäufer-Kontakt (B-38b), externe Ahnen, Wiederverwendung über `origin_bird_id`, Finanzvorschlag | Ein Vogel mit 3 Generationen kommt mit Bildern und Gesundheitsdaten von Gerät A nach B. Die Ahnentafel ist vollständig. |
| 1.7 | Ahnentafel und Listen kennzeichnen externe Ahnen bzw. blenden sie aus | Widget-Tests |
| 1.8 | i18n (6 Sprachen), Migrationstest für die neuen Felder (`is_external`, Herkunft) | Tests grün |
| 1.9 | Google Fonts als Assets, Nachladen aus (B-81). Web-Plattform anlegen (`web/`), Build ohne CDN in CI | Keine Anfragen an Google-Server, `flutter build web --wasm` in CI grün |
| 1.10 | Fixture-Generator für große Bestände, anonymisiertes Backup als Migrations-Fixture | in Tests verfügbar |
| 1.11 | Kompatibilität (B-19a): Backup-Format 3 mit Schema-Version im Manifest; Testdaten aus v1.13 und v1.18 (echte, anonymisierte Backups) als Fixtures; Test „altes Backup in neuer App“ | Backup aus v1.13 lässt sich wiederherstellen, alle Daten sind da |

Der Teil des Datenmodells, der für Phase 1 nötig ist (Herkunftsfelder,
`is_external`), kommt schon hier als Drift-Migration. Alles
Sync-Spezifische folgt in Phase 2.

## Phase 2: Datenmodell für den Sync und Papierkorb (≈ 8–15 PT, nach G1) → Release R2

| Nr. | Arbeitspaket | Abnahme |
|---|---|---|
| 2.1 | `workspace_id` lokal einführen (`WorkspaceService`), `created`/`updated` nicht null, `deleted` in allen Tabellen (B-16b) | Migrationstest mit echtem Backup |
| 2.2 | Sync-Grundlagen lokal: Outbox-Tabelle, Hybrid Logical Clock, Zeitstempel pro Feld, Datumswerte als ISO-Text | Bestehende Nutzer merken nichts |
| 2.3 | Backup/Wiederherstellen kompatibel mit alt und neu | Alte Backups lassen sich einspielen |
| 2.4 | Papierkorb (B-16b): Löschen markiert statt löscht, inklusive abhängiger Einträge; Bildschirm „Papierkorb“ mit Wiederherstellen; endgültiges Löschen nach 30 Tagen | Gelöschter Vogel kommt mit Bildern und Gesundheitseinträgen zurück |

## Phase 3: Backend, kostenloses Konto, Übergabe per Link (≈ 25–35 PT) → Release R3

| Nr. | Arbeitspaket | Abnahme |
|---|---|---|
| 3.1 | Supabase `prod` (Free-Plan, B-66), Migrationen für Verwaltungs- und Fachtabellen, RLS, Trigger, `link_workspace`/`get_my_workspace`, pgTAP-Tests, Schema-Vergleich Drift ↔ Postgres, CI/CD (Kapitel 04) | Tests in CI grün, `dev`/`prod` deployen automatisch |
| 3.2 | Auth: E-Mail/Passwort, Apple, Google. SMTP mit eigener Domain, Mailvorlagen in 6 Sprachen | Anmelden auf iOS, Android und im Web-Prototyp |
| 3.3 | App: Onboarding-Wahl, Anmelden/Registrieren, Konto-Bereich, Abmelden mit Auswahl, Konto löschen (Edge Function `account-delete`), Datenexport, freezed-Klassen für die Server-Schnittstellen | Store-Anforderungen erfüllt (Konto löschen) |
| 3.4 | Übergaben serverseitig: RPC `create/accept/revoke/list/ack_transfer`, Storage-Bucket `transfers` mit RLS, Edge Function `transfer-public`, Rate-Limits | pgTAP- und Deno-Tests |
| 3.5 | App: Übergabe per Link/QR, „Meine Übergaben“, Annahme mit lokalem Import (derselbe Import wie beim Vogelpass), Status beim Verkäufer (B-38a) | Zwei Testkonten ohne Sync übergeben einen Vogel samt Ahnen und Bildern. |
| 3.6 | Webseite (Astro): Start, Rechtliches, `/t/<code>` mit Link-Vorschau, `.well-known`-Dateien, Deployment | WhatsApp zeigt die Vorschau. Universal Link öffnet die App. |
| 3.7 | Deep Links in der App (`app_links`, Associated Domains, App Links) | iOS und Android öffnen `/t/<code>` in der App |
| 3.8 | Rechtstexte online, Datenschutz-Angaben in den Stores aktualisiert | vor dem Release |
| 3.9 | Sentry für App und Funktionen | Fehler kommen an |
| 3.10 | DNS zu Cloudflare (B-80, Schritte in Kapitel 10), Cloudflare Pages für Webseite, Mail-DNS (SPF/DKIM/DMARC) | Mails kommen nicht im Spam an |
| 3.11 | `server.yml` und `deploy.yml` (Kapitel 09/10), Codemagic-Flavors mit Server-Schlüsseln | Release-Tag deployt Server, Web und startet Codemagic |
| 3.12 | Eigener Backup-Export (B-57, B-66): nächtlicher `pg_dump` + Storage-Kopie per GitHub Action in einen getrennten EU-Speicher, verschlüsselt, nie als Actions-Artefakt (das Repository ist öffentlich); Wiederherstellung dokumentiert | Wiederherstellungstest in `dev` vor R3 |

## Gate G2: Bereit zum Verkaufen (vor Phase 4)

- Gewerbe angemeldet, steuerliche Einordnung geklärt.
- Preise und Grenzen S/M/L beschlossen (B-09) ✓ 12.12.2026; Produkte und Testphase in App Store, Play und Paddle angelegt.
- Verträge mit App Store (Paid Apps), Play Console (Merchant), Paddle,
  RevenueCat.
- AGB inklusive Abo-Bedingungen online.

## Phase 4: Sync und Abo, Beta (≈ 33–50 PT) → Release R4 (Beta) / R5

| Nr. | Arbeitspaket | Abnahme |
|---|---|---|
| 4.1 | Sync-Modul (eigener Sync, B-15a): Push/Pull-Worker mit Backoff, Zustände und Sync-Status-UI | Zustandsautomat mit Unit-Tests |
| 4.2 | Erstes Gerät verknüpfen (Backup, Upload mit Fortschritt), weiteres Gerät (Backup, Übernahme), Abmelden | Integrationstests gegen die lokale Supabase-Instanz |
| 4.3 | Bilder: Upload-Warteschlange, Bild-Limit, Vorschaubilder/Originale bei Bedarf, Aufräumjob | 500 Bilder synchronisieren ohne Duplikate |
| 4.4 | Kontingent: View, Trigger, Kulanz, Pause. Anzeige in der App | pgTAP- und Widget-Tests |
| 4.5 | RevenueCat: Produkte in beiden Stores, Offerings, Paywall, Käufe wiederherstellen, Webhook-Funktion | Testkäufe (Sandbox) setzen den Plan korrekt |
| 4.6 | Übergabe mit Sync: Import in der App, danach Upload über den Sync inklusive Bilder | Die angenommene Übergabe ist wenige Sekunden später auf allen Geräten des Käufers |
| 4.7 | Zeitpläne (`pg_cron`): Kulanz/Pause, Abo-Ende, Lösch-Erinnerungen über `send-mail`, Löschung nach 12 Monaten, `storage-cleanup` | pgTAP-Tests mit verschobener Zeit |
| 4.8 | Mindestversion, Alarme, Runbook; Backup-Export (aus 3.12) auf Bilder der Beta prüfen | Wiederherstellungstest in `dev` |
| 4.9 | Geschlossene Beta (TestFlight / Play Testing) mit 10–30 Züchtern und echten Beständen | Exit-Kriterien G3 |
| 4.10 | Nach dem Sync: Aufräumen verwaister Einträge (B-16a), Dubletten-Hinweis und „Zusammenführen“ (B-16c) | Konvergenz-Test mit Löschen und Offline-Anlage; Zusammenführen hängt alle Verweise um |

## Gate G3: Beta-Ende

- 4 Wochen ohne Datenverlust und ohne ungeklärte Sync-Fehler.
- Ein Bestand mit mehr als 500 Vögeln synchronisiert in beide Richtungen, auch
  nach Offline-Bearbeitung auf zwei Geräten. Danach sind die Daten gleich.
- Kauf, Kündigung, Downgrade, Wiederherstellen auf iOS und Android getestet.
- Supportaufkommen ist handhabbar.
- `prod` auf Supabase Pro umgestellt, tägliche Backups aktiv, eigener Export auf wöchentlich umgestellt (B-66).

## Phase 5: Web-App (≈ 15–20 PT) → Release R5

| Nr. | Arbeitspaket | Abnahme |
|---|---|---|
| 5.1 | Browser-Varianten der Plattform-Schnittstellen fertigstellen (Upload, Download, Export, Drucken) | alle Funktionen außer den bewusst ausgenommenen |
| 5.2 | Lokale Datenbank im Web (OPFS) mit Sync, Abmelden leert alles | funktioniert in Chrome, Safari, Firefox |
| 5.3 | Auth-Weiterleitungen, Paddle-Checkout über RevenueCat Web | Testkauf im Web gilt in der App |
| 5.4 | Web-Bedienung (B-45): breite Tabellen mit Sortieren und Filtern, Mehrfachauswahl, Tastenkürzel, PWA-Manifest | Lighthouse-Check, manueller Test |
| 5.5 | Deployment `app.<domain>` mit Vorschau-Umgebungen, Update-Banner, Absprache zwischen Tabs, „Lokale Daten zurücksetzen“, dauerhafter Speicher, Sicherheits-Header, Sentry mit Source Maps (Kapitel 10) | Playwright-Rauchtest grün. Zwei Tabs während eines Updates verhalten sich korrekt. |
| 5.6 | Webseite: Preisseite, FAQ, „Im Browser öffnen“, englische Version | online |

R5 ist der öffentliche Start: Sync + Abo + Web für alle.

## Phase 6: Ausbau (nach Bedarf)

- Push-Erinnerungen über FCM (`devices.push_token`, `push-dispatch`), eine pro
  Nutzer statt pro Gerät.
- Server-Backups mit Wiederherstellung eines Zeitpunkts aus der App.
- Zusammenführen lokaler Daten beim Verknüpfen eines zweiten Geräts, mit
  Dubletten-Bereinigung für Arten, Farben und Kontakte.
- Gemeinsame Bestände: Mitglieder und Rollen.
- Kontakt mit einem App-Konto verknüpfen.
- Webseite in allen 6 Sprachen.
- Ausbau für große Bildschirme (B-47): interaktiver Stammbaum, Zuchtplanung
  als Tafel, Dashboard, Druckvorlagen (Käfigkarten, Verkaufslisten),
  Vergleich mehrerer Vögel.

## Konto für alle (B-96 bis B-99)

1. Sync läuft immer, der Tarif begrenzt nur neue aktive Vögel. **Fertig.**
2. Anmeldung vor dem Start, Bestand wird automatisch verknüpft, Abmelden
   entfernt die Daten vom Gerät. **Fertig.**
3. Übergang für bestehende Nutzer, Test von v1.13.0 bis ins Konto. **Fertig.**
4. Webseite, Preise und FAQ in 6 Sprachen. **Fertig.**

## Releases

| Release | Inhalt | Für Nutzer sichtbar |
|---|---|---|
| R1 | Phase 1 | Tablet-Layout, Vogelpass, schnellere Listen |
| R2 | Phase 2 | Papierkorb |
| R3 | Phase 3 | Konto (optional), Übergabe per Link/QR, Webseite |
| R4 | Phase 4 Beta | Sync + Abo für Beta-Tester |
| R5 | Phase 4 + 5 | Sync + Abo + Web für alle |

## Gesamtaufwand

Ungefähr **120–180 PT** bis R5 (inklusive CI, Tests und Web-Betrieb), ohne Phase 6. Am unsichersten ist Phase 4, weil
der eigene Sync (B-15a) dort fertig gebaut wird.

## Risiken

| Risiko | Wahrscheinlichkeit | Gegenmaßnahme |
|---|---|---|
| Der eigene Sync hat Fehler, die Daten kosten | mittel, aber kritisch | Prototyp und Konvergenz-Test in Phase 0 (G1), Konvergenz-Test bei jedem PR und nachts, Backups vor riskanten Schritten, Beta; PowerSync als Reserve |
| Datenverlust beim Verknüpfen/Migrieren | niedrig, aber kritisch | automatische Backups, Migrationstests mit echten Daten, Beta |
| Web: Cross-Origin-Header kollidieren mit Login/Checkout | mittel | in Phase 0 testen, Weiterleitung statt Popup |
| Kosten wachsen schneller als Einnahmen | niedrig | Kontingente, Bild-Limits, Kostenmodell in Phase 0 |
| Ablehnung im App Store | mittel | Checkliste aus Kapitel 07, frühzeitig TestFlight-Review |
| DSGVO-Mängel | niedrig | EU-Regionen, Verträge, Rechtstext-Dienst, Datenexport/-löschung |
| Doppelte Stammdaten nach Übergaben | mittel | Zuordnung beim Import, Bereinigung in Phase 6 |
| Mehrfache Erinnerungen (pro Gerät) | hoch, harmlos | bis Phase 6 hingenommen |
| Ein Einzelentwickler als Engpass (Support, Betrieb) | hoch | Runbook, Alarme, FAQ, gute Fehlermeldungen in der App |
