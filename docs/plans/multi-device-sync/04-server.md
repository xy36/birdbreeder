# 04 Server

Alles Serverseitige läuft auf **Supabase Cloud, Region EU (Frankfurt)** (B-14).
Dazu kommt der Sync-Dienst aus Gate G1 und RevenueCat. Es gibt keinen eigenen
Server.

## Repository-Struktur

Das Backend liegt im selben Repository, damit App und Server gemeinsam
versioniert werden:

```
supabase/
  config.toml                 lokale Entwicklung (supabase start)
  migrations/                 SQL-Migrationen, fortlaufend nummeriert
  seed.sql                    Testdaten für dev
  functions/
    _shared/                  gemeinsamer Code (Auth, Fehler, Rate-Limit)
    transfer-create/
    transfer-preview/
    transfer-accept/
    transfer-download/
    revenuecat-webhook/
    account-delete/
    data-export/
    maintenance/              nächtlicher Job: Aufräumen, Fristen, Mails
  tests/                      pgTAP-Tests für Zugriffsregeln und Trigger
powersync/                    nur falls G1 = PowerSync
  sync-rules.yaml
```

## Umgebungen (B-53)

| Umgebung | Zweck | Plan |
|---|---|---|
| lokal | `supabase start` (Docker) für Entwicklung und Tests | – |
| `dev` | gemeinsame Entwicklung, TestFlight/interne Tests | Free |
| `prod` | Live | Pro (tägliche Backups, kein Pausieren bei Inaktivität) |

- Die App bekommt URL und öffentlichen Schlüssel über die vorhandene
  `AppConfig`/`RuntimeAppConfig`, getrennt pro Flavor (`main_development.dart`
  ist schon da, `main_production.dart` kommt dazu).
- Der Service-Role-Schlüssel wird nur in Edge Functions und CI-Secrets
  verwendet, **niemals** in der App.

## Datenbankschema

### Verwaltungstabellen

```sql
profiles (
  user_id      uuid primary key references auth.users on delete cascade,
  display_name text,
  locale       text,
  created_at   timestamptz default now()
)

workspaces (
  id                uuid primary key,          -- = lokale workspace_id
  owner_id          uuid not null references auth.users,
  name              text,
  plan              text not null default 'free', -- free | sync_s | sync_m | sync_l
  plan_expires_at   timestamptz,
  over_limit_since  timestamptz,               -- Start der Kulanzfrist (B-08)
  sync_paused       boolean not null default false,
  deletion_due_at   timestamptz,               -- 12 Monate nach Abo-Ende (B-05)
  created_at        timestamptz default now()
)

workspace_members (
  workspace_id uuid references workspaces on delete cascade,
  user_id      uuid references auth.users on delete cascade,
  role         text not null default 'owner',  -- owner | editor | viewer (später)
  primary key (workspace_id, user_id)
)

plan_limits (                                   -- Konfiguration, nicht im Code
  plan            text primary key,
  max_active_birds int,                         -- null = unbegrenzt
  max_images_per_bird int not null
)
-- free: 10 / 1 · sync_s: X / 1 · sync_m: Y / 5 · sync_l: null / 10

devices (
  id           uuid primary key,
  user_id      uuid references auth.users on delete cascade,
  platform     text,                             -- ios | android | web
  app_version  text,
  push_token   text,                             -- ab Phase 6
  last_seen_at timestamptz
)

app_config (                                    -- Mindestversion, Schalter
  key text primary key,
  value jsonb
)

subscription_events (                           -- Protokoll der Webhooks
  id           bigserial primary key,
  user_id      uuid,
  event_type   text,
  payload      jsonb,
  received_at  timestamptz default now()
)
```

### Fachliche Tabellen

Sie spiegeln die lokalen Tabellen 1:1 (Spaltennamen in `snake_case` wie in
Drift) und haben zusätzlich:

- `workspace_id uuid not null`, Primärschlüssel `(workspace_id, id)`. Das
  schützt auch gegen Kollisionen der alten 15-stelligen IDs über Bestände
  hinweg.
- `created_at`, `updated_at` (per Trigger gesetzt).
- Beim eigenen Sync zusätzlich `deleted_at`, `server_seq`, `field_ts`.
- Indizes auf `(workspace_id, updated_at)` und auf häufige Verweise
  (`father`, `mother`, `brood`, `bird`).
- Keine Fremdschlüssel zwischen fachlichen Tabellen (siehe Kapitel 03).

Schema-Änderungen laufen immer in dieser Reihenfolge:

