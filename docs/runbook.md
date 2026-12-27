# Runbook für den Server-Betrieb

Kurze Anleitungen für Störungen und wiederkehrende Handgriffe (Paket 4.8,
Kapitel 07 des Plans). Alle SQL-Befehle laufen im SQL-Editor des
Supabase-Dashboards des betroffenen Projekts (`birdbreeder-dev` oder
`prod`).

## Alarme

Der Workflow *Health check* läuft alle sechs Stunden und lässt sich unter
*Actions → Health check → Run workflow* auch von Hand starten. Er prüft:

- die Edge Function `health` jedes Supabase-Projekts, dessen URL als
  Variable eingetragen ist (`SUPABASE_URL`, `SUPABASE_URL_PROD`),
- die Webseite (`WEBSITE_URL`) und die Web-App (`WEB_APP_URL`).

Ein fehlgeschlagener Lauf ist der Alarm. GitHub schickt eine Mail an die
Person, die den Zeitplan zuletzt geändert hat. Die Zusammenfassung des
Laufs zeigt, welches Ziel nicht geantwortet hat und welche Prüfung nicht in
Ordnung ist.

Hinweise:

- GitHub schaltet Zeitpläne in öffentlichen Repositories nach 60 Tagen ohne
  Commit ab. Dann kommt eine Mail, und der Workflow muss unter *Actions*
  wieder eingeschaltet werden.
- Die Funktion ist öffentlich und zeigt nur Zählwerte und Größen. Den
  aktuellen Stand sieht man jederzeit unter
  `https://<projekt>.supabase.co/functions/v1/health`.

### Die Prüfungen

| Prüfung | Bedeutung | Was tun |
|---|---|---|
| `failed_jobs` | Ein Zeitplan (pg_cron) ist in den letzten sechs Stunden fehlgeschlagen. | Fehler ansehen (siehe unten), Ursache beheben. Die meisten Zeitpläne laufen beim nächsten Termin erneut. |
| `storage_cleanup_backlog` | Dateien warten seit über einem Tag darauf, aus dem Speicher gelöscht zu werden. | Prüfen, ob die Vault-Secrets `project_url` und `service_role_key` gesetzt sind (siehe unten). Danach die Logs der Funktion `storage-cleanup` ansehen. |
| `mail_backlog` | In `mail_outbox` liegt seit über einem Tag ein Eintrag. | Sollte nicht vorkommen: Seit B-97 schreibt nichts mehr in diese Tabelle. Herkunft des Eintrags klären, dann löschen. Die Konto-Mails (Bestätigung, Passwort) laufen nicht darüber, sondern über Supabase Auth und Brevo. Kommen sie nicht an: `supabase/README.md`, „Account mails“; der SMTP-Schlüssel von Brevo läuft nach 90 Tagen ohne Mail ab. |
| `database_bytes` | Die Datenbank hat 80 % der Größe erreicht, die der Plan erlaubt. | Plan wechseln oder aufräumen. Nach einem Planwechsel die Grenze anpassen (siehe unten). |
| `storage_bytes` | Der Dateispeicher hat 80 % der erlaubten Größe erreicht. | Wie bei `database_bytes`. |
| Status `503` ohne Bericht | Die Funktion erreicht die Datenbank nicht, oder sie ist nicht ausgeliefert. | Abschnitt „Supabase nicht erreichbar“. |
| Webseite oder Web-App nicht `200` | Cloudflare Pages liefert die Seite nicht aus. | Status von Cloudflare prüfen, letzten Deploy in *Actions* ansehen. |

Fehlgeschlagene Zeitpläne ansehen:

```sql
select j.jobname, d.start_time, d.return_message
from cron.job_run_details d join cron.job j using (jobid)
where d.status = 'failed'
order by d.start_time desc
limit 20;
```

Vault-Secrets für `storage-cleanup` setzen (einmal pro Projekt, mit dem
Schlüssel `service_role` aus *Project Settings → API Keys → Legacy API
Keys*, er beginnt mit `eyJ`):

```sql
select vault.create_secret('https://<ref>.supabase.co', 'project_url');
select vault.create_secret('<service-role-schlüssel>', 'service_role_key');
```

Danach die Abfrage mit dem Schlüssel im SQL-Editor löschen. Zum Prüfen den
Job einmal von Hand starten:

```sql
select net.http_post(
  url := (select decrypted_secret from vault.decrypted_secrets
    where name = 'project_url') || '/functions/v1/storage-cleanup',
  headers := jsonb_build_object('Authorization', 'Bearer ' ||
    (select decrypted_secret from vault.decrypted_secrets
      where name = 'service_role_key')),
  timeout_milliseconds := 60000);
```

Ein paar Sekunden später steht hier `200` und `"failed":0`. Bei `401` ist
der falsche Schlüssel gespeichert.

```sql
select id, status_code, content, error_msg
from net._http_response order by created desc limit 1;
```

Grenzen nach einem Planwechsel anpassen, hier für den Pro-Plan:

```sql
update public.app_config
set value = '{"database_bytes": 8589934592, "storage_bytes": 107374182400, "warn_ratio": 0.8}'
where key = 'health_limits';
```

Nicht abgedeckt sind Fehlerspitzen in App und Funktionen sowie
fehlgeschlagene RevenueCat-Webhooks. Dafür kommt Sentry (Paket 3.9). Bis
dahin: *Edge Functions → Logs* im Dashboard.

## Supabase nicht erreichbar

1. Statusseite prüfen: <https://status.supabase.com>.
2. Im Dashboard nachsehen, ob das Projekt pausiert ist. Projekte im
   Free-Plan pausieren nach einer Woche ohne Zugriffe. Der Health check
   ruft die Projekte regelmäßig auf und verhindert das in der Regel. Ein
   pausiertes Projekt startet man im Dashboard mit *Restore project*.
