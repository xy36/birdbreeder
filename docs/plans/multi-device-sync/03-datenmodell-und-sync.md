# 03 Datenmodell und Sync

## Ist-Stand

- Drift/SQLite, Schema 8, in `lib/services/database/app_database.dart`.
- Fachliche Tabellen: `birds`, `breeding_pairs`, `broods`, `eggs`,
  `bird_images`, `health_records`, `contacts`, `finances`,
  `finance_categories`, `species`, `cages`, `bird_colors`. Dazu
  `pdf_header_profiles`.
- IDs: 15 Zeichen aus einer gekürzten UUID (Erbe von PocketBase), vergeben in
  `LocalResourceRepository.create`. `pdf_header_profiles` hat volle UUIDs.
- `created`/`updated` sind vorhanden, aber nullable und werden nicht überall
  zuverlässig gepflegt. Die Spalte `user` ist ungenutzt.
- Verweise (`birds.father`, `eggs.brood`, …) sind Text-IDs ohne Fremdschlüssel.
- Bilder sind content-addressed (`bird_images.hash`, Blob unter
  `<docs>/images/<sha256>`).
- Gelöscht wird über die Löschmarkierung `deleted`, 30 Tage im Papierkorb
  (Paket 2.4, B-16b, B-16d). Endgültig löscht erst der Papierkorb.
- `BirdBreederCubit.initialLoad()` lädt einmal alles in den Speicher.

## Kompatibilität (B-19a)

Ältester Stand im Einsatz: **v1.13.0** (Schema 5, Backup-Format 2).

| Richtung | Regel | Absicherung |
|---|---|---|
| Alte Datenbank → neue App | Migration ab Schema 1, auch über viele Versionen in einem Schritt (`stepByStep`) | `test/migrations/migration_test.dart`: jeder Schritt einzeln und „Schema N → neueste“ für alle N |
| Altes Backup → neue App | Backup-Format 1 und 2 und reine SQLite-Dateien bleiben dauerhaft lesbar | Tests mit echten Backups aus v1.13 und v1.18 (`legacy_backups_test.dart`) und mit Format 1, ohne Manifest und als SQLite-Datei (`backup_format_test.dart`) |
| Neues Backup → gleiche App | Bestand, Datensätze und Papierkorb kommen unverändert zurück | `current_backup_roundtrip_test.dart` |
| Backup aus neuerer App → diese App | Wird abgelehnt, bevor die Datenbank ersetzt wird. Geprüft wird die Schema-Version im Manifest und, weil Format 1 und 2 und SQLite-Dateien keine nennen, zusätzlich im Kopf der Datenbank (`user_version`, Paket 2.3) | `backup_format_test.dart` |
| Neues Backup → alte App | Wird mit Meldung abgelehnt, statt die Datenbank zu überschreiben | Backup-Format 3 ab dem ersten Release mit Schema 9; alte Apps prüfen `format > 2`. Am 13.12.2026 einmalig mit dem Code von v1.13.0 nachgeprüft: Meldung „Backup-Format 3 wird nicht unterstützt“, Datenbank unverändert |
| Alte App ↔ Server | Lokal geht alles weiter. Server-Funktionen verlangen eine Mindestversion (B-62) | Integrationstests mit altem Client-Vertrag |

Nebenbefund: Heute (v1.18, Schema 8) schreibt die App noch Backup-Format 2.
Spielt jemand ein solches Backup in v1.13 ein, wird die Datenbank durch eine
mit höherem Schema ersetzt, die v1.13 voraussichtlich nicht öffnen kann. Das betrifft nur den
Weg „neues Backup in alte App“ und wird mit Format 3 geschlossen (Paket 1.11).
Format 3 nimmt zusätzlich die Schema-Version ins Manifest auf, damit neue
Apps künftig selbst prüfen können.

## Zielmodell

### Spalten für alle synchronisierten Tabellen