1. Server-Migration, abwärtskompatibel (Spalten nur hinzufügen, nullable).
2. App-Update.
3. Erst wenn alle aktiven Apps aktualisiert sind (Mindestversion in
   `app_config`), dürfen alte Spalten entfernt werden.

### Übergaben

```sql
transfers (
  id               uuid primary key,
  code             text unique not null,        -- 10 Zeichen Base32
  from_workspace   uuid not null,
  created_by       uuid not null references auth.users,
  bird_id          text not null,
  options          jsonb not null,              -- Inhalte, Generationen, Basis/vollständig
  price            numeric,
  currency         text,
  preview          jsonb not null,              -- öffentlich zeigbare Teilmenge
  status           text not null default 'open', -- open | accepted | revoked | expired
  accepted_by      uuid references auth.users,
  to_workspace     uuid,
  accepted_via     text,                         -- sync | local_import | file
  expires_at       timestamptz not null,
  created_at       timestamptz default now(),
  accepted_at      timestamptz
)
```

Das eigentliche Paket liegt im Storage unter `transfers/<id>/` und nicht in der
Datenbank.

### Kontingent (Trigger)

- Die View `workspace_usage` zählt pro Bestand die aktiven Vögel (B-07) und die
  Bilder pro Vogel.
- Ein Trigger auf `birds` aktualisiert nach Insert/Update `over_limit_since`
  und, nach Ablauf der 14 Tage, `sync_paused`.
- Ein Trigger auf `bird_images` lehnt neue Bilder über dem Bild-Limit ab. Die
  App lädt solche Bilder ohnehin nicht hoch (B-23), der Trigger ist die zweite
  Sicherung.
- `sync_paused = true`: Schreibrechte für synchronisierte Tabellen entfallen
  über die Zugriffsregel. Lesen bleibt erlaubt, für das Web wichtig.

## Zugriffsregeln (Row-Level-Security)

Alle Tabellen haben RLS aktiviert. Die Funktion `is_member(ws uuid)` prüft
`workspace_members` für `auth.uid()`.

| Tabelle | Lesen | Schreiben |
|---|---|---|
| fachliche Tabellen | `is_member(workspace_id)` | `is_member(workspace_id)` und `not sync_paused` |
| `workspaces` | Mitglieder | nur über Edge Functions/Trigger (`plan` nie direkt) |
| `workspace_members` | eigene Zeilen | nur über Edge Functions |
| `profiles` | eigene Zeile | eigene Zeile |
| `transfers` | `created_by = auth.uid()` | Insert nur über `transfer-create`. Status ändern nur über Funktionen. |
| `devices` | eigene | eigene |
| `plan_limits`, `app_config` | alle angemeldeten | niemand (nur Migrationen) |
| `subscription_events` | niemand | nur Webhook |

Für jede Regel gibt es pgTAP-Tests mit zwei Testnutzern, die in CI laufen. Kein
Nutzer darf Daten eines fremden Bestands sehen oder ändern.

## Storage

| Bucket | Pfad | Zugriff |
|---|---|---|
| `bird-images` (privat) | `<workspace_id>/<sha256>.jpg`, `<workspace_id>/thumbs/<sha256>.jpg` | Lesen/Schreiben, wenn `is_member` für das erste Pfadsegment gilt. Max. 2 MB pro Datei, nur `image/jpeg`. |
| `transfers` (privat) | `<transfer_id>/…` | Upload über eine signierte URL von `transfer-create`. Download über eine signierte URL von `transfer-accept`/`transfer-download`. |
| `exports` (privat) | `<user_id>/<datum>.zip` | Nur der Nutzer selbst, 7 Tage gültig. |

## Edge Functions

