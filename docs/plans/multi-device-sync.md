# Plan: Mehrgeräte-Nutzung, Server-Sync und Web

Stand: 12.12.2026 · Status: Entwurf zur Abstimmung

## 1. Ziel

Birdbreeder bleibt eine vollwertige, kostenlose App, die ohne Konto lokal auf
einem Gerät läuft. Zusätzlich kann man ein Konto anlegen und so:

- Vögel an andere App-Nutzer übergeben (kostenlos),
- seinen Bestand auf Smartphone, Tablet und im Browser nutzen (Abo),
- weitere Server-Funktionen nutzen: Server-Backup, Push-Erinnerungen und
  später gemeinsame Bestände (Abo).

### Nicht-Ziele (vorerst)

- Mehrere Personen bearbeiten denselben Bestand (gemeinsame Bestände). Das
  Datenmodell hält diese Möglichkeit aber offen.
- Eigener Serverbetrieb. Wir starten mit fertigen Diensten.
- Fachlogik auf dem Server. Genetik, Ahnentafel und Statistiken bleiben auf dem
  Gerät, damit sie offline funktionieren.

## 2. Leitentscheidungen

| # | Entscheidung | Begründung |
|---|---|---|
| E1 | **Local-first:** Die lokale Datenbank ist immer die Quelle, aus der die App liest. Der Sync ist ein optionales Modul. | Es gibt nur einen Codepfad. „Lokal-only“ heißt einfach: Sync ist aus. Offline-Fähigkeit gibt es dadurch automatisch. |
| E2 | **Konto ≠ Abo.** Ein Konto ist kostenlos, Sync/Web/Server-Funktionen kosten. | Übergaben sollen ohne Bezahlung möglich sein. Lokal bleibt gratis. |
| E3 | **Fertige Dienste:** Supabase Cloud (EU), Sync-Engine (siehe E5), RevenueCat. | Kein eigener Serverbetrieb. Lock-in begrenzt: Supabase basiert auf Postgres und lässt sich selbst betreiben. |
| E4 | **`workspace_id` (Bestand)** an allen fachlichen Tabellen, anfangs genau ein Bestand pro Nutzer. | Übergaben laufen zwischen zwei Beständen. Gemeinsame Bestände sind später ohne Umbau möglich. |
| E5 | **Sync-Engine: PowerSync**, wenn der Prototyp in Phase 0 besteht, sonst ein eigener Sync nach dem Prinzip „letzte Änderung gewinnt“. | Sync ist der riskanteste Teil, ein fertiger Dienst senkt das Risiko. Die Entscheidung fällt erst nach dem Prototyp (Gate G1). |
| E6 | **Web nur mit Konto/Abo.** | Daten, die nur im Browser liegen, kann der Browser löschen. Mit Sync ist der Browser nur ein weiteres Gerät. |
| E7 | **Kontingente als Stufen nach aktiven Vögeln** (nicht verstorben/verkauft), keine Abrechnung pro Vogel. | Leicht verständlich, in den App Stores abbildbar und fair gegenüber langjährigen Nutzern mit viel Historie. |

## 3. Produkt- und Preismodell

| Stufe | Inhalt | Preis |
|---|---|---|
| Lokal | Alle heutigen Funktionen, unbegrenzt, ohne Konto | kostenlos |
| Konto | Anmeldung, Vögel per Code/Link übergeben und empfangen | kostenlos |
| Abo S / M / L | Sync auf allen Geräten, Web, Server-Backup, Push-Erinnerungen; S/M/L = bis X / Y / unbegrenzt aktive Vögel | offen |

Regeln:

- **Weiche Grenze:** Wer über dem Kontingent liegt, bekommt zuerst einen
  Hinweis, dann eine Kulanzzeit. Danach pausiert der Sync. Lokal arbeiten geht
  immer weiter, es gehen nie Daten verloren.
- Der Server prüft das Kontingent ein zweites Mal (Datenbank-Trigger oder Edge
  Function beim Upload).
- Bezahlt wird in der App über Apple bzw. Google, im Web über Stripe. RevenueCat
  fasst alle drei zusammen und meldet die Berechtigung per Webhook an Supabase.
  Dort steht sie in `workspaces.plan`.
- Wer kündigt, behält die Daten auf jedem Gerät lokal. Der Sync stoppt, und der
  Bestand auf dem Server bleibt N Monate erhalten.

Offen: Preise, Grenzen der Stufen, Testphase.

## 4. Zielarchitektur

