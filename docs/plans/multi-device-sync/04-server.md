# 04 Server

Alles Serverseitige läuft in **Supabase Cloud, Region EU (Frankfurt)** (B-14).
Es gibt **keinen zusätzlichen Dienst** (B-61), auch nicht für den Sync
(B-15a). Dazu kommt nur RevenueCat.

## Grundsatz: Wo läuft welcher Code?

| Schicht | Sprache | Läuft | Aufgaben |
|---|---|---|---|
| **App** | Dart | auf dem Gerät / im Browser | **Die gesamte Fachlogik:** Vogelpass bauen und lesen, Übergaben importieren (B-39a), Ahnen abgleichen, Kontingent für die Anzeige berechnen, Status beim Verkäufer setzen (B-38a). |
| **Postgres** | SQL / PL/pgSQL | in der Datenbank (Frankfurt) | **Regeln und Zustände:** Tabellen, Zugriffsregeln (RLS), Trigger (Zeitstempel, Kontingent), RPC-Funktionen für Statuswechsel, Zeitpläne (`pg_cron`), Rate-Limits. |
| **Edge Functions** | TypeScript (Deno) | Supabase Edge Runtime, auf die EU festgelegt (`x-region`, sofern der Aufrufer Header setzen kann) | **Nur, was SQL nicht kann:** externe Webhooks prüfen, Mails verschicken, Auth-Nutzer löschen (Admin-API), signierte Links für Nutzer ohne Konto. |

Faustregel: **Was die Daten eines Bestands betrifft, gehört in Postgres. Was
mit der Außenwelt spricht, gehört in eine Edge Function. Was der Nutzer
fachlich tut, gehört in die App.**

Die App spricht den Server auf drei Wegen an:

| Weg | Wofür | Aufruf in Dart |
|---|---|---|
| Direkter Tabellenzugriff (PostgREST) | Sync-Uploads, eigene Profile/Geräte lesen | `supabase.from('birds').upsert(…)`. RLS schützt. |
| RPC | Statuswechsel, Abfragen mit Logik | `supabase.rpc('create_transfer', params: {…})` |
| Edge Function | Integrationen | `supabase.functions.invoke('account-delete')` |

## Repository-Struktur

```
supabase/
  config.jsonc                lokale Entwicklung (supabase start, CLI 3.x)
  migrations/                 SQL-Migrationen: Tabellen, RLS, Trigger, RPC, Cron
  seed.sql                    Testdaten für lokal/dev
  functions/
    _shared/                  CORS, Fehlerformat, Supabase-Admin-Client, Rate-Limit-Aufruf
    transfer-public/          öffentliche Vorschau + Download für Nutzer ohne Konto
    revenuecat-webhook/
    account-delete/
    send-mail/                intern, nur von pg_net/Cron aufrufbar
    storage-cleanup/          intern, löscht Storage-Objekte aus der Aufräumliste
    push-dispatch/            Phase 6
  templates/mail/             Mailvorlagen (de, en, es, fr, it, nl)
  tests/                      pgTAP: RLS, Trigger, RPC
  admin/                      dokumentierte SQL-Abfragen für Support (B-59)
  sync-rules.yaml
tool/schema_check/            CI-Vergleich Drift ↔ Postgres (B-60)
```

## Umgebungen (B-53)

| Umgebung | Zweck | Plan |
|---|---|---|
| lokal | `supabase start` (Docker), `supabase functions serve`, für Entwicklung und Tests | – |
| `dev` | gemeinsame Entwicklung, TestFlight/interne Tests | Free |
| `prod` | Live | Free bis R4, Pro ab R5 (tägliche Backups, kein Pausieren bei Inaktivität), B-66 |

- Die App bekommt URL und öffentlichen Schlüssel (anon key) pro Flavor über
  `AppConfig`/`RuntimeAppConfig` (`main_development.dart` gibt es schon,
  `main_production.dart` kommt dazu).
- Der Service-Role-Schlüssel existiert nur in Edge Functions (Supabase-Secrets)
  und in den GitHub-Environments. **Niemals in der App.**

## Datenbankschema