| Funktion | Auth | Aufgabe |
|---|---|---|
| `transfer-create` | Nutzer | Prüft die Mitgliedschaft und höchstens 50 offene Übergaben. Erzeugt Code, Vorschau und signierte Upload-URLs. Status `open`, läuft nach 7 Tagen ab. |
| `transfer-preview` | öffentlich, Rate-Limit | Liefert für einen Code nur `preview` und ein signiertes Vorschaubild. 404 bei abgelaufenen/widerrufenen Codes. |
| `transfer-accept` | Nutzer | Sperrt den Datensatz (`for update`) und prüft den Status. **Mit Sync:** kopiert das Paket in den Bestand des Käufers (neue IDs, Ahnen-Abgleich über `origin_bird_id`, Bilder kopieren) und setzt beim Verkäufer den Vogel auf „verkauft“, falls dieser synchronisiert (B-38). **Ohne Sync:** liefert eine signierte Download-URL, die App importiert lokal und bestätigt danach. |
| `transfer-download` | öffentlich mit Code | Liefert das Paket als `.bbpass.zip` (B-35) und setzt den Status auf `accepted` (`file`). |
| `transfer-revoke` | Nutzer (Ersteller) | Widerruft eine offene Übergabe. |
| `revenuecat-webhook` | geheimer Header | Prüft das Geheimnis und protokolliert in `subscription_events`. Setzt `workspaces.plan`, `plan_expires_at`, `deletion_due_at`. Läuft bei Wiederholungen ohne Doppelwirkung (Event-ID). |
| `account-delete` | Nutzer | Löscht Storage, fachliche Daten, Übergaben, Geräte und Profil, dann den Auth-Nutzer. Weist darauf hin, dass ein laufendes Store-Abo im Store gekündigt werden muss. |
| `data-export` | Nutzer | Erstellt ein Zip mit allen Daten (JSON + Bilder) für die DSGVO-Auskunft und das Web. Download-Link 7 Tage. |
| `maintenance` | Cron (täglich) | Abgelaufene Übergaben aufräumen, verwaiste Bilder löschen, Kulanzfristen prüfen, Lösch-Erinnerungen verschicken (30/7 Tage), fällige Bestände löschen. |
| `push-dispatch` | Cron (Phase 6) | Erinnerungen per FCM. |

Gemeinsame Regeln:

- Eingaben werden validiert (zod), Fehler einheitlich gemeldet
  (`{code, message}`).
- Ein Sentry-Hook meldet Fehler.
- Jede Funktion hat Tests mit Deno-Tests gegen die lokale Supabase-Instanz.

## Authentifizierung (B-12)

| Methode | iOS/Android | Web |
|---|---|---|
| E-Mail + Passwort | Supabase Auth, Bestätigung per Mail, „Passwort vergessen“ | gleich |
| Apple | native Anmeldung (`sign_in_with_apple`) → ID-Token → `signInWithIdToken` | OAuth-Weiterleitung |
| Google | native Anmeldung (`google_sign_in`) → ID-Token → `signInWithIdToken` | OAuth-Weiterleitung |

- **Weiterleitungen:** `https://app.<domain>/auth/callback`, dazu
  Universal/App Links für Mail-Bestätigung und Passwort-Reset.
- **Gleiche E-Mail, mehrere Anbieter:** werden automatisch zu einem Konto
  verknüpft (Supabase Identity Linking). Apple-Nutzer mit „E-Mail verbergen“
  bekommen ein eigenes Konto, das ist erwartetes Verhalten.
- **E-Mails (B-54):** eigener SMTP-Anbieter mit EU-Sitz, Absender
  `noreply@<domain>`, Vorlagen in allen 6 Sprachen (DE als Basis).
- **Passwortregeln:** mindestens 10 Zeichen, Prüfung gegen geleakte Passwörter
  (Supabase-Einstellung).
- **Nach der ersten Anmeldung** legt ein Trigger `profiles` an. Der Bestand
  entsteht erst beim Verknüpfen (Kapitel 03).

## Sync-Dienst

**Falls PowerSync:**

- PowerSync Cloud, EU-Region, mit Supabase-Postgres verbunden (logische
  Replikation).
- Sync-Regeln:
  - Ein Bucket pro Bestand. Parameter-Abfrage über
    `workspace_members where user_id = token.user_id`, Daten-Abfragen pro
    Tabelle `where workspace_id = bucket.workspace_id`.
  - Der Bucket liefert nur, wenn `sync_paused = false` ist oder das Gerät ein
    Web-Client ist (nur lesend).
- Uploads: Die App schreibt über PostgREST (Upsert/Patch/Delete) direkt nach
  Supabase. Dort greifen RLS und Trigger. Abgelehnte Uploads (Limit, Rechte)
  meldet die App dem Nutzer, statt sie endlos zu wiederholen.
- Auth: Supabase-JWT wird an PowerSync weitergereicht.

**Falls eigener Sync:** `sync-push` und `sync-pull` als Postgres-RPC (siehe
Kapitel 03), aufrufbar über PostgREST, mit RLS-geschützten Funktionen.

## CI/CD für den Server

- **Pull Request:** `supabase db lint`, Migrationen auf einer frischen lokalen
  Instanz anwenden, pgTAP-Tests, Deno-Tests der Funktionen, Check der
  Sync-Regeln.
- **Merge auf `main`:** automatisches Deployment nach `dev`.
- **Release-Tag:** Deployment nach `prod` (Migrationen + Funktionen), mit
  manueller Freigabe in GitHub Environments.
- Secrets (Service-Role-Schlüssel, Webhook-Geheimnisse, SMTP) liegen nur in
  GitHub Environments und Supabase.
