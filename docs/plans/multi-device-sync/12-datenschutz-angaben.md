# 12 Angaben für die Rechtstexte

> Grundlage zum Ausfüllen eines Rechtstext-Dienstes, keine Rechtsberatung.
> Aus dem Code zusammengestellt, Stand 26.12.2026. Ändert sich, welche Daten
> die App verarbeitet oder welcher Dienst beteiligt ist, diese Seite
> anpassen.

## Kurzbeschreibung

Birdbreeder ist eine App für Vogelzüchter (Android, iOS, Browser). Nutzer
führen darin ihren Bestand: Vögel, Zuchtpaare, Bruten, Gesundheit, Kontakte
und Finanzen. Für die Nutzung braucht man ein Konto; die Daten werden auf dem
Gerät gespeichert und über einen Server in der EU zwischen den Geräten
abgeglichen. Nutzer können Vögel an andere Nutzer übergeben und einen Bestand
gemeinsam führen. Eine Demo läuft ohne Konto und nur auf dem Gerät.

## Welche Daten

| Zweck | Daten | Wie lange |
|---|---|---|
| Konto | E-Mail, Passwort (nur als Hash), Sprache; freiwillig Name und Züchternummer (für Kontakt-Code und gemeinsame Bestände) | bis das Konto gelöscht wird |
| Anmeldung mit Google (freiwillig) | E-Mail, Name und Profilbild-Adresse aus dem Google-Konto | bis das Konto gelöscht wird |
| Sitzungen und Anmeldeprotokoll | IP-Adresse, Browser- bzw. Gerätekennung, Zeitpunkt; gespeichert von Supabase Auth | Sitzung bis zur Abmeldung; Protokoll nach den Vorgaben von Supabase |
| Bestand und Sync | Vögel, Fotos, Zucht, Gesundheit der Vögel, Käfige, Finanzen, Notizen | bis das Konto gelöscht wird; einzeln Gelöschtes 90 Tage |
| Kontakte des Züchters (Daten Dritter) | Name, Anschrift, Telefon, E-Mail, Webseite, Züchternummer, Foto | wie der Bestand |
| Übergabe | Paket des Vogels (Stammdaten, Herkunft, Gesundheit, Fotos, Ahnen mit Züchtername; Notizen und Preis nur auf Wunsch) | zurückgezogen oder abgelaufen (7 Tage): wird gelöscht; angenommen: derzeit bis das Konto des Verkäufers gelöscht wird |
| Übergabe, Vorschau | Ringnummer, Art, Foto; wer den Link kennt, sieht sie ohne Konto | öffentlich, solange die Übergabe offen ist |
| Übergabe, Eintrag | Vogel, Preis, Käufer und Verkäufer; Name und Züchternummer des Käufers, wenn er sie mitschickt | derzeit bis das Konto des Verkäufers gelöscht wird |
| Schutz vor Missbrauch | IP-Adresse bei Aufrufen der Übergabe-Vorschau, Konto-ID bei Codes und Übergaben | höchstens zwei Tage |
| App-Version | Version und Plattform bei jeder Anfrage, für Update-Hinweise | nicht im Konto gespeichert |
| Server-Backups | alle Server-Daten, verschlüsselt | 30 Stände, bei nächtlichen Backups also etwa 30 Tage |
| Mails | E-Mail-Adresse und Inhalt der Mails zum Konto (Bestätigung, neues Passwort, neue Adresse) | nach den Vorgaben des Mail-Anbieters |

Rechtsgrundlagen, die in Frage kommen: Vertrag (Art. 6 Abs. 1 lit. b DSGVO)
für Konto, Sync und Übergaben; berechtigtes Interesse (lit. f) für Schutz vor
Missbrauch, Protokolle und Backups; Einwilligung (lit. a) für das freiwillige
Weitergeben des Namens an den Verkäufer.

## Nur auf dem Gerät

- Die ganze Datenbank und alle Fotos liegen auch lokal, im Browser in dessen
  Speicher (IndexedDB bzw. Dateisystem des Browsers, Einstellungen und
  Sitzung in `localStorage`). Das ist technisch nötig; Cookies setzt die App
  keine.