Umgesetzt in `supabase/migrations/` (Paket 3.1, Stand 13.12.2026): alle zwölf
fachlichen Tabellen, `profiles`, `plan_limits`, `devices`, `app_config`,
`subscription_events`, `rate_limits`, `storage_cleanup`, dazu
`get_my_workspace`, `workspace_usage`, `check_rate_limit` und
`enforce_bird_quota`. Seit Paket 3.4 auch `transfers` mit
`create/accept/revoke/list/ack_transfer`, `public_transfer`, dem Bucket
`transfers` samt Speicherregeln, dem stündlichen `expire_transfers` per
`pg_cron` und der Edge Function `transfer-public`. Seit Paket 3.3
`account_files` und die Edge Function `account-delete`. Noch offen:
`enforce_image_quota` (siehe unten) und die übrigen Zeitpläne. Der Test
`test/services/sync/schema_parity_test.dart` vergleicht Drift und Server bei
jedem Pull Request (B-60).

### Verwaltungstabellen

```sql
profiles (
  user_id      uuid primary key references auth.users on delete cascade,
  display_name text,
  locale       text not null default 'de',     -- Sprache für Mails
  created_at   timestamptz default now()
)

workspaces (
  id                uuid primary key,          -- = lokale workspace_id
  owner_id          uuid not null references auth.users,
  plan              text not null default 'free', -- free | sync_s | sync_m | sync_l
  plan_expires_at   timestamptz,
  over_limit_since  timestamptz,               -- Start der Kulanz (B-08)
  sync_paused       boolean not null default false,
  deletion_due_at   timestamptz,               -- 12 Monate nach Abo-Ende (B-05)
  deletion_notified jsonb not null default '{}', -- welche Erinnerungen raus sind
  created_at        timestamptz default now()
)

workspace_members (
  workspace_id uuid references workspaces on delete cascade,
  user_id      uuid references auth.users on delete cascade,
  role         text not null default 'owner',
  primary key (workspace_id, user_id)
)

plan_limits (
  plan                text primary key,
  max_active_birds    int,                     -- null = unbegrenzt
  max_images_per_bird int not null
)
-- free: 10/1 · sync_s: 50/3 · sync_m: 200/5 · sync_l: null/10 (B-09, B-21)
-- internal: null/null für Support und Tests, wird nie verkauft

devices (
  id uuid primary key, user_id uuid references auth.users on delete cascade,
  platform text, app_version text, push_token text, last_seen_at timestamptz
)

app_config (key text primary key, value jsonb)  -- min_version, Schalter

subscription_events (                           -- Protokoll der Webhooks
  event_id text primary key,                    -- RevenueCat-Event-ID → doppelte Events ohne Wirkung
  user_id uuid, event_type text, payload jsonb,
  received_at timestamptz default now()
)

rate_limits (                                   -- B-64
  key text, window_start timestamptz, count int,
  primary key (key, window_start)
)
```

### Fachliche Tabellen

- Sie spiegeln die lokalen Tabellen (Spaltennamen in `snake_case` wie in
  Drift), mit Typen nach der Zuordnungstabelle in Kapitel 03.
- Zusätzlich: `workspace_id uuid not null`, Primärschlüssel
  `(workspace_id, id)`. Das schützt auch gegen Kollisionen der alten
  15-stelligen IDs über Bestände hinweg.
- `created_at`/`updated_at` werden per Trigger gesetzt. Beim eigenen Sync
  zusätzlich `deleted_at`, `server_seq`, `field_ts`.
- Indizes auf `(workspace_id, updated_at)` und auf häufige Verweise.
- Keine Fremdschlüssel zwischen fachlichen Tabellen (Kapitel 03).

### Übergaben

```sql
transfers (
  id             uuid primary key,
  code           text unique not null,          -- 10 Zeichen Base32
  from_workspace uuid not null,
  created_by     uuid not null references auth.users,
  bird_id        text not null,
  options        jsonb not null,
  price          numeric, currency text,
  preview        jsonb not null,                -- von der Verkäufer-App berechnet
  status         text not null default 'open',  -- open | accepted | revoked | expired
  accepted_by    uuid references auth.users,
  accepted_via   text,                           -- app | file
  buyer_profile  jsonb,                          -- Name + Züchternummer, nur wenn der Käufer zustimmt (B-38c)
  expires_at     timestamptz not null,
  created_at     timestamptz default now(),
  accepted_at    timestamptz,
  seller_ack_at  timestamptz                     -- Verkäufer-App hat den Verkauf übernommen (B-38a)
)
```

