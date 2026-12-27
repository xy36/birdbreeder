# 10 Web-Betrieb und Auslieferung

Ergänzt [06 Web](06-web.md) um den laufenden Betrieb: Umgebungen, Releases,
Updates, Fehlerfälle und Sicherheit.

## Voraussetzungen im Projekt

- **Web-Plattform anlegen:** Es gibt noch keinen `web/`-Ordner. Er wird mit
  `flutter create --platforms web .` erzeugt, dann kommen Manifest, Icons und
  Titel dazu.
- **Schriften lokal (B-81):** `google_fonts` lädt Inter, Fraunces und Noto
  Symbols heute zur Laufzeit von Google-Servern (`lib/theme.dart`). Im Web
  überträgt das die IP-Adresse an Google, was in Deutschland abmahnfähig ist.
  - Die Schriften kommen als Assets in die App.
  - `GoogleFonts.config.allowRuntimeFetching = false` wird gesetzt.
  - Gilt auch für die mobilen Apps, das vereinfacht die Datenschutzerklärung.
- **CanvasKit/Skwasm selbst hosten:** Flutter Web lädt seine Render-Engine
  standardmäßig von einem Google-CDN. Wir bauen ohne CDN
  (`--no-web-resources-cdn`), damit alles von `app.<domain>` kommt.

## Umgebungen

| Umgebung | Adresse | Backend | Auslöser |
|---|---|---|---|
| Vorschau | `<branch>.birdbreeder-app.pages.dev` | Supabase `dev` | jeder PR (nur eigene Branches) |
| dev | `dev.app.<domain>` (oder `.pages.dev`) | Supabase `dev` | Merge auf `main` |
| prod | `app.<domain>` | Supabase `prod` | Release-Tag |

- Vorschau: Der Job *Preview links* schreibt die Adressen von Web-App und
  Webseite als Kommentar in den PR und aktualisiert ihn bei jedem Push.
- Die Supabase-URL und der anon key kommen per `--dart-define` beim Build
  hinein, nicht als Datei.
- Erlaubte Auth-Weiterleitungen in Supabase `dev`: `https://*.pages.dev/**`
  und `dev.app.<domain>`. In `prod` nur `app.<domain>`.
- Die Webseite (`<domain>`) hat dieselbe Aufteilung: Vorschau, dev, prod.

## Releases (B-73)

- **Ein Release-Tag** (von Release Please) löst aus:
  - `deploy.yml`: Server-Migrationen und Funktionen nach `prod`, danach die
    Web-App nach `app.<domain>`.
  - Codemagic: iOS- und Android-Builds mit derselben Versionsnummer.
- **Reihenfolge ist wichtig:** Zuerst der Server (immer abwärtskompatibel, siehe
  Kapitel 04), dann Web, dann (nach Store-Prüfung) die Apps.
- **Nur-Web-Hotfix:** Ein Patch-Tag mit Änderungen, die nur das Web betreffen,
  ist erlaubt. Codemagic baut dann keine neue Store-Version.
- Die Webseite wird unabhängig ausgeliefert. Inhaltsänderungen brauchen kein
  App-Release.
- **Stand (Paket 3.11):** Umgesetzt als `deploy-server.yml` (Server nach
  `dev` bei jedem Merge mit Änderungen unter `supabase/`, nach `prod` aus
  `release.yml`) und dem Job „Deploy web (prod)“ in `release.yml`. Ein
  Release, den Release Please mit `GITHUB_TOKEN` anlegt, startet keine
  weiteren Workflows. Deshalb hängt die `prod`-Auslieferung direkt an
  `release.yml` statt an einem Tag-Trigger. Codemagic reagiert über seinen
  eigenen Webhook auf den Tag. Nicht konfigurierte Ziele werden mit Hinweis
  übersprungen; Einrichtung siehe `supabase/README.md`.

## Updates im Browser (B-82)

- `index.html` und `flutter_bootstrap.js` werden ohne Cache ausgeliefert
  (`Cache-Control: no-cache`). Alle anderen Dateien haben einen Hash im Namen
  und werden ein Jahr gecacht.