| Spalte | Typ | Bedeutung |
|---|---|---|
| `id` | Text | Bleibt. Bestehende 15-stellige IDs bleiben, neue sind UUIDv7 (zeitlich sortierbar). |
| `workspace_id` | Text | Bestand (B-19). Ersetzt `user`. |
| `created` | DateTime, nicht null | Wird bei der Migration aus `updated` bzw. jetzt befüllt. |
| `updated` | DateTime, nicht null | Wird bei **jedem** Schreiben im Repository gesetzt. |
| `deleted` | DateTime, null | Löschmarkierung für den Papierkorb (B-16b), in allen Varianten. Abfragen blenden markierte Zeilen aus. |

Zusätzlich in `birds`: `origin_bird_id`, `origin_workspace_id`,
`origin_breeder`, `is_external`, `transfer_id` (siehe Kapitel 02).
`bird_images` braucht keine Spalte für das Vorschaubild: Es liegt lokal unter `images/thumbs/<hash>` und auf dem Server unter `…/thumbs/<hash>.jpg`, jeweils mit dem Hash des Originals (Paket 1.5).

### Synchronisiert oder gerätelokal

| Daten | Sync | Grund |
|---|---|---|
| alle fachlichen Tabellen | ja | Kern des Bestands |
| `pdf_header_profiles` | ja (ab Phase 4) | Briefköpfe will man auf allen Geräten haben |
| Theme, Sprache, Währung | nein | Geräteeinstellung |
| `ReminderSettingsStore` | nein | Geräteeinstellung, bis Push in Phase 6 kommt |
| Upload-Warteschlange für Bilder | nein | technisch |
| Backup-Einstellungen | nein | gerätebezogen |

### Bestand lokal

- Beim Update auf Schema 10 bekommt jede Installation einen lokalen Bestand
  mit einer UUIDv7, gespeichert in der Tabelle `workspaces` der Datenbank
  (B-19b). Alle vorhandenen Datensätze bekommen diese ID; fehlende `created`
  und `updated` werden dabei aufgefüllt.
- Beim ersten Verknüpfen mit einem Konto (erstes Gerät) wird **dieser** Bestand
  auf dem Server angelegt, mit derselben ID. Es muss nichts umgeschrieben
  werden.
- Ein zweites Gerät übernimmt den Server-Bestand. Seine lokalen Daten werden
  vorher als Backup gesichert und dann ersetzt (B-17).

### Fremdschlüssel

Auf dem Server gibt es **keine Fremdschlüssel** zwischen fachlichen Tabellen,
nur Indizes. Beim Sync kommen Datensätze nicht zwingend in der richtigen
Reihenfolge an, z. B. ein Ei vor seiner Brut. Die App zeigt fehlende Verweise
wie heute an.

## Typ-Zuordnung App ↔ Server (B-63)

| Drift (heute) | Gespeichert in SQLite | Postgres | Bemerkung |
|---|---|---|---|
| `TextColumn` | TEXT | `text` | |
| `IntColumn` | INTEGER | `integer` | |
| `RealColumn` | REAL | `double precision` | Beträge bleiben wie heute Zahlen, ohne Währung |
| `BoolColumn` | INTEGER 0/1 | `boolean` | Umwandlung im Repository (`boolColumns`) bzw. im Sync-Mapping |
| `DateTimeColumn` | gemischt, siehe unten | `timestamptz` | siehe unten |

**Zeitstempel:**

- Ist-Stand (geprüft bei Paket 1.2): Drift würde Datumswerte als Unix-Sekunden
  speichern. Die App schreibt aber über `LocalResourceRepository` mit eigenem
  SQL. Fachliche Datumswerte landen dabei als Epoch-**Millisekunden** (Zahl),
  `created` und `updated` seit Paket 1.2 als UTC-ISO-Text mit Millisekunden
  (vorher teils Text mit Mikrosekunden, teils Zahl). Drifts typisierte Abfragen
  können diese Spalten deshalb heute nicht lesen; alles läuft über das
  Repository.
