# 09 Tests und Qualität

## Ist-Stand (12.12.2026)

- 41 Testdateien unter `test/` (Backup, Export, Migrationen, i18n, Shared …),
  dazu `bloc_test`. Keine Mock-Bibliothek, keine Integrationstests, keine
  UI-Tests auf Geräten.
- **Kein CI für Tests.** Unter `.github/workflows/` liegt nur `release.yml`
  (Release Please). Die Store-Builds macht Codemagic.
- Analyse mit `very_good_analysis`.

## Grundsätze

1. **Am meisten testen, wo Datenverlust droht:** Migrationen, Sync,
   Übergabe-Import, Zugriffsregeln, Kontingent.
2. **Echte statt nachgebauter Abhängigkeiten, wo es billig ist:** In-Memory-Drift
   (`NativeDatabase.memory()`) statt Mocks für Repositories, eine lokale
   Supabase-Instanz (Docker) statt gemockter Server-Antworten.
3. **Jeder Pull Request muss grün sein**, bevor er gemergt wird (Branch-Schutz
   auf `main`).
4. **Was sich schlecht automatisieren lässt** (Store-Käufe, native Logins,
   Geräte-Eigenheiten), steht auf einer kurzen manuellen Checkliste vor jedem
   Release (B-70).

## Testebenen

| Ebene | Werkzeug | Was | Läuft |
|---|---|---|---|
| Statische Analyse | `flutter analyze`, `dart format --set-exit-if-changed` | ganzer Dart-Code | jeder PR |
| Unit | `flutter test` | Repositories mit In-Memory-Drift, Vogelpass bauen/lesen/importieren, Ahnen-Abgleich, Kontingent-Berechnung, Zustandsautomat des Syncs, Typ-Zuordnung (Sekunden/Millisekunden, Bool), Mapper | jeder PR |
| Cubit | `bloc_test` | `PlanCubit`, `SyncStatusCubit`, Konto- und Übergabe-Cubits | jeder PR |
| Widget | `flutter test` | Paywall, Sync-Karte, Import-Vorschau, Übergabe-Optionen, Banner für Limit/Pause, Tablet-Layout (verschiedene Breiten) | jeder PR |
| Migration | Drift-Migrationstests (`test/migrations`) | jede Schema-Version → neueste, plus ein anonymisiertes echtes Backup | jeder PR |
| i18n | `test/i18n/locales_test.dart` | alle neuen Schlüssel in 6 Sprachen, Plurale | jeder PR |
| Datenbank | pgTAP (`supabase/tests`) | RLS mit zwei Testnutzern (fremder Bestand unsichtbar und unveränderbar), Trigger (Zeitstempel, Kontingent, Bild-Limit), RPC (`create/accept/revoke_transfer`, `link_workspace`), Zeitplan-Logik mit verschobener Zeit | jeder PR |
| Edge Functions | `deno test` gegen die lokale Supabase-Instanz | `transfer-public` (Vorschau, Download, Rate-Limit, abgelaufen), `revenuecat-webhook` (Signatur, doppelte Events, Planwechsel), `account-delete` (alles weg), `send-mail` (Vorlage, Sprache) | jeder PR |
| Schema-Vergleich | `tool/schema_check` | Drift ↔ Postgres (B-60) | jeder PR |
| Integration App ↔ Server | `dart test` (ohne UI) gegen die lokale Supabase-Instanz | Registrieren/Anmelden, Bestand verknüpfen, Übergabe von Konto A an Konto B (mit und ohne Sync), Kontingent-Überschreitung, Konto löschen | jeder PR |
| Sync-Konvergenz | eigener Testtreiber (B-75) | siehe unten | jeder PR (kurz), nachts (lang) |
| Web-Rauchtest | Playwright in Chromium, Firefox und WebKit (Safari), `tool/web_smoke`, Build ohne Server mit den echten Sicherheits-Headern | Start, Profil anlegen, Daten nach Neuladen und bei abgeschaltetem Server noch da, nur ein aktiver Tab, keine Fehler oder CSP-Verstöße | jeder PR |
| Web-Rauchtest mit Konto | Playwright in Chromium gegen die lokale Supabase in CI | Registrieren, Profil anlegen, Daten auf dem zweiten Gerät, Abmelden entfernt die Daten vom Gerät | jeder PR |
| Manuell | Release-Checkliste (B-70) | siehe unten | vor jedem Release |
| Beta | TestFlight / Play Testing | echte Bestände (G3) | Phase 4 |