- Die App fragt beim Start und dann alle 30 Minuten `version.json` ab (erzeugt
  Flutter beim Build).
  - **Neue Version vorhanden:** Banner „Neue Version verfügbar – neu laden“. Neu
    geladen wird, wenn der Nutzer klickt oder beim nächsten Öffnen.
  - **Version unter `app_config.min_version.web`:** Neu laden ist Pflicht. Ein
    Dialog ohne Schließen-Knopf lädt nach dem Abschluss ausstehender
    Sync-Uploads neu.
- **Stand (Paket 5.5, Teil):** Banner „Eine neue Version ist verfügbar“ mit
  „Neu laden“ umgesetzt (`WebUpdateCubit`, auch im Onboarding). Die App
  vergleicht `version.json` beim Start, alle 30 Minuten und bei Rückkehr in
  den Tab. `_headers` liefert `index.html`, `flutter_bootstrap.js` und
  `version.json` ohne Cache aus und erlaubt in der CSP Verbindungen zu
  `*.supabase.co`, sonst hätte der Browser jeden Server-Aufruf blockiert.
  Unter der Mindestversion zeigt ein Banner ohne Schließen-Knopf „Neu laden“;
  noch nicht hochgeladene Änderungen bleiben im Browser und folgen danach.
- **Kein Flutter-Service-Worker für Offline-Caching.** Das App-Gerüst kommt
  über den HTTP-Cache, die Daten liegen in OPFS. Ob die PWA ohne Service Worker
  installierbar ist bzw. welcher minimale Worker dafür nötig ist, klärt der
  Prototyp.

## Mehrere Tabs (B-83)

- Mehrere offene Tabs teilen sich dieselbe lokale Datenbank. Drift-Web
  koordiniert das über einen gemeinsamen Worker. Das wird in
  Phase 0 mitgeprüft (K4).
- **Problem:** Nach einem Update läuft in einem alten Tab noch die alte Version,
  während der neue Tab das lokale Schema migriert.
- **Lösung:** Tabs sprechen sich über `BroadcastChannel` ab. Startet eine neuere
  Version, fordert sie alte Tabs auf, sich neu zu laden. Alte Tabs schreiben bis
  dahin nichts mehr. Ist ein alter Tab mit einem neueren Schema konfrontiert,
  lädt er neu, statt die Datenbank zu öffnen.
- **Stand:** Es läuft immer nur ein Tab (Web Lock), alle anderen sind pausiert.
  Damit greift nie eine alte Version auf eine umgestellte Datenbank zu. Der
  Browsertest `tool/web_smoke` prüft das auch während eines Updates.

## Speicher im Browser

- Beim ersten Login fragt die App dauerhaften Speicher an
  (`navigator.storage.persist()`). Das verhindert, dass der Browser die Daten
  bei Platzmangel löscht.
- Löscht der Browser trotzdem, ist das unkritisch: Die Web-App ist nur ein Cache
  (B-42). Beim nächsten Start lädt sie den Bestand neu vom Server.
- **„Lokale Daten zurücksetzen“** in den Einstellungen löscht OPFS und den
  Bild-Cache und synchronisiert neu. Das ist der Universal-Ausweg bei Problemen.
  Ausstehende Uploads werden vorher hochgeladen oder als Export gesichert.
- Bilder: Vorschaubilder werden in OPFS gecacht, Originale nur bei Bedarf und
  mit einer Größenbegrenzung (z. B. 200 MB, die ältesten fliegen raus).

## Rückfall (Rollback, B-84)

- **Web-App:** Cloudflare Pages hält alle Deployments vor, ein Klick stellt das
  vorige wieder her.
- **Lokale Schema-Migration:** Hat die neue Version das lokale Schema im Browser
  migriert, kann die alte Version die Datenbank nicht mehr öffnen. Sie erkennt
  das und setzt die lokalen Daten zurück (Neu-Sync). Das ist zulässig, weil das
  Web nur ein Cache ist und ausstehende Uploads vorher übertragen werden.