```
App (iOS / Android / Web, Flutter)
 ├─ UI ─ Cubits ─ Repositories (reaktiv, watch*) ─ lokale SQLite
 │                                                   │
 │                                   Sync-Modul (nur mit Konto + Abo)
 ├─ Supabase SDK: Auth (E-Mail, Apple, Google), Edge Functions
 └─ RevenueCat SDK: Käufe / Berechtigungen
                │
Supabase Cloud (EU)
 ├─ Postgres: gleiche Tabellen wie lokal + workspaces, members, transfers
 ├─ Row-Level-Security: Zugriff nur auf eigene Bestände
 ├─ Storage: Bilder, Schlüssel = SHA-256 (wie heute im ImageStore)
 └─ Edge Functions: Übergabe annehmen, Kontingent, RevenueCat-Webhook, Push
Sync-Dienst (PowerSync Cloud EU oder eigener Endpunkt)
Web-Hosting: statisch (z. B. Cloudflare Pages)
```

## 5. Datenmodell-Änderungen

Betroffen sind alle Tabellen in `lib/services/database/app_database.dart`
(heute Schema 8): `birds`, `breeding_pairs`, `broods`, `eggs`, `bird_images`,
`health_records`, `contacts`, `finances`, `finance_categories`, `species`,
`cages`, `bird_colors`. `pdf_header_profiles` bleibt vorerst gerätelokal.

| Änderung | Details |
|---|---|
| `workspace_id` | Neue Spalte. Lokal-only-Nutzer bekommen beim Update einen lokalen Bestand mit fester ID. Beim Verknüpfen mit einem Konto wird er zum Server-Bestand. Ersetzt die bisher ungenutzte Spalte `user`. |
| `updated_at` zuverlässig | Wird bei jedem Schreiben im Repository gesetzt, serverseitig per Trigger überschrieben. |
| Löschen | Mit eigenem Sync: Löschungen werden nur markiert (`deleted_at`), Lesezugriffe filtern diese Datensätze aus. Mit PowerSync wird das nicht gebraucht, weil Löschungen nativ synchronisiert werden. → abhängig von G1. |
| IDs | Bestehende 15-stellige IDs bleiben, denn Bilder, Backups und Verweise hängen daran. Neue Datensätze bekommen UUIDv7. Auf dem Server ist der Primärschlüssel `(workspace_id, id)`. |
| Herkunft | `birds.origin_bird_id` und `birds.origin_workspace_id` für übergebene Vögel. `birds.is_external` für mitgelieferte Ahnen (nur lesbar, zählt nicht ins Kontingent). |
| Nur auf dem Server | `workspaces (id, owner_id, plan, plan_valid_until)`, `workspace_members (workspace_id, user_id, role)`, `transfers (id, code, from_workspace, to_workspace, payload_spec, status, expires_at)`. |

Erinnerungs-Einstellungen (`ReminderSettingsStore`), Theme, Sprache und Währung
bleiben Geräteeinstellungen.

## 6. Phasen

Aufwand grob in Personentagen (PT) für eine Person mit Projektkenntnis.

### Phase 0: Prototyp und Entscheidungen (≈ 8–12 PT)

Ziel: Die größten technischen Unsicherheiten klären, bevor Code für den Sync
geschrieben wird.

- **0.1 Prototyp PowerSync + Supabase** auf einem Branch, mit den Tabellen
  `birds` und `bird_images`. Zu beantworten:
  - Kann die PowerSync-Datenbank als *einzige* lokale Datenbank dienen, auch für
    Nutzer, die nie eine Verbindung aufbauen (E1)?
  - Wie wandern bestehende Drift-Daten (Schema 8) in das PowerSync-Schema?
  - Wie gut funktioniert die Drift-Integration (`drift_sqlite_async`) mit
    unseren generischen Repositories?
  - Läuft das Ganze im Web (WebAssembly-SQLite)?
  - Wie verhalten sich die Kosten bei 100 / 1.000 / 10.000 Nutzern?
- **0.2 Alternative skizzieren:** eigener Sync (Outbox + Pull nach
  `updated_at`, letzte Änderung gewinnt), mit Aufwandsschätzung.
- **0.3 Rahmen klären:** Supabase-Region (Frankfurt), Auftragsverarbeitung mit
  Supabase, PowerSync und RevenueCat, Konzept für die Datenschutzerklärung,
  Apple-Regeln (Sign in with Apple, Konto löschen in der App, Käufe).

**Gate G1:** Entscheidung über die Sync-Engine wird in diesem Dokument
festgehalten.

### Phase 1: Vorbereitung unabhängig vom Sync (≈ 15–25 PT, parallel zu Phase 0 möglich)

Alles hier ist auch ohne Server sinnvoll und kann normal ausgeliefert werden.

