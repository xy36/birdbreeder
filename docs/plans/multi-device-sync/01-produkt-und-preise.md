# 01 Produkt und Preise

## Stufen

| | Lokal | Gratis-Konto | Abo S | Abo M | Abo L |
|---|---|---|---|---|---|
| Konto nötig | nein | ja | ja | ja | ja |
| Alle Funktionen der App | ✓ | ✓ | ✓ | ✓ | ✓ |
| Vögel übergeben/empfangen (Link, QR) | nur per Datei | ✓ | ✓ | ✓ | ✓ |
| Sync über mehrere Geräte | – | bis 10 aktive Vögel | bis 50 | bis 200 | unbegrenzt |
| Web-App | – | ✓ (im Rahmen des Kontingents) | ✓ | ✓ | ✓ |
| Bilder pro Vogel im Sync | lokal unbegrenzt | 1 | 3 | 5 | 10 |
| Server-Backup | – | ✓ | ✓ | ✓ | ✓ |
| Push-Erinnerungen (Phase 6) | – | – | ✓ | ✓ | ✓ |
| Preis pro Monat | gratis | gratis | 2,99 € | 4,99 € | 8,99 € |
| Preis pro Jahr | gratis | gratis | 29,99 € | 49,99 € | 89,99 € |

Preise inklusive Mehrwertsteuer (B-09). Das Jahresabo kostet ungefähr zehn
Monatsbeiträge. Jede Stufe lässt sich einmal 14 Tage kostenlos testen (B-09a).

Rechnung pro Abo S im App Store: 2,99 € − 19 % MwSt. ≈ 2,51 € − 15 % Store-Anteil
≈ **2,14 €** netto. Die Kosten pro Nutzer (Speicher, Traffic) liegen selbst bei
einem L-Bestand mit 3 GB Bildern bei wenigen Cent; entscheidend sind die
Fixkosten (Kapitel 07). Die Store-Preise werden für andere Länder aus dem
Euro-Preis abgeleitet und gerundet.

## Regeln

- **Aktive Vögel (B-07):** Vögel des eigenen Bestands, die weder verstorben noch
  verkauft/abgegeben sind. Externe Ahnen zählen nicht.
  Verstorbene und abgegebene Vögel werden trotzdem synchronisiert, damit
  Ahnentafeln, Statistiken und Finanzen vollständig bleiben (B-09b).
- **Am Limit (B-96):** Der Sync läuft immer. Ist der Tarif voll, lassen sich
  nur keine neuen aktiven Vögel anlegen; alles Vorhandene bleibt bearbeitbar.
  Ein verkaufter oder verstorbener Vogel macht sofort Platz.
- **Bilder über dem Limit (B-23):** Werden nicht hochgeladen und bleiben lokal,
  gekennzeichnet mit „nur auf diesem Gerät“. Welche Bilder synchronisiert
  werden, bestimmt die Reihenfolge (`position`): die ersten N.
- **Kündigung (B-97):** Läuft bis zum Ende des bezahlten Zeitraums.
  - Danach gilt das Gratis-Konto mit seinem Limit für neue Vögel (B-96).
  - Der Server-Bestand bleibt ohne Frist erhalten (B-97).
- **Downgrade (z. B. M → S):** Wie „am Limit“. Bilder über dem neuen
  Limit bleiben auf dem Server, werden aber nicht mehr geändert. Neue Bilder
  über dem Limit werden nicht hochgeladen.

## Bezahlwege

| Plattform | Weg | Wer ist Verkäufer |
|---|---|---|
| iOS / iPadOS | In-App-Kauf (StoreKit) | Apple |
| Android | Google Play Billing | Google |
| Web | Paddle Checkout (B-51) | Paddle |

- RevenueCat führt alle drei zu **einer Berechtigung** pro Nutzer zusammen
  (`sync_s`, `sync_m`, `sync_l`) und meldet Änderungen per Webhook an Supabase.
- RevenueCat erkennt den Nutzer an der Supabase-User-ID (`appUserID`). Ein Kauf
  gilt deshalb auf allen Plattformen.
- In den Apps werden nur Käufe über die Stores angeboten. Ein im Web gekauftes
  Abo wird in der App anerkannt.
- Bei kleinen Entwicklern behalten die Stores in der Regel 15 % (Apple Small
  Business Program, Google ab dem ersten Dollar für Abos). Paddle nimmt etwa
  5 % + 0,50 $. Beides vor dem Start prüfen.

## Paywall und Kommunikation

- Die Paywall erscheint nur an sinnvollen Stellen: Sync einschalten, Web öffnen,
  Limit erreicht, im Konto-Bereich. Nie während der normalen lokalen Arbeit.
- Sie zeigt die Stufen mit dem aktuellen Stand („Du hast 37 aktive Vögel“),
  Preis, Laufzeit, Kündigungshinweis und Links zu AGB und Datenschutz (Pflicht
  im App Store), dazu „Käufe wiederherstellen“.
- Die Webseite hat eine Preisseite mit denselben Angaben.
