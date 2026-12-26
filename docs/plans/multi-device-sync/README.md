# Plan: Mehrgeräte-Nutzung, Server-Sync und Web

Stand: 12.12.2026 · Status: abgestimmter Entwurf. Alle Beschlüsse stehen im
[Beschlussprotokoll](beschluesse.md).

## Ziel

Birdbreeder bleibt eine vollwertige, kostenlose App, die ohne Konto lokal auf
einem Gerät läuft. Zusätzlich kann man ein Konto anlegen und so:

- Vögel an andere Züchter übergeben (kostenlos),
- einen kleinen Bestand gratis auf mehreren Geräten nutzen (bis 10 aktive
  Vögel),
- mit einem Abo den ganzen Bestand auf Smartphone, Tablet und im Browser nutzen,
  dazu Server-Backup und später Push-Erinnerungen.

### Nicht-Ziele (vorerst)

- Mehrere Personen bearbeiten denselben Bestand. Das Datenmodell hält diese
  Möglichkeit aber offen (B-19).
- Eigener Serverbetrieb (B-10).
- Fachlogik auf dem Server. Genetik, Ahnentafel und Statistiken bleiben auf dem
  Gerät, damit sie offline funktionieren.
- Lokale Nutzung im Browser ohne Konto (B-42).

## Kapitel

| Kapitel | Inhalt |
|---|---|
| [01 Produkt und Preise](01-produkt-und-preise.md) | Stufen, Kontingente, Grenzen, Kündigung, Bezahlwege |
| [02 Übergabe](02-uebergabe.md) | Vogelpass, Übergabe per Link/QR, Inhalt, Abläufe |
| [03 Datenmodell und Sync](03-datenmodell-und-sync.md) | Tabellen, IDs, Bestand, Sync-Abläufe, Konflikte, Gate G1 |
| [04 Server](04-server.md) | Supabase-Schema, Zugriffsregeln, Server-Funktionen, Speicher, Auth, Umgebungen |
| [05 App](05-app.md) | Neue Module, Pakete, Bildschirme, Migration |
| [06 Web](06-web.md) | Webseite, Web-App, Hosting, Deep Links |
| [07 Betrieb und Recht](07-betrieb-und-recht.md) | Gewerbe, Datenschutz, Store-Regeln, Überwachung, Backups, Kosten |
| [08 Roadmap](08-roadmap.md) | Phasen, Arbeitspakete, Gates, Releases, Risiken |
| [09 Tests und Qualität](09-tests-und-qualitaet.md) | Testebenen, Sync-Konvergenz-Test, CI, Release-Checkliste |
| [10 Web-Betrieb](10-web-betrieb.md) | Umgebungen, Releases, Updates, Tabs, Rollback, Sicherheit, DNS |
| [11 Kostenmodell](11-kostenmodell.md) | Supabase-Verbrauch und Kosten für 1.000 und 10.000 Konten |
| [12 Angaben für die Rechtstexte](12-datenschutz-angaben.md) | Welche Daten, Dienste und Fristen in Datenschutzerklärung und AGB gehören |
| [13 Datenschutz-Angaben in den Stores](13-store-datenschutz.md) | Was in App Store Connect und Play Console einzutragen ist |
| [Beschlussprotokoll](beschluesse.md) | Alle Entscheidungen mit Status |
| [To-dos für dich](todo.md) | Aufgaben, die nur der Inhaber erledigen kann (Einstellungen, Recht, DNS) |

## Zielbild

```
┌──────── App (iOS / Android / Tablet / Web) ─────────┐
│ UI ─ Cubits ─ Repositories (reaktiv) ─ lokale SQLite│
│                                         │           │
│                       Sync-Modul (Konto + Kontingent)│
│ Supabase SDK (Auth, Funktionen) · RevenueCat SDK     │
└──────────────┬──────────────────────┬───────────────┘
               │                      │
     Eigener Sync (RPC        Supabase Cloud (EU)
     sync_push/sync_pull)       ├ Postgres + Zugriffsregeln pro Bestand
               │                ├ SQL: RLS, Trigger, RPC, pg_cron
               │                ├ Auth: E-Mail, Apple, Google
               └──────────────► ├ Storage: Bilder, Übergabe-Pakete
                                └ Edge Functions (TypeScript, klein):
                                  öffentl. Übergabe, Webhook, Mails,
                                  Konto löschen, Speicher aufräumen
RevenueCat ◄─ App Store / Play Store / Paddle (Web)  ──Webhook──► Supabase
Cloudflare Pages: <domain> (Webseite, Übergabe-Vorschau) · app.<domain>
```

## Leitgedanken

1. **Ein Codepfad.** Die App liest immer aus der lokalen Datenbank. Lokal-only
   heißt einfach: kein Sync.
2. **Nie Daten verlieren.** Vor jedem riskanten Schritt (Konto verknüpfen,
   anderen Bestand übernehmen, Migration) wird automatisch ein Backup erstellt.
   Abo-Ende oder Kontingent-Überschreitung stoppen nur den Sync, niemals die
   lokale Arbeit.
3. **Der Server prüft verbindlich, die App zeigt freundlich an.** Kontingente
   und Rechte werden auf dem Server durchgesetzt. Die App zeigt sie vorher an.
4. **Ein Format für Übergaben.** Vogelpass-Datei und Übergabe per Link nutzen
   dasselbe Datenpaket.
5. **Dünner Server.** Die Fachlogik ist in Dart in der App. Supabase prüft und
   speichert (SQL) und spricht über wenige kleine Edge Functions mit der
   Außenwelt. Es gibt keinen zusätzlichen Dienst (B-61).
6. **Erst absichern, wo es unsicher ist.** Der eigene Sync (B-15a) wird in
   Phase 0 als Prototyp gebaut und muss den Konvergenz-Test bestehen (Gate G1),
   bevor das Datenmodell umgebaut wird.