- Erinnerungen plant das Gerät selbst, kein Push-Dienst.
- Kamera und Fotogalerie: nur wenn der Nutzer ein Foto hinzufügt oder einen
  QR-Code scannt. Kein Standort, kein Mikrofon, kein Zugriff auf das
  Adressbuch.
- Backups in iCloud Drive oder einem gewählten Ordner (Android): nur wenn der
  Nutzer sie einschaltet, in seinem eigenen Speicher.

**Keine Werbung, kein Tracking, keine Reichweitenmessung**, weder in der App
noch auf der Webseite. Schriften werden mitgeliefert und nicht von Google
geladen.

## Beteiligte Dienste

| Dienst | Wofür | Ort | Status |
|---|---|---|---|
| Supabase | Datenbank, Anmeldung, Dateien, Funktionen | Server in Frankfurt, Anbieter außerhalb der EU | im Einsatz |
| Cloudflare | Webseite, Web-App, DNS | weltweit, Anbieter USA | im Einsatz |
| Brevo | Mails zum Konto | EU | im Einsatz |
| Hetzner | verschlüsselte Backups | Deutschland | im Einsatz |
| GitHub | führt das nächtliche Backup aus, dabei kurz unverschlüsselt im Arbeitsspeicher und auf der Platte des Laufs | USA | im Einsatz |
| Google (Anmeldung) | nur wenn der Nutzer sie wählt | EU/USA | im Einsatz (Web) |
| Google ML Kit | QR-Codes scannen auf Android; das Bild bleibt auf dem Gerät, Google erhält Geräte- und Nutzungsdaten zur Diagnose | USA | im Einsatz |
| Apple und Google Play | Verteilung der Apps, später Käufe | EU/USA | im Einsatz |
| Apple (Anmeldung), RevenueCat, Paddle, Sentry, Google FCM | Login, Abos, Bezahlung, Fehlerberichte, Push | siehe [Kapitel 07](07-betrieb-und-recht.md) | geplant, erst bei Einsatz aufnehmen |

## Rechte der Nutzer

- **Löschen:** in der App unter *Konto*. Das entfernt Konto, Bestand und
  Fotos vom Server sofort; aus den Backups fallen sie nach etwa 30 Tagen.
- **Mitnehmen:** Backup-Datei, CSV und PDF erstellt die App selbst.
- **Berichtigen:** direkt in der App.
- **Auskunft und alles Weitere:** per Mail an die Adresse im Impressum.

## Für die AGB

- Vertragspartner, Leistung (App, Sync, Übergaben), Registrierung, Mindestalter.
- Gratis-Stufe mit 10 aktiven Vögeln; über dem Limit bleiben alle Daten
  nutzbar, nur neue Vögel sind gesperrt (B-97).
- Der Nutzer ist für die Daten seiner Kontakte verantwortlich.
- Übergaben und Verkäufe finden zwischen den Züchtern statt; Birdbreeder ist
  nicht Vertragspartner und vermittelt keine Zahlung.
- Keine Garantie für Verfügbarkeit in der Gratis-Stufe, Haftung, Kündigung,
  Änderungen, Einstellung des Dienstes mit Frist zum Export.
- Preise, Laufzeit, Verlängerung und Widerruf kommen mit den Abos dazu (G2).

## Vor dem Start zu klären

- [ ] Verträge zur Auftragsverarbeitung mit Supabase, Cloudflare, Brevo und
      Hetzner abschließen bzw. bestätigen und ablegen.
- [ ] GitHub: Prüfen, ob es für das Backup von `prod` einen passenden Vertrag
      gibt. Sonst läuft das Backup auf einem eigenen kleinen Server.
- [ ] Angenommene Übergaben: Dateien und Einträge nach einer Frist löschen.
      Heute bleiben beide, bis der Verkäufer sein Konto löscht.
- [ ] „Name an den Verkäufer senden“ beim Annehmen nicht vorauswählen, falls
      es auf Einwilligung gestützt wird.
- [ ] Automatisches Google-Backup von Android: entscheiden, ob es die lokale
      Datenbank mitsichern darf.
- [ ] Impressum und Datenschutz in der App verlinken, auch bei der
      Registrierung.
- [ ] Angaben in App Store (Privacy Label) und Play Store (Datensicherheit)
      aus dieser Seite ableiten.