3. Die App bleibt nutzbar: Sie arbeitet lokal weiter, zeigt „Server nicht
   erreichbar, neuer Versuch um …“ und gleicht ab, sobald der Server wieder
   da ist. Es ist nichts weiter zu tun.

## Sync-Fehler bei einzelnen Nutzern

1. Die Nutzerin oder den Nutzer nach dem Sync-Status in *Mehr → Konto*
   fragen, außerdem nach App-Version und Plattform.
2. „Diese App-Version wird nicht mehr unterstützt“: Die App liegt unter der
   Mindestversion. Abhilfe ist ein Update aus dem Store, im Web ein
   Neuladen der Seite (siehe „Mindestversion anheben“).
3. „Pausiert: zu viele aktive Vögel für deinen Tarif“: Der Bestand liegt
   über dem Limit des Plans. Plan prüfen und bei Bedarf von Hand vergeben
   (siehe unten).
4. „Bitte melde dich erneut an“: Die Sitzung ist abgelaufen, zum Beispiel
   nach einer Passwortänderung. Neu anmelden genügt.
5. „Dieses Gerät war zu lange offline“: Das Gerät muss den Bestand neu
   laden. Die App legt vorher selbst ein Backup an.
6. Sonst unter *Logs → Postgres* im Dashboard nach Fehlern zum Zeitpunkt
   des Problems suchen. Der Sync läuft über die Datenbankfunktionen
   `sync_push` und `sync_pull`.

## Webhook-Ausfall (RevenueCat)

Kommt ein Kauf nicht an, steht in `subscription_events` kein Eintrag dazu.

1. In RevenueCat unter *Integrations → Webhooks* die letzten Zustellungen
   und ihre Antworten ansehen.
2. Antwort `401`: Das Secret `REVENUECAT_WEBHOOK_SECRET` passt nicht zum
   Eintrag in RevenueCat. Beide neu setzen (siehe „Schlüssel austauschen“).
3. Andere Fehler: Logs der Funktion `revenuecat-webhook` ansehen. RevenueCat
   wiederholt fehlgeschlagene Zustellungen eine Zeit lang von selbst.
4. Bis das behoben ist, den Plan von Hand vergeben, damit die Person nicht
   wartet.

## Häufige Handgriffe

Plan von Hand vergeben, zum Beispiel für Tests oder als Kulanz:

```sql
select public.grant_plan('person@example.com', 'sync_m', now() + interval '3 months');
```

Mindestversion anheben, z. B. nach einer Änderung, die alte Apps nicht
verstehen (B-62). Danach brauchen ältere Apps ein Update, bevor sie wieder
synchronisieren:

```sql
insert into public.app_config (key, value)
values ('min_version', '{"android": "1.20.0", "ios": "1.20.0", "web": "1.20.0"}')
on conflict (key) do update set value = excluded.value;
```

## Wiederherstellung

- Jede Nacht sichert *Server backup* die Daten von `dev` verschlüsselt in
  den Hetzner-Speicher, 30 Stände bleiben. Für `prod` startet man ihn von
  Hand. Im Free-Plan gibt es keine Backups durch Supabase; mit dem Pro-Plan
  kommen die unter *Database → Backups* dazu.
- **Im Ernstfall:** Die Schritte stehen in
  [supabase/README.md](../supabase/README.md) unter „Backups“. Sie laufen
  auf dem eigenen Rechner, weil nur dort der private Schlüssel liegt.
- **Üben, einmal pro Quartal (B-57):** *Actions → Restore test → Run
  workflow*. Der Lauf sichert `dev`, spielt das Backup zurück und
  vergleicht alle Tabellen und Dateien. Solange er läuft, `dev` nicht
  benutzen: Änderungen dazwischen gehen verloren. Er nutzt einen
  Wegwerf-Schlüssel; dass der echte passt, prüft man, indem man ein Backup
  auf dem eigenen Rechner entschlüsselt.

## Schlüssel austauschen

Nach einem Leck oder wenn jemand mit Zugriff ausscheidet. Nie einen
Schlüssel in ein Issue, einen Chat oder ins Repository schreiben.

| Schlüssel | Wo erneuern | Wo eintragen |
|---|---|---|
| Service-Role- bzw. Secret-Schlüssel | Supabase, *Project Settings → API Keys* | Vault-Secret `service_role_key` (siehe oben). Edge Functions bekommen ihn automatisch. |
| Publishable-Schlüssel | Supabase, *Project Settings → API Keys* | GitHub-Variable `SUPABASE_PUBLISHABLE_KEY` bzw. `…_PROD`, Codemagic. Danach Web und Apps neu ausliefern. Alte Apps behalten ihn, deshalb den alten erst abschalten, wenn die neue Version verbreitet ist. |
| Datenbank-Passwort | Supabase, *Project Settings → Database* | GitHub-Secret `SUPABASE_DB_PASSWORD` bzw. `…_PROD` |
| Supabase Access Token | supabase.com, *Account → Access Tokens* | GitHub-Secret `SUPABASE_ACCESS_TOKEN` |
| RevenueCat-Webhook-Secret | selbst erzeugen | RevenueCat (*Webhooks*) und Supabase (*Edge Functions → Secrets*, `REVENUECAT_WEBHOOK_SECRET`) |
| Cloudflare API Token | Cloudflare, *My Profile → API Tokens* | GitHub-Secret `CLOUDFLARE_API_TOKEN` |

Nach dem Austausch einen Lauf von *Deploy server* und *Health check* von
Hand starten.