- **1.1 Reaktive Repositories.** `ICrudRepository` bekommt
  `Stream<List<T>> watchAll()` und `watchById()`, umgesetzt in
  `LocalResourceRepository` über Drift-`watch`. `BirdBreederCubit` hört auf die
  Streams, statt in `initialLoad()` einmal alles zu laden.
  *Abnahme:* Eine Änderung direkt in der Datenbank erscheint ohne Neustart in der
  UI.
- **1.2 `dart:io` hinter Schnittstellen.** Heute sind 21 Dateien betroffen
  (Backup, Bilder, Export, CSV-Import, Ahnentafel, Benachrichtigungen). Es gibt
  Schnittstellen wie `FileStore`, `ImageStore`, `ExportSink` mit einer Variante
  für mobile Geräte und einer für den Browser (bedingte Imports).
  *Abnahme:* `flutter build web` kompiliert. Funktionen, die es im Web nicht
  gibt, werden ausgeblendet.
- **1.3 Tablet-Layout.** Ab der Breite eines Tablets gibt es eine
  Master-Detail-Ansicht (Liste + Detail) für Vögel, Paare und Bruten, und
  Tabellen nutzen die Breite.
  *Abnahme:* Bedienbar auf dem iPad im Hoch- und Querformat.
- **1.4 Vogelpass v1 (Übergabe per Datei).** Exportiert einen Vogel als
  `.bbpass.zip`: `manifest.json`, Vogel, Ahnen bis zu N Generationen, auf Wunsch
  Bilder und Gesundheitsdaten. Das Format lehnt sich an das bestehende
  Backup-Bundle an. Beim Import werden die Daten mit neuen IDs angelegt, Ahnen
  kommen als „extern“ dazu, und Arten und Farben werden zugeordnet oder neu
  angelegt. Auf beiden Seiten wird auf Wunsch eine Finanzbuchung erzeugt.
  *Abnahme:* Ein Vogel mit Eltern und Großeltern kommt von Gerät A nach Gerät B,
  die Ahnentafel ist vollständig.
- **1.5 Tests:** Migrationstests (`test/migrations`), Tests für den
  Vogelpass-Export und -Import, i18n-Schlüssel für alle 6 Sprachen.

### Phase 2: Datenmodell für den Sync (≈ 5–8 PT, nach G1)

- `workspace_id`, Herkunftsfelder, UUIDv7 für neue IDs, zuverlässiges
  `updated_at`. Löschmarkierungen nur, wenn der eigene Sync gewählt wurde.
- Drift-Migration auf Schema 9 (bzw. Migration in das PowerSync-Schema) mit
  Migrationstest.
- Backup und Wiederherstellen kommen mit dem neuen Schema zurecht, alte Backups
  lassen sich weiterhin einspielen.

*Abnahme:* Bestehende Nutzer merken nach dem Update nichts, alle Tests sind
grün.

### Phase 3: Backend und kostenloses Konto (≈ 15–20 PT)

- **3.1 Supabase-Projekt** in der EU-Region, eigenes Projekt für
  Entwicklung/Staging. Schema als SQL-Migrationen im Repository
  (`supabase/migrations`), Row-Level-Security pro Bestand, CI-Check für das
  Schema.
- **3.2 Auth:** E-Mail (Magic Link oder Passwort), Sign in with Apple, Google.
  `SupabaseAuthenticationService` implementiert `IAuthenticationService`. Konto
  löschen in der App, mit Löschung aller Server-Daten.
- **3.3 Konto-Bereich in der App** (`lib/features/account`): anmelden,
  abmelden, Profil, Konto löschen. Ohne Konto ändert sich nichts.
- **3.4 Übergabe über den Server:** Der Verkäufer erzeugt einen Code/Link (QR,
  einmal gültig, läuft nach 7 Tagen ab). Der Käufer nimmt an, und eine Edge
  Function kopiert die Daten in einem Schritt. Dafür wird dasselbe Datenpaket
  wie beim Vogelpass (1.4) verwendet. Ohne Sync landet der Vogel beim Abrufen
  in der lokalen Datenbank des Käufers.
- **3.5 Deep Links** (Universal Links / App Links) für Übergabe-Links.

*Abnahme:* Zwei Testkonten übergeben einen Vogel samt Ahnen und Bildern über
einen Link, ohne Abo.

### Phase 4: Sync und Abo, Beta (≈ 25–40 PT)

- **4.1 Sync-Modul** mit der gewählten Engine. Es startet nur bei Konto und
  gültigem Abo. Der Sync-Status ist in der UI sichtbar (zuletzt synchronisiert,
  ausstehende Änderungen, Fehler).