- Das Paket (`.bbpass.zip`) und das Vorschaubild liegen im Storage unter
  `transfers/<id>/`.
- Der Server muss das Paket **nie öffnen**. Die Vorschau berechnet die
  Verkäufer-App beim Erstellen (B-39a).

## RPC-Funktionen (SQL)

Alle Funktionen sind `security definer` mit fest gesetztem `search_path` und
prüfen die Rechte selbst über `auth.uid()`. Oder sie sind `security invoker`
und verlassen sich auf RLS. Beides wird mit pgTAP getestet.

| Funktion | Aufrufer | Aufgabe |
|---|---|---|
| `link_workspace(workspace_id)` | App, beim ersten Verknüpfen | Legt `workspaces` + `workspace_members` an, falls sie fehlen. Fehler, wenn die ID einem anderen Nutzer gehört. |
| `get_my_workspace()` | App, beim Anmelden | Liefert Bestand, Plan, Limits, Nutzung, Pause-Status. |
| `create_transfer(bird_id, options, price, currency, preview)` | Verkäufer-App | Prüft Mitgliedschaft, Rate-Limit und höchstens 50 offene Übergaben. Erzeugt `id` und `code`, Ablauf in 7 Tagen. Liefert Code und Upload-Pfad (Upload per Storage-RLS: nur der Ersteller darf `transfers/<id>/` beschreiben, solange der Status `open` ist). |
| `revoke_transfer(id)` | Verkäufer-App | `open` → `revoked`. |
| `accept_transfer(code, buyer_profile)` | Käufer-App | Sperrt die Zeile (`for update`), prüft Status, Ablauf und „nicht der eigene Bestand“. Setzt `accepted` und speichert `buyer_profile`, falls der Käufer der Weitergabe zugestimmt hat (B-38c, sonst `null`). Ab dann erlaubt Storage-RLS dem Käufer, das Paket zu lesen. Die App lädt es und importiert lokal (B-39a). |
| `list_my_transfers()` | Verkäufer-App | Offene und angenommene Übergaben, inkl. `seller_ack_at` und `buyer_profile`. |
| `ack_transfer(id)` | Verkäufer-App | Setzt `seller_ack_at`, nachdem die App den Vogel auf „verkauft“ gesetzt hat (B-38a). |
| `check_rate_limit(key, max, window)` | intern | B-64 |
| `workspace_usage(workspace_id)` | intern + App | Aktive Vögel (B-07, B-28: Besitzer ist der Kontakt mit `is_app_user`, nicht verstorben, nicht verkauft, nicht extern), Bilder pro Vogel |

## Trigger (SQL)

- `set_updated_at` auf allen fachlichen Tabellen.
- `enforce_bird_quota` auf `birds`: Setzt nach Insert/Update
  `over_limit_since` bzw. setzt es zurück. Die Pause selbst setzt der tägliche
  Job (14 Tage Kulanz, B-08).
  Stand 14.12.2026 (Paket 4.4): Job `pause_over_limit` täglich um 02:41 UTC.
  Ein pausierter Bestand nimmt einen Push nur an, wenn er danach wieder im
  Limit liegt: Verkaufen oder Entfernen hebt die Pause sofort auf, andere
  Änderungen werden zurückgerollt. Ziehen (`sync_pull`) geht weiter. Ein
  Tarifwechsel prüft das Limit sofort neu (Trigger `plan_changed`).
  `get_my_workspace` liefert zusätzlich `grace_ends_at`.
- `enforce_image_quota` auf `bird_images`: Lehnt Bilder über dem Bild-Limit ab
  (B-21, zweite Sicherung zu B-23). **Noch nicht gebaut:** Ein Fehler in
  `sync_push` würde den ganzen Push abbrechen und die Outbox blockieren;
  stilles Verwerfen ließe Gerät und Server auseinanderlaufen. Vorgeschlagen
  (Paket 4.3): Die Datensätze der Fotos synchronisieren immer, die App lädt
  nur die Dateien innerhalb des Limits hoch (B-23); der Server lehnt nicht
  ab.
