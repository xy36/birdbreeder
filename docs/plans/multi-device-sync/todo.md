# To-dos für dich (Inhaber des Repositorys)

Aufgaben, die nur du erledigen kannst. Stand: 12.12.2026. Erledigtes abhaken
(`- [x]`). Jede Aufgabe gibt es auch als GitHub-Issue mit dem Label
[`inhaber`](https://github.com/xy36/birdbreeder/issues?q=label%3Ainhaber)
(xy36/birdbreeder#68 bis xy36/birdbreeder#75).

## Sofort

- [ ] **Schlüssel widerrufen:** Den Google-API-Schlüssel, der als
  `ARB_TRANSLATE_API_KEY` in `config.env` stand, bei Google löschen. Er bleibt
  in der öffentlichen Git-Historie sichtbar. Ein neuer ist nicht nötig, nichts
  benutzt ihn.
- [x] `config.env` ist aus dem Repository entfernt und steht in `.gitignore`.
- [ ] **Secret Scanning und Push Protection** einschalten: GitHub → Settings →
  Code security.
- [ ] **Branch-Schutz für `main`:** GitHub → Settings → Branches → Regel für
  `main`, Pflicht-Check „Analyze and test“, Merge nur über Pull Request.

## Aufräumen

- [ ] Branch `ci/github-actions-tests` löschen (gemergt in xy36/birdbreeder#66).
- [ ] Branch `claude/funny-mayer-1a8shk` löschen (alter Name des Plan-Branches,
  gleicher Stand wie `docs/multi-device-plan`).

## Vor Phase 3 (erste Server-Daten)

- [ ] **DNS (B-80):** Domain bei Cloudflare (Free) hinzufügen, bei checkdomain
  die externen Nameserver eintragen (vorher DNSSEC dort abschalten, falls
  aktiv). Schritte in [10 Web-Betrieb](10-web-betrieb.md#dns-und-domain-b-80).
- [ ] **Rechtstexte:** Impressum, Datenschutzerklärung, AGB (Rechtstext-Dienst
  auswählen, Kapitel 07).

## Vor Phase 4 (Abo-Start, Gate G2)

- [ ] **Gewerbe anmelden**, steuerliche Einordnung klären (Kleinunternehmer?),
  ggf. mit Steuerberatung (B-52).

## Bei Gelegenheit

- [ ] Den Nutzer mit **v1.13.0** fragen, ob er ein Backup als Testdaten zur
  Verfügung stellt (wird vor dem Einchecken anonymisiert, B-19a). Nicht mehr
  nötig für Paket 1.11, das mit Backups aus dem Original-Code von v1.13 und
  v1.18 abgesichert ist; ein echtes Backup würde zusätzlich Sonderfälle aus
  der Praxis abdecken.