### Sync-Konvergenz-Test (B-75)

Sync-Fehler zeigen sich selten in einzelnen Beispielen, sondern in
Kombinationen. Deshalb gibt es einen Test, der mehrere Geräte simuliert:

1. Zwei bis drei simulierte Geräte, jedes mit eigener In-Memory-Datenbank und
   dem echten Sync-Modul, gegen die lokale Supabase-Instanz.
2. Zufällige Abfolgen (mit festem Seed, damit reproduzierbar): anlegen, ändern,
   löschen, offline gehen, online gehen, gleichzeitig dasselbe Feld bzw.
   verschiedene Felder ändern, Bilder hinzufügen.
3. Am Ende alle online, Sync abwarten. Prüfen:
   - Alle Geräte und der Server haben denselben Stand.
   - Regeln eingehalten: pro Feld gewinnt die letzte Änderung (B-16), Löschen
     gewinnt gegen Bearbeiten.
   - Nichts doppelt, nichts verloren, keine verwaisten Bilder.
4. Im PR laufen 50 kurze Abfolgen, nachts 5.000 lange. Ein Fehlschlag gibt den
   Seed aus, damit sich der Fall exakt wiederholen lässt.

Derselbe Test ist in Phase 0 das wichtigste Kriterium für G1 (K1).

**Umsetzung (Paket 0.3):** `test/services/sync/convergence.dart` treibt drei
Geräte. Neben Anlegen, Ändern, Papierkorb und Wiederherstellen, Bildern und
Offline-Phasen springen die Uhren (Versatz ±3 s, gelegentlich 2 s zurück), und
Senden und Holen laufen auch einzeln. Geprüft wird zusätzlich während des
Laufs: Ein Gerät, das die neueste Änderung eines Feldes geschrieben hat, zeigt
sie auch nach jedem Holen weiter.

| Lauf | Wo | Umfang |
|---|---|---|
| `convergence_test.dart` | jeder Testlauf, gegen den Server im Speicher | 50 × 40 Schritte |
| `convergence_supabase_test.dart` | CI-Job „Supabase database“ | 50 × 40 Schritte |
| Workflow „Nightly sync convergence“ | nachts, gegen die lokale Supabase | 5.000 × 200 Schritte |

Einen Fehlschlag wiederholt `CONVERGENCE_SEED=<seed>`; `CONVERGENCE_RUNS` und
`CONVERGENCE_STEPS` ändern den Umfang.

## Testdaten

- `supabase/seed.sql`: zwei Testnutzer mit je einem Bestand, Pläne `free` und
  `sync_m`.
- Für die App gibt es Demodaten (`lib/features/account/demo/demo_data.dart`).
  Für große Bestände gibt es `LargeFlock` (`test/fixtures/large_flock.dart`):
  reproduzierbar über einen Startwert, standardmäßig 500 Vögel über mehrere
  Generationen und 1.000 kleine Platzhalter-Bilder. `TestRepositories`
  (`test/fixtures/test_repositories.dart`) schreibt ihn über die echten
  Repositories in eine Datenbank.
- Echte Backups werden mit `dart run tool/anonymize_backup.dart IN OUT`
  anonymisiert, bevor sie als Migrations-Fixture eingecheckt werden. Namen,
  Kontaktdaten, Ringnummern, Notizen und Fotos werden ersetzt; IDs, Verweise,
  Daten und Zahlen bleiben. Das Werkzeug kommt mit allen Schema-Versionen ab 1
  zurecht.
- Backups früherer Versionen (Paket 1.11): `test/fixtures/backups/` enthält
  je ein Backup aus v1.13 (Format 2, Schema 5) und v1.18 (Format 2, Schema 8),
  geschrieben vom Original-Code der jeweiligen Version mit ausgedachten Daten.
  `test/backup/legacy_backups_test.dart` stellt sie wieder her und prüft, dass
  jeder Datensatz ankommt. Wie sie entstehen, steht in
  `tool/legacy_backups/README.md`. Ein echtes, anonymisiertes Nutzer-Backup
  kommt dazu, sobald eines vorliegt.

## Abdeckung