- Für fachliche Datumswerte (gelegt, geschlüpft, gekauft, …) reichen Sekunden.
- Für „letzte Änderung gewinnt“ reichen Sekunden **nicht**: Zwei Änderungen in
  derselben Sekunde wären nicht unterscheidbar. Deshalb werden `created`,
  `updated` und `deleted` in Millisekunden geführt.
- Empfehlung für Phase 2: Drift auf ISO-8601-Text umstellen (Build-Option
  `store_date_time_values_as_text`). Das ist millisekundengenau, passt direkt zu
  `timestamptz` und zu dem, was das Repository für `created`/`updated` schon
  schreibt. Die Umstellung ist eine einmalige Migration aller Datumsspalten in
  Phase 2 (Paket 2.2), die Zahlen und Text in ISO-Text vereinheitlicht.
- Alle Zeitpunkte werden als UTC gespeichert (`UtcDateTimeConverter` gibt es
  schon) und erst in der UI in Ortszeit angezeigt.

## Schema-Vergleich Drift ↔ Postgres (B-60)

Das Schema existiert zweimal: als Drift-Tabellen in der App und als
SQL-Migrationen auf dem Server. Damit beide nicht auseinanderlaufen:

- Ein Dart-Skript `tool/schema_check/` liest die neueste Drift-Schema-Datei
  (`drift_schemas/drift_schema_vN.json`, wird schon für die Migrationstests
  erzeugt).
- Es liest das Server-Schema aus der lokalen Supabase-Instanz
  (`information_schema.columns`).
- Es vergleicht Tabellen, Spalten und Typen nach der Zuordnungstabelle oben.
- Spalten, die es bewusst nur auf einer Seite gibt, stehen in einer Ausnahmeliste
  (`workspace_id` ist lokal Text, auf dem Server `uuid`; `server_seq`,
  `field_ts` nur auf dem Server; gerätelokale Tabellen nur in der App).
- In CI schlägt der Lauf bei jeder Abweichung fehl. Eine neue Spalte in Drift
  ohne Server-Migration (oder umgekehrt) fällt also im Pull Request auf.

## Sync-Abläufe

### Zustände eines Geräts

```
Willkommen ──anmelden/registrieren──► Bestand verbinden (B-101)
   │  ▲                                  │
   ▼  │ Demo beenden                     ▼
  Demo (B-100)                        synchronisiert ◄──► wartet
                                         │                (Fehler, offline)
                                         ▼
                    abmelden: letzter Sync, Gerät leer (B-98) → Willkommen
```

### Erstes Gerät verknüpfen

1. Anmelden. Die App fragt: „Diesen Bestand mit deinem Konto verbinden?“
2. Kontingent prüfen (aktive Vögel ≤ Limit der Berechtigung). Wenn nicht: Konto
   verbunden, kein Sync, Hinweis auf das Abo (B-06).
3. Automatisches lokales Backup.
4. `workspaces` auf dem Server anlegen (ID = lokale `workspace_id`).
5. Erster Upload aller Datensätze in Blöcken mit Fortschrittsanzeige, danach die
   Bilder im Hintergrund.
6. Status „synchronisiert“.

### Weiteres Gerät

1. Anmelden. Der Server meldet einen vorhandenen Bestand.
2. Hat das Gerät lokale Daten: Hinweis mit Anzahl, dann automatisches Backup,
   lokale Daten löschen (B-17).
3. Download des Bestands, danach Vorschaubilder. Originale erst bei Bedarf
   (B-22).

### Laufender Sync

- **Push:** Jede lokale Änderung landet in einer Warteschlange und wird
  hochgeladen, sobald das Gerät online ist.
- **Pull:** Der Server liefert Änderungen anderer Geräte. Die Repositories geben
  sie über `watch`-Streams an die UI weiter.
- **Anzeige:** „Zuletzt synchronisiert vor 2 Min.“, Anzahl ausstehender
  Änderungen, Fehler mit Hinweis.

### Konflikte (B-16)

**Regel:** Pro Feld gewinnt die letzte Änderung.

- Das Gerät lädt **nur geänderte Felder** hoch (Patch), nicht den ganzen
  Datensatz.
