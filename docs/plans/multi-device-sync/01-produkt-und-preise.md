# 01 Produkt und Preise

## Stufen

| | Lokal | Gratis-Konto | Abo S | Abo M | Abo L |
|---|---|---|---|---|---|
| Konto nötig | nein | ja | ja | ja | ja |
| Alle Funktionen der App | ✓ | ✓ | ✓ | ✓ | ✓ |
| Vögel übergeben/empfangen (Link, QR) | nur per Datei | ✓ | ✓ | ✓ | ✓ |
| Sync über mehrere Geräte | – | bis 10 aktive Vögel | bis 50 | bis 200 | unbegrenzt |
| Web-App | – | ✓ (im Rahmen des Kontingents) | ✓ | ✓ | ✓ |
| Bilder pro Vogel im Sync | lokal unbegrenzt | 1 | 1 | 5 | 10 |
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
- **Über dem Limit (B-06, B-08):**
  - Gratis-Konto mit mehr als 10 aktiven Vögeln: Der Sync startet gar nicht
    erst. Die App zeigt einen Hinweis auf das Abo.
  - Abo, Limit überschritten: Zuerst ein Hinweis. 14 Tage lang synchronisiert
    die App weiter (Kulanz), danach pausiert der Sync. Lokal geht alles weiter.
    Sobald man wieder unter dem Limit liegt oder upgradet, läuft der Sync sofort
    weiter.
- **Bilder über dem Limit (B-23):** Werden nicht hochgeladen und bleiben lokal,
  gekennzeichnet mit „nur auf diesem Gerät“. Welche Bilder synchronisiert
  werden, bestimmt die Reihenfolge (`position`): die ersten N.
- **Kündigung (B-05):** Läuft bis zum Ende des bezahlten Zeitraums.
  - Danach gilt das Gratis-Konto. Liegt der Bestand über 10 aktiven Vögeln,
    pausiert der Sync.
  - Der Server-Bestand bleibt 12 Monate erhalten. Erinnerungsmails gehen 30 und
    7 Tage vor dem Löschen raus.
  - Lokale Daten bleiben auf jedem Gerät.
  - Im Web ist ein pausierter Bestand nur lesbar, weil es dort keine lokale
    Nutzung gibt.
- **Downgrade (z. B. M → S):** Wie „über dem Limit“. Bilder über dem neuen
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