- **4.2 Konto verknüpfen:**
  - *Erstes Gerät:* Vor dem Upload wird ein lokales Backup erstellt, dann der
    ganze Bestand hochgeladen.
  - *Weiteres Gerät mit eigenen lokalen Daten:* „Server-Bestand übernehmen“.
    Lokale Daten werden vorher gesichert, ein Zusammenführen gibt es erst
    später.
  - *Abmelden:* Daten lokal behalten oder das Gerät leeren.
- **4.3 Bilder:** Upload nach Hash in Supabase Storage. Andere Geräte laden sie
  erst herunter, wenn sie gebraucht werden. Doppelte Bilder werden nur einmal
  hochgeladen.
- **4.4 RevenueCat:** Produkte S/M/L in App Store und Play Store, Webhook nach
  Supabase, Paywall in der App, Abo wiederherstellen.
- **4.5 Kontingent:** Aktive Vögel werden auf dem Gerät gezählt (für Hinweise)
  und auf dem Server geprüft (verbindlich), mit Kulanzzeit nach Abschnitt 3.
- **4.6 Beobachtung:** Fehlerberichte (z. B. Sentry), Metriken für den Sync,
  Mindest-App-Version, die der Server erzwingen kann.
- **4.7 Geschlossene Beta** über TestFlight und Play Testing, mit echten
  Beständen und Backups.

*Abnahme:* Ein Bestand mit über 500 Vögeln synchronisiert in beide Richtungen
zwischen Smartphone und Tablet, auch nach Offline-Bearbeitung auf beiden
Geräten. Danach sind die Daten auf beiden gleich.

### Phase 5: Web (≈ 10–15 PT)

- Plattformvarianten aus 1.2 vervollständigen: Bilder hochladen, Datei-Import,
  Export als Download.
- SQLite als WebAssembly mit OPFS-Speicher, Login-Weiterleitungen fürs Web.
- Bezahlen im Web über Stripe (via RevenueCat).
- Hosting, eigene Domain, Deployment über CI.
- Layout für große Bildschirme (baut auf 1.3 auf), Tastatur- und Mausbedienung.

*Abnahme:* Ein Abo-Nutzer arbeitet im Browser mit demselben Bestand wie auf dem
Smartphone.

### Phase 6: Ausbau (nach Bedarf)

- Push-Erinnerungen über den Server statt lokal (eine Erinnerung pro Nutzer,
  nicht pro Gerät).
- Server-Backups mit Wiederherstellung eines Zeitpunkts aus der App.
- Gemeinsame Bestände: Mitglieder und Rollen in `workspace_members`.
- Kontakt mit einem App-Konto verknüpfen (Übergaben direkt an bekannte
  Kontakte).
- Zusammenführen lokaler Daten beim Verknüpfen eines zweiten Geräts.

## 7. Meilensteine und Releases

| Release | Inhalt | Sichtbar für Nutzer |
|---|---|---|
| R1 | Phase 1 | Tablet-Layout, Vogelpass |
| R2 | Phase 2 | nichts (Datenmodell) |
| R3 | Phase 3 | Konto (optional), Übergabe per Link |
| R4 Beta | Phase 4 | Sync + Abo für Beta-Tester |
| R5 | Phase 4 + 5 | Sync + Abo + Web für alle |

## 8. Risiken

| Risiko | Gegenmaßnahme |
|---|---|
| Die Sync-Engine passt nicht zu Drift bzw. zum Lokal-only-Modus | Prototyp in Phase 0, Gate G1, eigener Sync als Ausweichplan |
| Datenverlust beim Verknüpfen oder Migrieren | Vor jedem Verknüpfen ein automatisches Backup, Migrationstests, Beta mit echten Daten |
| Kosten wachsen schneller als die Einnahmen | Kostenmodell in 0.1, Kontingente, Sync nur für Abo-Nutzer |
| Ablehnung im App Store (Login, Käufe, Konto löschen) | Regeln in 0.3 klären, Sign in with Apple, Konto löschen in der App |
| DSGVO | EU-Region, Verträge zur Auftragsverarbeitung, Export und Löschung in der App, Datenschutzerklärung |
| Doppelte Stammdaten (Arten/Farben) nach Übergaben oder dem Verknüpfen weiterer Geräte | Zuordnung beim Import, später eine Funktion zum Zusammenführen in der App |
| Erinnerungen kommen mehrfach (eine pro Gerät) | Bis Phase 6 hingenommen, danach Push über den Server |

## 9. Offene Entscheidungen

1. Sync-Engine (G1, nach Phase 0).
2. Preise, Grenzen der Stufen, Testphase.
3. Welche Daten eine Übergabe standardmäßig mitnimmt (Gesundheit, Notizen,
   Bilder, Zahl der Ahnen-Generationen).
4. Wie lange Server-Daten nach einer Kündigung erhalten bleiben.
5. Domain und Name für die Web-Version.