- **Reihenfolge:** Pro Feld gewinnt die Änderung, die zuletzt *gemacht* wurde
  (Zeitstempel pro Feld als Hybrid Logical Clock, B-15a). Abweichende
  Geräte-Uhren verfälschen das nicht.
- **Löschen gewinnt gegen Bearbeiten.** Ein gelöschter Datensatz bleibt gelöscht,
  auch wenn ein anderes Gerät ihn offline noch geändert hat. Wiederherstellen
  aus dem Papierkorb ist eine neue Änderung (`deleted = null`) und wirkt dann
  auf allen Geräten.
- **Verwaiste Einträge (B-16a):** Nach jedem Sync läuft dieselbe Aufräumlogik
  wie beim Löschen heute. Abhängige Einträge eines gelöschten Vogels (Bilder,
  Gesundheit) werden mitmarkiert, Verweise in Eiern geleert.
- **Papierkorb (B-16b):** 30 Tage sichtbar und wiederherstellbar. Danach löscht
  die App lokal endgültig, der Server per `pg_cron`. Löschmarkierungen bleiben
  auf dem Server 90 Tage, damit auch lange offline gewesene Geräte davon
  erfahren. Ein Gerät, das länger als 90 Tage nicht synchronisiert hat, lädt
  den Bestand neu.
- **Dubletten (B-16c):** Nach dem Sync prüft die App neu hereingekommene
  Datensätze auf Dubletten (Vogel: Ringnummer + Art; Kontakt: Name oder
  Züchternummer; Art/Farbe: Name) und zeigt einen Hinweis mit
  „Zusammenführen“. Das hängt alle Verweise um (`father`, `mother`, `owner`,
  `breeder`, `bought_from`, `sold_to`, Eier, Bilder, Gesundheit, Paare,
  Finanzen) und markiert den anderen Datensatz als gelöscht.

### Bilder

- Speicherpfad auf dem Server: `bird-images/<workspace_id>/<sha256>.jpg` und
  `…/thumbs/<sha256>.jpg`.
- Upload über eine eigene Warteschlange (lokale Tabelle `image_uploads`): Hash,
  Status, Versuche. Ein Bild wird erst hochgeladen, wenn sein
  `bird_images`-Datensatz innerhalb des Bild-Limits liegt (B-21, B-23).
- Download: Vorschaubilder sofort, Originale beim Öffnen. Sie werden im
  vorhandenen `ImageStore` abgelegt, der Hash bleibt der Dateiname.
- Ein Bild wird auf dem Server gelöscht, wenn kein `bird_images`-Datensatz des
  Bestands mehr auf den Hash zeigt. Das erledigt ein nächtlicher Aufräumjob.

## Gate G1: Go/No-Go für den eigenen Sync

Phase 0 baut den eigenen Sync als Prototyp für `birds` und `bird_images`.

| Kriterium | Muss |
|---|---|
| K1 Konvergenz | Der Konvergenz-Test (B-75) mit 3 simulierten Geräten, Offline-Phasen, Löschen und Wiederherstellen endet in 5.000 Durchgängen immer im selben Stand. |
| K2 Migration | Eine bestehende Drift-Datenbank (Schema 8) bekommt die Sync-Spalten ohne Verlust, getestet mit einem echten Backup. |
| K3 Reaktivität | Drift-`watch`-Streams melden Änderungen, die per Pull hereinkommen. |
| K4 Web | Drift im Browser (WASM, OPFS) läuft in Chrome, Safari und Firefox, zusammen mit OAuth-Login und Paddle-Checkout (Cross-Origin-Header!). |
| K5 Leistung | Erster Upload und Download eines Bestands mit 1.000 Vögeln und 3.000 Bildern in vertretbarer Zeit; laufender Sync belastet den Akku nicht spürbar. |

**Entscheidungsregel:** Sind K1–K5 erfüllt, wird der eigene Sync gebaut. Fällt
K1 oder K3 durch und ist nicht absehbar lösbar, wird PowerSync als Reserve
geprüft (dann neuer Eintrag im Beschlussprotokoll).