- `on_auth_user_created` auf `auth.users`: Legt `profiles` an.

## Zeitpläne (`pg_cron`, B-65)

| Job | Wann | Wie |
|---|---|---|
| Übergaben ablaufen lassen | stündlich | SQL: `open` + abgelaufen → `expired`, Pfade unter `transfers/<id>/` kommen in `storage_cleanup` |
| Kulanz/Pause | täglich | SQL: `over_limit_since` älter als 14 Tage → `sync_paused = true` |
| Abo-Ende | täglich | SQL: `plan_expires_at` überschritten → `plan = free`, `deletion_due_at = +12 Monate` |
| Lösch-Erinnerungen | täglich | SQL wählt Bestände 30/7 Tage vor `deletion_due_at`, `pg_net` ruft `send-mail` auf |
| Bestände löschen | täglich | SQL löscht fachliche Daten fälliger Bestände. Bilder kommen in `storage_cleanup`. |
| Verwaiste Bilder | wöchentlich | SQL findet Hashes ohne `bird_images`-Verweis → `storage_cleanup` |
| Rate-Limit-Tabelle leeren | täglich | SQL |
| Speicher aufräumen | stündlich | `pg_net` ruft `storage-cleanup` auf. Storage-Objekte werden über die Storage-API gelöscht, nicht per SQL. |

Stand 14.12.2026 (Paket 4.7): Alle Jobs sind als SQL-Funktionen umgesetzt
und eingeplant, außer dem Versand der Mails. Lösch-Erinnerungen landen in der
Tabelle `mail_outbox` (je Bestand, Art und Löschtermin nur einmal); `send-mail`
kommt mit dem Mail-Anbieter. Ein erneuter Kauf hebt den Löschtermin auf.
Papierkorb-Einträge älter als 90 Tage löscht `purge_old_deletions`. Der
Aufruf von `storage-cleanup` braucht die Vault-Secrets `project_url` und
`service_role_key`.

**Gelöschter Bestand und lange offline (umgesetzt, vorgeschlagen):**

- `purge_old_deletions` merkt sich je Bestand die höchste entfernte
  Änderungsnummer (`purged_seq`). Hat ein Abruf vor ihr begonnen, antwortet
  `sync_pull` mit HTTP 409 „resync required“. Der neue optionale Parameter
  `since` trägt den Startpunkt über alle Seiten eines Abrufs, damit ein neues
  Gerät, das bei 0 beginnt, nicht fälschlich neu laden muss (B-62).
- Die App lädt dann eigene Änderungen hoch, stoppt den Sync und bietet in der
  Sync-Zeile „Neu laden“ an: Backup, dann Übernahme des Server-Bestands wie
  bei einem weiteren Gerät (B-17).
- Ist der Bestand auf dem Server gelöscht (403 „not a member“), trennt die
  App die lokalen Daten vom Konto wie „Daten behalten“ (B-18) und sagt das in
  der Sync-Zeile. Mit „Einschalten“ lassen sie sich wieder hochladen.

## Edge Functions (TypeScript)

Jede Funktion ist klein (Richtwert < 150 Zeilen) und nutzt `_shared/`.

| Funktion | Auth | Aufgabe |
|---|---|---|
| `transfer-public` | öffentlich, Rate-Limit über `check_rate_limit` | `GET ?code=…&action=preview`: liefert `preview` + signierte URL fürs Vorschaubild. `action=download`: liefert eine signierte URL für die `.bbpass.zip` und setzt den Status auf `accepted` (`file`, B-35). Wird von der Webseite (`/t/<code>`) genutzt. |
| `revenuecat-webhook` | geheimer `Authorization`-Header | Prüft das Geheimnis, schreibt `subscription_events` (doppelte Event-IDs ohne Wirkung) und setzt `plan`/`plan_expires_at` am Bestand des Nutzers. |
| `account-delete` | Nutzer-JWT | Löscht Storage-Objekte des Bestands, fachliche Daten, Übergaben, Geräte und Profil, dann den Auth-Nutzer über die Admin-API. Die Antwort enthält den Hinweis, ein Store-Abo im Store zu kündigen. |
| `send-mail` | nur intern (Secret-Header, aufgerufen von `pg_net`) | Rendert die Vorlage in `profiles.locale` und versendet über die API des Mail-Anbieters. |
| `storage-cleanup` | nur intern (Secret-Header, aufgerufen von `pg_net`) | Löscht die Pfade aus `storage_cleanup` über die Storage-API, in Blöcken. |
| `push-dispatch` | intern, Phase 6 | FCM |