- **Server:** Migrationen sind abwärtskompatibel, also nur Spalten hinzufügen.
  Ein Rückfall der App braucht deshalb keinen Rückfall des Servers. Fehlerhafte
  Migrationen werden mit einer neuen Migration korrigiert, nicht zurückgedreht.

## Sicherheit (B-85)

Header für `app.<domain>` (in `_headers` bei Cloudflare Pages):

| Header | Wert (Richtung) |
|---|---|
| `Strict-Transport-Security` | `max-age=31536000; includeSubDomains` |
| `Content-Security-Policy` | `default-src 'self'`. Skripte: `'self' 'wasm-unsafe-eval'`. `connect-src`: Supabase-Projekt, RevenueCat, Sentry. Kein `frame-src`, der Checkout läuft auf einer eigenen Seite (B-105). Keine fremden Schrift- oder Skriptquellen (B-81). |
| `X-Content-Type-Options` | `nosniff` |
| `Referrer-Policy` | `strict-origin-when-cross-origin` |
| `Permissions-Policy` | Kamera nur für eigene Herkunft, Rest aus |
| `Cross-Origin-Opener-Policy` / `-Embedder-Policy` | `same-origin` / `require-corp`; Login und Checkout per Weiterleitung vertragen sich damit (K4, B-105) |

- Die Sitzung liegt im `localStorage` (Standard bei `supabase_flutter` im Web).
  Deshalb ist die strenge CSP wichtig, sie ist der Schutz gegen eingeschleuste
  Skripte.
- **Kein Cookie-Banner nötig:** Es werden nur technisch notwendige Daten
  gespeichert (Sitzung, Einstellungen, lokale Datenbank), kein Tracking (B-56).
  Paddle setzt eigene Cookies erst im Checkout. Das gehört in die
  Datenschutzerklärung.

## Überwachung und Fehler

- **Sentry für Web:** Build mit `--source-maps`. Die Source Maps werden im
  `deploy.yml` zu Sentry hochgeladen und **nicht** öffentlich ausgeliefert.
  Release-Name = App-Version.
- **Uptime-Check:** `<domain>`, `app.<domain>`, `<domain>/t/test` (Testcode,
  der eine feste Vorschau liefert) und eine Health-RPC der Datenbank.
- **Fehlerseiten:**
  - Browser zu alt: Hinweis mit unterstützten Browsern.
  - Kein WebAssembly/OPFS: Hinweis.
  - Server nicht erreichbar: Die App bleibt lesbar mit dem lokalen Stand,
    Banner „offline“.

## DNS und Domain (B-80)

Die Domain ist bei **checkdomain** registriert und bleibt dort. Die DNS zieht zu
**Cloudflare** (Free-Plan). Weil die Domain heute ungenutzt ist, gibt es keine
Einträge, die übernommen werden müssen.

1. Bei Cloudflare die Domain hinzufügen (Free-Plan). Cloudflare nennt zwei
   Nameserver.
2. Bei checkdomain im Kundenbereich unter der Domain „Externe Nameserver“
   eintragen. Falls DNSSEC aktiv ist, vorher dort abschalten.
3. Warten, bis Cloudflare die Domain als aktiv meldet (meist wenige Stunden,
   höchstens 48).
4. Bei Cloudflare DNSSEC einschalten und den DS-Eintrag bei checkdomain
   hinterlegen.
5. Einträge anlegen: `<domain>` und `www` → Cloudflare Pages (Webseite),
   `app` → Cloudflare Pages (Web-App), Mail-Einträge (unten).

Ergebnis: Webseite auf `<domain>` (mit `www` als Weiterleitung), Web-App auf
`app.<domain>`, alles an einem Ort.

Zusätzlich nötig:

- DNS-Einträge für den Mailversand (SPF, DKIM, DMARC) für `noreply@<domain>`.
- Der Supabase-Auth-Absender wird verifiziert.