**Entscheidung vom 25.12.2026 (B-108):** Go, der eigene Sync bleibt.

### Messergebnisse Phase 0 (Stand 13.12.2026)

Gemessen mit `lib/services/sync/` gegen die lokale Supabase
(`test/services/sync/supabase_sync_test.dart`, läuft im CI-Job
„Supabase database“). Die Zeiten stammen aus der Cloud-Testumgebung, nicht von
einem Gerät.

| Kriterium | Ergebnis |
|---|---|
| K1 Konvergenz | Erfüllt: 5.000 Läufe mit je 200 Schritten, drei Geräte gegen die lokale Supabase, alle im selben Stand, pro Feld gewinnt die neueste Änderung (29 min). Der Treiber fand eine Lücke: Bilder an einem Vogel, der gleichzeitig in den Papierkorb ging, blieben sichtbar; die Engine räumt sie jetzt nach dem Holen auf (B-16a). Läuft nachts weiter. |
| K2 Migration | Erfüllt: Die Datenbank aus dem v1.18-Backup (Schema 8) wird auf Schema 10 gehoben, vollständig hochgeladen und kommt auf einem leeren Gerät Feld für Feld gleich an. |
| K3 Reaktivität | Erfüllt: Ein Pull schreibt mit `updates: {table}`, Drift-`watch` meldet die neuen Zeilen. |
| K4 Web | Der Sync läuft in Chromium, Firefox und WebKit (Browser-Test in der CI, zwei Geräte). Die Header sind geklärt (Paket 0.4, Versuch in Chromium): Login per Weiterleitung funktioniert, die Seite bleibt isoliert, Daten und Sitzungsschlüssel bleiben erhalten. Popup und eingebetteter Checkout gehen nicht, deshalb Checkout auf einer eigenen Seite (B-105). Offen: ein echter Login mit Google/Apple und ein echter Testkauf. |
| K5 Leistung | 1.000 Vögel und 3.000 Bilddatensätze (4.000 Zeilen): Upload 3–5 s, Download etwa 1 s. Die Bilddateien selbst (3.000 Originale à 300 KB und Vorschauen à 20 KB, etwa 1 GB) gegen die lokale Supabase: erster Upload 32 s, Vorschauen auf einem neuen Gerät 6 s, mit sechs Dateien gleichzeitig (nacheinander waren es 148 s und 24 s). Über eine echte Leitung bestimmt die Upload-Bandbreite die Zeit: bei 10 Mbit/s etwa 15 Minuten für 1 GB, im Hintergrund und nach Abbruch fortsetzbar. Akku offen. |

Festgestellt beim Bau: Ohne den Vergleich der lokalen Zeitstempel beim Pull
würde eine neuere, noch nicht gesendete Änderung überschrieben; ein Test hält
das fest.

## Eigener Sync (B-15a)

- **Server:** Jede Tabelle bekommt `server_seq bigint` (globale Sequenz, per
  Trigger bei jedem Schreiben gesetzt) und `field_ts jsonb` (Zeitstempel pro
  Feld).
- **`sync-push` (Edge Function oder Postgres-RPC):** Nimmt eine Liste von
  Änderungen `{table, id, fields, field_ts, deleted}` entgegen. Übernimmt ein
  Feld nur, wenn sein Zeitstempel neuer ist. Antwortet mit dem neuen Stand.
- **`sync-pull`:** Liefert alle Zeilen des Bestands mit
  `server_seq > cursor`, in Blöcken. Der Cursor ist die Sequenz, kein
  Zeitstempel. So spielen Uhrzeit-Abweichungen zwischen Geräten keine Rolle.
- **Client:**
  - Eine `outbox`-Tabelle, die von den Repositories befüllt wird.
  - Ein Hintergrund-Worker mit Backoff bei Fehlern.
  - Hybrid-Zeitstempel (Hybrid Logical Clock) gegen Uhrzeit-Abweichungen.
- **Löschen:** über `deleted` (B-16b). Papierkorb 30 Tage, Löschmarkierung auf dem Server 90 Tage.