Kein starres Gesamtziel. Für die kritischen Bereiche gilt mindestens 80 %
Zeilenabdeckung, ausgewiesen in CI: `lib/services/sync/`,
`lib/services/transfer/`, `lib/services/entitlements/`,
`lib/shared/repositories/` und die Migrationen. Jede RLS-Regel und jede
RPC-Funktion hat mindestens einen Positiv- und einen Negativtest.

## CI (GitHub Actions, B-72)

| Workflow | Auslöser | Schritte |
|---|---|---|
| `ci.yml` | jeder PR, Push auf `main` | Analyse, Format, Unit/Cubit/Widget, Migrationen, i18n |
| `server.yml` | PR mit Änderungen unter `supabase/`, `lib/services/` | `supabase start`, Migrationen, `db lint`, pgTAP, `deno test`, Schema-Vergleich, Integration App ↔ Server, kurzer Sync-Konvergenz-Test |
| `web.yml` | PR mit Änderungen an App/Web | `flutter build web --wasm`, Vorschau-Deployment auf Cloudflare Pages, Playwright-Rauchtest |
| `nightly.yml` | nachts | langer Sync-Konvergenz-Test, Abhängigkeits-Check |
| `deploy.yml` | Merge auf `main` / Release-Tag | Server und Web nach `dev` bzw. `prod` (Kapitel 10) |
| `release.yml` | bleibt | Release Please |

- **Kosten:** Das Repository ist öffentlich (B-71). Standard-Runner sind damit
  kostenlos.
- **Secrets:** PRs aus Forks haben keinen Zugriff auf Secrets. Die
  Server-Integrationstests brauchen keine, weil sie gegen die lokale Instanz
  laufen. Vorschau-Deployments gibt es nur für Branches im eigenen Repository.
- **Mobile Builds:** bleiben in Codemagic (B-72), ausgelöst durch den
  Release-Tag. Sie bekommen Flavors (`development`/`production`) mit
  Supabase-URL, anon key und RevenueCat-Schlüssel als Codemagic-Umgebungsvariablen.
  Codemagic führt selbst nur einen schnellen `flutter test` aus. Die
  vollständige Prüfung hat GitHub schon gemacht.

## Release-Checkliste (manuell, ca. 30 Min., B-70)

Auf iPhone, Android-Telefon und iPad mit dem Release-Kandidaten
(TestFlight/Play internal):

- [ ] Update einer bestehenden lokalen Installation: Daten vollständig, Migration ohne Fehler
- [ ] Neuinstallation: lokal starten, Vogel mit Bild anlegen
- [ ] Anmelden mit Apple, Google, E-Mail. Abmelden mit beiden Varianten (behalten/entfernen)
- [ ] Bestand verknüpfen, zweites Gerät übernimmt, Änderung erscheint auf dem anderen Gerät
- [ ] Offline ändern, wieder online, Änderung kommt an
- [ ] Übergabe per QR und Link (App → App, App → Browser-Vorschau → Datei)
- [ ] Kauf, Wiederherstellen, Kündigung in der Sandbox. Plan wechselt in App und Web.
- [ ] Limit überschreiten: Hinweis, Kulanz-Anzeige
- [ ] Konto löschen
- [ ] Web-App: Login, Vogel anlegen, auf dem Telefon sichtbar
- [ ] Sprache Englisch kurz durchklicken

## Beta-Umgebung (B-76)

- Die Beta (Phase 4) läuft gegen `prod`, damit echte Bestände und echte
  Infrastruktur getestet werden.
- TestFlight- und Play-Testing-Käufe sind Sandbox-Käufe. RevenueCat
  kennzeichnet sie, und der Webhook übernimmt sie während der Beta normal. Ab dem
  öffentlichen Start ignoriert der Webhook Sandbox-Ereignisse in `prod`, gesteuert
  über einen Schalter in `app_config`.

## Sicherheit im öffentlichen Repository (B-71)

- Keine Secrets im Repository. GitHub Secret Scanning und Push Protection sind
  aktiviert.
- Der Supabase-anon-key und die öffentlichen RevenueCat-Schlüssel sind
  öffentlich gedacht. Sicherheit kommt aus RLS und Server-Prüfungen, nicht aus
  Geheimhaltung des Codes.
- Dependabot für Dart-, npm- (Webseite) und Deno-Abhängigkeiten.
