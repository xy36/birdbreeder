# To-dos für dich (Inhaber des Repositorys)

Aufgaben, die nur du erledigen kannst. Stand: 23.12.2026. Erledigtes abhaken
(`- [x]`). Jede Aufgabe gibt es auch als GitHub-Issue mit dem Label
[`inhaber`](https://github.com/xy36/birdbreeder/issues?q=label%3Ainhaber)
(xy36/birdbreeder#68 bis xy36/birdbreeder#75).

## Sofort

- [x] **Schlüssel widerrufen:** Den Google-API-Schlüssel, der als
  `ARB_TRANSLATE_API_KEY` in `config.env` stand, bei Google löschen. Er bleibt
  in der öffentlichen Git-Historie sichtbar. Ein neuer ist nicht nötig, nichts
  benutzt ihn.
- [x] `config.env` ist aus dem Repository entfernt und steht in `.gitignore`.
- [x] **Secret Scanning und Push Protection** einschalten: GitHub → Settings →
  Code security.
- [x] **Branch-Schutz für `main`:** GitHub → Settings → Branches → Regel für
  `main`, Pflicht-Check „Analyze and test“, Merge nur über Pull Request.

## Aufräumen

- [ ] Branch `ci/github-actions-tests` löschen (gemergt in xy36/birdbreeder#66).
- [ ] Branch `claude/funny-mayer-1a8shk` löschen (alter Name des Plan-Branches,
  gleicher Stand wie `docs/multi-device-plan`).

## Vor Phase 3 (erste Server-Daten)

- [x] **DNS (B-80):** Domain bei Cloudflare (Free) hinzufügen, bei checkdomain
  die externen Nameserver eintragen (vorher DNSSEC dort abschalten, falls
  aktiv). Schritte in [10 Web-Betrieb](10-web-betrieb.md#dns-und-domain-b-80).
- [ ] **Rechtstexte:** am 30.12.2026 zurückgestellt, bis `prod` wirklich
  kommt. Fertig sein müssen Impressum, Datenschutzerklärung und die Verträge
  zur Auftragsverarbeitung, bevor andere Züchter ein Konto anlegen. Angaben
  zum Ausfüllen: [Kapitel 12](12-datenschutz-angaben.md). Vorschlag: zuerst
  ein kostenloser Generator, AGB und Widerruf erst zum Abo-Start.

## Vor Phase 4 (Abo-Start, Gate G2)

- [ ] **Gewerbe anmelden**, steuerliche Einordnung klären (Kleinunternehmer?),
  ggf. mit Steuerberatung (B-52).

## Bei Gelegenheit

- [x] Backup des bestehenden Nutzers als Testdaten (B-19a): am 22.12.2026
  lokal geprüft, nichts eingecheckt. Update, Hochladen und ein zweites Gerät
  ohne Verlust. Das Backup hat Schema 6, stammt also aus v1.15, nicht v1.13.
- [ ] **Den bestehenden Nutzer freischalten** (B-99), sobald er in der neuen
  Version ein Konto hat: im SQL-Editor von `prod`
  `select public.grant_plan('<seine E-Mail>', 'internal');`. Ohne das kann er
  keinen Vogel mehr anlegen, sein Bestand liegt über dem Gratis-Limit.