**Stand `revenuecat-webhook` (Paket 4.5, Server-Teil):** Umgesetzt mit
`apply_subscription_event` und der Tabelle `user_plans`. Ein Kauf gehört dem
Nutzer, nicht einem Bestand: Wer vor dem Verknüpfen kauft, bekommt den Plan,
sobald sein Bestand angelegt wird. Ereignisse, die älter sind als das zuletzt
angewendete, bleiben ohne Wirkung, weil RevenueCat keine Reihenfolge
garantiert. `PRODUCT_CHANGE` und `TRANSFER` werden nur protokolliert; der
Plan folgt mit der nächsten Verlängerung. Sandbox-Käufe ändern den Plan nur,
wo `REVENUECAT_APPLY_SANDBOX=true` gesetzt ist. Die App-Seite (Paywall,
Käufe wiederherstellen) folgt mit den RevenueCat-Zugängen (vorgeschlagen).

**Nicht als Edge Function (bewusst):**

- **Datenexport:** Die App erstellt ihn selbst, das Backup-Bundle gibt es schon.
  Im Web wird er heruntergeladen.
- **Übergabe annehmen:** Läuft über RPC und den Import in der App.
- **Kontingent:** Läuft über Trigger.

**Region:** Die App ruft Funktionen mit `region: eu-…` auf (Region aus der
aktuellen Supabase-Liste, passend zur Datenbank). Für den RevenueCat-Webhook
wird in Phase 0 geprüft, ob sich ein Region-Header setzen lässt. Sonst läuft
er in der nächstgelegenen Region. Er speichert dort nichts.

## Zugriffsregeln (RLS)

Alle Tabellen haben RLS aktiviert. `is_member(ws uuid)` prüft
`workspace_members` für `auth.uid()`.

| Tabelle | Lesen | Schreiben |
|---|---|---|
| fachliche Tabellen | `is_member(workspace_id)` | `is_member(workspace_id)` und nicht `sync_paused` |
| `workspaces` | Mitglieder | nur RPC/Trigger/Webhook |
| `workspace_members` | eigene Zeilen | nur RPC |
| `profiles`, `devices` | eigene | eigene |
| `transfers` | Ersteller, Annehmender | nur RPC |
| `plan_limits`, `app_config` | angemeldete Nutzer | nur Migrationen |
| `subscription_events`, `rate_limits`, `storage_cleanup` | niemand | nur Server |

pgTAP-Tests mit zwei Testnutzern prüfen jede Regel. Kein Nutzer darf Daten
eines fremden Bestands sehen oder ändern.

## Storage

| Bucket | Pfad | Zugriff |
|---|---|---|
| `bird-images` (privat) | `<workspace_id>/<sha256>.jpg`, `<workspace_id>/thumbs/<sha256>.jpg` | `is_member(erstes Pfadsegment)`, max. 2 MB, nur `image/jpeg` |
| `transfers` (privat) | `<transfer_id>/package.bbpass.zip`, `<transfer_id>/preview.jpg` | Schreiben: Ersteller, solange `open`. Lesen: Ersteller und Annehmender nach `accept_transfer`. Ohne Konto nur über signierte URLs aus `transfer-public`. |

Stand 14.12.2026 (Paket 4.3): `bird-images` umgesetzt. Hochladen und Lesen
nur für Mitglieder des Bestands und nur unter den beiden Pfadformen. Ein
wöchentlicher Job (`queue_orphaned_bird_images`) setzt Dateien, auf die seit
über 30 Tagen kein Foto des Bestands mehr zeigt, auf die Aufräumliste; die
Edge Function `storage-cleanup` (nur mit Service-Role-Schlüssel) löscht sie
in Paketen. Ihr Zeitplan kommt mit dem Server-Deploy (3.11). Das Limit pro
Vogel (B-23) prüft die App vor dem Hochladen; der Server lehnt nicht ab,
damit ein Gerät nicht im Sync hängen bleibt.

