# 06 Web

Der Webauftritt besteht aus zwei Teilen (B-41):

| Adresse | Was | Technik |
|---|---|---|
| `<domain>` | Webseite: Start, Funktionen, Preise, FAQ, Impressum, Datenschutz, AGB, Kontakt, Übergabe-Vorschau `/t/<code>`, Store-Links | Astro (statisch) + eine serverseitige Funktion für `/t/<code>`, gehostet auf Cloudflare Pages (B-43) |
| `app.<domain>` | Flutter-Web-App, nur mit Konto (B-42) | Flutter Web, gehostet auf Cloudflare Pages |

## Webseite `<domain>`

### Seiten

- **Start:** Was die App kann, Screenshots, Store-Badges, „Im Browser öffnen“.
- **Funktionen:** Bestand, Zucht, Genetik, Finanzen, Export, Übergabe.
- **Preise:** dieselben Stufen wie in der App (Kapitel 01). Kauf im Web über
  Paddle, nach Anmeldung in der Web-App.
- **FAQ und Hilfe:** Sync, Konto löschen, Datenexport, Übergaben.
- **Rechtliches:** Impressum, Datenschutzerklärung (App + Web), AGB,
  Widerrufshinweise.
- **Sprachen:** alle 6 Sprachen der App. Deutsch liegt unter `/`, die anderen
  unter `/<code>/` mit eigenem Pfad je Seite (`src/lib/i18n.ts`). Stand
  19.12.2026 (#135): Start, Preise und FAQ in allen 6 Sprachen, Sprachwahl in
  der Kopfzeile, `hreflang` für alle Sprachen. Impressum und Datenschutz
  bleiben deutsch.
- Stand 18.12.2026 (Paket 5.6): Start, Preise (`/preise/`, `/en/pricing/`)
  und FAQ (`/faq/`, `/en/faq/`) auf Deutsch und Englisch, Kopfzeile mit
  „Im Browser öffnen“ (sobald `WEB_APP_URL` gesetzt ist) und Sprachwechsel
  auf dieselbe Seite. Ein Test vergleicht die Grenzen der Preisseite mit
  `plan_limits` in den Migrationen. Funktionen-Seite, Screenshots und AGB
  folgen mit den Store-Versionen.

### Übergabe-Vorschau `/t/<code>`

1. Eine Cloudflare-Pages-Funktion ruft die Edge Function `transfer-public` auf und rendert die
   Seite **auf dem Server**, mit Open-Graph-Tags (Titel, Vorschaubild). Dadurch
   zeigen WhatsApp, Mail und Co. eine Link-Vorschau.
2. Inhalt: Vogel (Art, Farbe, Geschlecht, Ringnummer), Vorschaubild, Anzahl der
   Ahnen, Verkäufername (falls angegeben), Ablaufdatum.
3. Aktionen:
   - **In der App öffnen:** Universal Link. Ist die App installiert, öffnet sie
     sich direkt, und die Seite erscheint gar nicht erst.
   - **Im Browser annehmen:** `app.<domain>/transfer/<code>`, mit Anmeldung oder
     Gratis-Konto. Die Web-App importiert in ihre lokale Datenbank, und der
     Sync lädt die Daten hoch (B-39a).
   - **Als Datei herunterladen:** `transfer-public` (`action=download`) liefert die
     `.bbpass.zip`, mit kurzer Anleitung zum Import in der App.
   - **App installieren:** Store-Badges.
4. Abgelaufene/widerrufene Codes bekommen eine freundliche Fehlerseite.

Stand 14.12.2026 (Paket 3.6): umgesetzt in `website/`. Die Seite läuft als
Cloudflare-Pages-Funktion neben der statischen Astro-Seite (kein SSR-Adapter
nötig). Abweichungen vom Entwurf oben:

- Das Vorschaubild hat eine feste Adresse `/t/<code>/preview.jpg`; die
  Funktion holt bei jedem Abruf einen frischen signierten Link. Messenger laden
  das Bild oft später, als ein signierter Link gültig ist.
- „Als Datei herunterladen“ ist ein Formular (`POST /t/<code>/download`). Ein
  normaler Link würde von Link-Vorschauen und Crawlern abgerufen und den Code
  verbrauchen.
- „In der App öffnen“ nutzt das App-Schema `birdbreeder://t/<code>`. Ein Tipp
  auf einen Link derselben Seite öffnet unter iOS keine App; der Universal
  Link wirkt beim Tipp auf den geteilten Link in WhatsApp und Co., bevor die
  Seite erscheint. Schema und Universal Links registriert die App mit 3.7.
- Die Funktion gibt die Adresse des Besuchers an `transfer-public` weiter,
  damit das Rate-Limit pro Besucher zählt und nicht für alle gemeinsam.
- Rechtliches: Datenschutz als Entwurf, Impressum aus Build-Variablen. Ein
  Produktions-Build bricht ohne Impressumsangaben ab.

### Deep-Link-Dateien

- `/.well-known/apple-app-site-association`: Pfade `/t/*`, `/auth/*`.
- `/.well-known/assetlinks.json`: Android App Links für dieselben Pfade.
- Beide werden mit dem richtigen Content-Type und ohne Weiterleitung
  ausgeliefert.

Stand 14.12.2026 (Paket 3.7): Die App öffnet „Übergabe annehmen“ mit
ausgefülltem Code für `birdbreeder://t/<code>` und, als verifizierter Link,
für `https://<domain>/t/<code>`. Angenommen wird erst nach Bestätigung, weil
dabei auf Wunsch Name und Züchternummer an den Verkäufer gehen (B-38c). In der
Web-App führt `app.<domain>/transfer/<code>` auf dieselbe Seite. Der QR-Code
lässt sich in der App scannen; fremde QR-Codes und Links anderer Hosts werden
abgelehnt.

Damit die Links in den Store-Builds wirken, braucht der Build:

- `--dart-define=BIRDBREEDER_WEB_URL=https://<domain>`: die App erkennt
  Links dieser Seite und teilt sie statt nur des Codes.
- Umgebungsvariable `BIRDBREEDER_WEB_HOST=<domain>` (Android): Host im
  verifizierten App-Link. Ohne sie zeigt der Filter auf einen reservierten
  Namen, der nie aufgelöst wird.
- iOS: Capability „Associated Domains“ für die App-ID im Apple-Developer-Konto
  und den Eintrag `applinks:<domain>` in `Runner.entitlements`. Noch nicht im
  Repository, weil ein Eintrag ohne passendes Provisioning-Profil den
  Codemagic-Build bricht. Bis dahin öffnet unter iOS nur das App-Schema die
  App; der Link auf die Webseite öffnet die Übergabe-Seite im Browser.

## Web-App `app.<domain>`

### Funktionsumfang (B-46)

Wie die mobile App, mit diesen Ausnahmen:

| Funktion | Web |
|---|---|
| Lokale Nutzung ohne Konto | nein: Einstieg ist die Anmeldung |
| iCloud-/SAF-Backups | ausgeblendet. Stattdessen Server-Backup und Datenexport als Download |
| Lokale Benachrichtigungen | nein. Erinnerungen werden in der App angezeigt, Push ab Phase 6 |
| Kamera | Bild-Upload über die Dateiauswahl des Browsers (auf Smartphones mit Kamera-Option) |
| QR scannen | nein, Link-Eingabe genügt |
| Export CSV/PDF, Drucken | ja, als Download bzw. Druckdialog des Browsers |
| Kaufen | Paddle-Checkout über RevenueCat Web |
| Pausierter Bestand | nur lesbar, mit Hinweis |

### Layout und Bedienung (B-45)

| | Smartphone | Tablet | Web |
|---|---|---|---|
| Navigation | unten | seitlich | seitlich |
| Listen | eine Spalte | Liste links, Details rechts | wie Tablet, dazu breite Tabellen |
| Bedienung | Touch, schnelle Einträge | Touch | Maus und Tastatur: Sortieren, Filtern, Tastenkürzel, Mehrfachauswahl |
| Dateien | Dateisystem, Teilen-Menü | wie Smartphone | Download und Datei-Auswahl des Browsers |

### Ausbau für große Bildschirme (B-47, Phase 6)

Nach dem Start kommen Funktionen dazu, die vom Platz profitieren. Sie laufen in
Web und Tablet; auf dem Smartphone nur, wo es sinnvoll ist.

- **Interaktiver Stammbaum** über mehrere Generationen, frei zoom- und
  scrollbar, mit Sprung zum Vogel. Baut auf der Ahnentafel auf, die es heute als
  PDF gibt.
- **Zuchtplanung als Tafel:** Hähne und Hennen per Drag and Drop zu Paaren
  zusammenstellen, Inzucht-Koeffizient sofort sichtbar (vorhandene
  Berechnung), Paare danach mit einem Klick anlegen.
- **Dashboard:** Bruterfolg, Schlupf- und Aufzuchtquoten, Bestandsentwicklung
  und Finanzen über die Jahre. Erweitert die vorhandene Brut-Statistik.
- **Druckvorlagen:** Käfigkarten, Verkaufslisten, Bestandslisten, zusätzlich zu
  den vorhandenen Vogel-Dokumenten.
- **Vergleich:** mehrere Vögel nebeneinander (Abstammung, Farbe, Brutleistung,
  Gesundheit).

### Technik

- **Flutter Web**, möglichst mit dem WebAssembly-Build (`flutter build web
  --wasm`) und automatischem Rückfall auf den JavaScript-Build.
- **Lokale Datenbank:** SQLite als WebAssembly mit OPFS-Speicher (Drift-Web). Die Datenbank ist nur ein Cache des Server-Bestands.
- **Cross-Origin-Header:** Die schnellste OPFS-Variante braucht
  `Cross-Origin-Opener-Policy`/`-Embedder-Policy`. Befund aus Paket 0.4
  (Versuch in Chromium, 23.12.2026):

  | Weg | Ergebnis |
  |---|---|
  | Login per Weiterleitung | geht; Datenbank und `localStorage` bleiben erhalten |
  | Login per Popup | geht nicht, die Verbindung zum Popup ist gekappt |
  | Checkout eingebettet (iframe) | geht nicht, der Browser blockiert ihn |
  | Checkout auf einer Seite ohne diese Header | geht |

  Deshalb Login und Checkout per Weiterleitung (B-105).
- **URLs:** auto_route mit Pfad-URLs (ohne `#`), damit Links wie
  `/transfer/<code>` und `/birds/<id>` funktionieren. Cloudflare leitet
  unbekannte Pfade auf `index.html` um.
- **Abmelden** löscht die lokale Datenbank und den Bild-Cache im Browser
  (B-18).
- **Installierbar als PWA:** Manifest, Icons, Service Worker cacht nur das
  App-Gerüst, die Daten liegen in OPFS. Umgesetzt als eigenes `web/sw.js`
  (Flutters eigener Worker ist veraltet und meldet sich nur noch ab): Netz
  zuerst, Kopie nur ohne Netz, `version.json` nie aus der Kopie. So kommt
  eine neue Auslieferung wie bisher sofort an, und offline startet die
  zuletzt geladene Version.
- **Layout:** baut auf dem Tablet-Layout auf (Master-Detail). Ab 1200 px
  dreispaltig (Navigation, Liste, Detail). Tastaturkürzel für Suche und Neu.
- **Unterstützte Browser:** die jeweils letzten 2 Versionen von Chrome, Edge,
  Safari und Firefox. Ältere bekommen einen Hinweis.

### Auslieferung

Details zu Umgebungen, Updates, Rollback und Sicherheit stehen in
[10 Web-Betrieb](10-web-betrieb.md).


- Ein GitHub-Actions-Workflow baut die Web-App (`flutter build web --wasm
  --release`) und deployt nach Cloudflare Pages:
  - Pull Request: Vorschau-Deployment.
  - `main`: `dev`-Umgebung.
  - Release-Tag: `app.<domain>`.
- Die Webseite hat ihren eigenen Workflow (`website/`, Astro) mit demselben
  Schema.
- Cache: `index.html` ohne Cache, Assets mit Hash im Namen lange cachen. Nach
  einem Deployment zeigt die App „Neue Version verfügbar, neu laden“.

## Repository-Struktur

```
website/            Astro-Projekt für <domain>
  src/pages/        Seiten inkl. t/[code].astro (serverseitig)
  public/.well-known/
web/                vorhandenes Flutter-Web-Verzeichnis (Manifest, Icons, Header)
```
