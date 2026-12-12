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
- Gelöscht wird endgültig (kein Papierkorb).
- `BirdBreederCubit.initialLoad()` lädt einmal alles in den Speicher.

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
Zusätzlich in `bird_images`: `thumb_hash` (Vorschaubild).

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

- Beim Update auf das neue Schema bekommt jede Installation einen lokalen
  Bestand mit einer zufälligen UUID, gespeichert in den Einstellungen
  (`workspace_id`). Alle vorhandenen Datensätze bekommen diese ID.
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
| `DateTimeColumn` | INTEGER, **Unix-Sekunden** | `timestamptz` | siehe unten |

**Zeitstempel:**

- Für fachliche Datumswerte (gelegt, geschlüpft, gekauft, …) reichen Sekunden.
- Für „letzte Änderung gewinnt“ reichen Sekunden **nicht**: Zwei Änderungen in
  derselben Sekunde wären nicht unterscheidbar. Deshalb werden `created`,
  `updated` und `deleted` in Millisekunden geführt.
- Empfehlung für Phase 2: Drift auf ISO-8601-Text umstellen (Build-Option
  `store_date_time_values_as_text`). Das ist millisekundengenau, passt direkt zu
  `timestamptz` und zu PowerSync, das Datumswerte ohnehin als Text ablegt. Die
  Umstellung ist eine einmalige Migration aller Datumsspalten. Ob es so
  umgesetzt wird, entscheidet sich mit G1.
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
lokal ──Konto anlegen/anmelden──► verbunden_ohne_sync
                                     │  Kontingent ok
                                     ▼
                                  synchronisiert ◄──► pausiert
                                     │                (Limit, Abo-Ende,
                                     │                 Fehler, offline)
                                     ▼
                         abgemeldet → „behalten“ → lokal
                                    → „entfernen“ → leer (Onboarding)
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
- **Reihenfolge:** Mit PowerSync gewinnt pro Feld die Änderung, die zuletzt
  beim Server *ankommt*. Mit dem eigenen Sync die, die zuletzt *gemacht* wurde
  (Zeitstempel pro Feld). Bei einem Bestand mit einem Nutzer ist der
  Unterschied in der Praxis klein. Ob „letzte Ankunft“ reicht, ist Teil von G1.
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

## Gate G1: Wahl der Sync-Engine

Phase 0 baut beide Varianten als Prototyp für `birds` und `bird_images`.

| Kriterium | Muss |
|---|---|
| K1 Lokal-only | Eine PowerSync-Datenbank ohne `connect()` ist über Jahre stabil, und die Upload-Warteschlange wächst dabei nicht unbegrenzt. Sonst gibt es einen sauberen Übergang von lokalen auf synchronisierte Daten. |
| K2 Migration | Eine bestehende Drift-Datenbank (Schema 8) lässt sich ohne Verlust übernehmen, getestet mit einem echten Backup. |
| K3 Reaktivität | Drift-`watch`-Streams melden Änderungen, die über den Sync hereinkommen (bekanntes Problem bei `viewName` in `drift_sqlite_async` prüfen). |
| K4 Web | Läuft in Chrome, Safari und Firefox mit dauerhaftem Speicher (OPFS), und zwar zusammen mit OAuth-Login und Paddle-Checkout (Cross-Origin-Header!). |
| K5 Konflikte | Die Regel pro Feld (B-16) ist umsetzbar. |
| K6 Kosten | Schätzung für 1.000 und 10.000 Nutzer. |
| K7 Aufwand | Schätzung für den eigenen Sync bis zur Beta-Reife. |

**Entscheidungsregel:** PowerSync, wenn K1–K5 erfüllt sind und die Kosten
tragbar sind. Sonst der eigene Sync. Das Ergebnis kommt als neuer Eintrag ins
Beschlussprotokoll.

## Skizze: eigener Sync (Ausweichvariante)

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