## Authentifizierung (B-12)

| Methode | iOS/Android | Web |
|---|---|---|
| E-Mail + Passwort | Supabase Auth, Bestätigung per Mail, „Passwort vergessen“ | gleich |
| Apple | native Anmeldung (`sign_in_with_apple`) → `signInWithIdToken` | OAuth-Weiterleitung |
| Google | native Anmeldung (`google_sign_in`) → `signInWithIdToken` | OAuth-Weiterleitung |

- Weiterleitungen: `https://app.<domain>/auth/callback`, Universal/App Links
  für Mail-Bestätigung und Passwort-Reset.
- Gleiche E-Mail bei mehreren Anbietern wird verknüpft (Identity Linking).
- Auth-Mails über eigenen SMTP mit EU-Sitz (B-54), Vorlagen in 6 Sprachen.
- Passwort mindestens 10 Zeichen, Prüfung gegen geleakte Passwörter.

## Sync-Dienst

Eigener Sync (B-15a): `sync_push` und `sync_pull` als RPC-Funktionen in SQL
(Kapitel 03). Damit braucht auch der Sync keinen Zusatzdienst.

- `sync_push` prüft Mitgliedschaft und Kontingent (Pause, B-08), übernimmt pro
  Feld nur neuere Zeitstempel und setzt `server_seq`.
- `sync_pull(cursor)` liefert alle Zeilen des Bestands mit `server_seq >
  cursor` in Blöcken, inklusive Löschmarkierungen.
- Abgelehnte Änderungen (Limit, Pause) zeigt die App an; sie bleiben lokal und
  werden erst nach Upgrade oder unter dem Limit erneut gesendet.
- **Reserve:** PowerSync, nur falls Gate G1 scheitert.

## Server-Schnittstellen in Dart

- `supabase gen types` erzeugt keine Dart-Typen. Ein- und Ausgaben jeder RPC und
  Edge Function bekommen deshalb freezed-Klassen in
  `lib/services/server/contracts/`.
- Integrationstests gegen die lokale Supabase-Instanz sichern ab, dass Dart und
  SQL/TypeScript zusammenpassen.
- Versionierung (B-62): Neue optionale Parameter und neue Felder in Antworten
  sind erlaubt. Alles, was alte Apps brechen würde, bekommt einen neuen Namen
  (`…_v2`). Der alte bleibt, bis die Mindestversion angehoben ist.

## Support und Administration (B-59)

- Supabase-Dashboard für Nutzer, Tabellen und Logs. RevenueCat-Dashboard für
  Abos, Erstattungen und Gratis-Abos (Promotional Entitlement).
- `supabase/admin/*.sql` mit dokumentierten Abfragen, zum Beispiel:
  - Nutzer nach E-Mail finden: Bestand, Plan, Nutzung, letzte Geräte
  - Warum ist der Sync pausiert?
  - Offene Übergaben eines Nutzers
  - Plan manuell setzen (nur als Ausnahme, sonst über RevenueCat)
  - `fremdbesitz.sql` (B-28): Bestände mit auffällig vielen lebenden Vögeln
    bei fremden Besitzern, die trotzdem Bruten oder Gesundheitseinträge
    bekommen. Nur lesend, keine Sperre; monatlich ansehen.
- Jede schreibende Admin-Abfrage steht in einer Transaktion und hat einen
  Kommentar „wann verwenden“.

## CI/CD für den Server

Die Teststrategie für alle Ebenen steht in
[09 Tests und Qualität](09-tests-und-qualitaet.md).


- **Pull Request:**
  - `supabase start` in GitHub Actions (Docker), dann Migrationen auf einer
    frischen Instanz anwenden
  - `supabase db lint`
  - pgTAP-Tests
  - Deno-Tests der Funktionen
  - Schema-Vergleich Drift ↔ Postgres (B-60)
  - Check der Sync-Regeln
- **Merge auf `main`:** `supabase db push` + `supabase functions deploy` nach
  `dev`.
- **Release-Tag:** dasselbe nach `prod`, mit manueller Freigabe (GitHub
  Environments).
