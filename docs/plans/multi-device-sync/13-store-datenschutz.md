# 13 Datenschutz-Angaben in den Stores

> Ausfüllhilfe für App Store Connect und Play Console, keine Rechtsberatung.
> Stand 26.12.2026, abgeleitet aus
> [Kapitel 12](12-datenschutz-angaben.md). Verantwortlich für die Angaben ist,
> wer sie im Store abgibt.

**Wann eintragen:** zusammen mit der ersten Version mit Konto. Die Version
1.13.0 im Store speichert alles nur auf dem Gerät. Bei Google zählen auch
Testversionen in der Play Console mit.

**Quellen:** Apples Seite
[App privacy details](https://developer.apple.com/app-store/app-privacy-details/)
wurde für diese Liste gelesen. Googles Hilfeseiten waren nicht erreichbar; die
Namen der Datentypen bei Google beim Ausfüllen mit dem Formular abgleichen.

## Links für beide Stores

| Feld | Adresse |
|---|---|
| Datenschutzerklärung | `https://<domain>/datenschutz/` |
| Konto löschen (nur Google) | `https://<domain>/konto-loeschen/` |

Beide Seiten müssen unter der echten Domain laufen, und die
Datenschutzerklärung darf kein Entwurf mehr sein.

## Apple: App-Datenschutz

**Erheben Sie Daten?** Ja. Apple zählt alles, was das Gerät verlässt und länger
als für die Anfrage nötig gespeichert wird.

Für **jede** Zeile gilt: Zweck nur **App-Funktionalität**, **mit der Identität
verknüpft: ja**, **zum Tracking verwendet: nein**.

| Datentyp bei Apple | Warum |
|---|---|
| Name | freiwillig im Profil; Namen von Kontakten; Google-Anmeldung |
| E-Mail-Adresse | Konto; E-Mail von Kontakten |
| Telefonnummer | Kontakte |
| Physische Adresse | Kontakte |
| Andere Benutzerkontaktinformationen | Webseite von Kontakten |
| Andere Finanzinformationen | Einnahmen, Ausgaben, Kauf- und Verkaufspreise |
| Fotos oder Videos | Fotos von Vögeln und Kontakten |
| Andere Benutzerinhalte | Vögel, Zucht, Gesundheit der Vögel, Käfige, Notizen |
| Benutzer-ID | Konto-ID, Züchternummer |

**Nicht angeben:** Gesundheit (gemeint ist die des Nutzers, nicht die der
Vögel), Zahlungsinformationen, Standort, Suchverlauf, Browserverlauf,
Geräte-ID, Käufe, Nutzungsdaten, Diagnose.

**Zu entscheiden:** „Kontakte“ meint bei Apple das Adressbuch des Telefons oder
soziale Verbindungen. Die App liest es nicht, der Nutzer tippt die Angaben ein.
Apples Text regelt diesen Fall nicht ausdrücklich, verlangt aber bei
Eingabefeldern den jeweils passenden Datentyp. Deshalb stehen hier die
einzelnen Angaben und „Kontakte“ nicht. Wer vorsichtig sein will, kreuzt es
zusätzlich an.

## Google: Datensicherheit

| Frage | Antwort |
|---|---|
| Erhebt oder teilt die App Nutzerdaten? | Ja |
| Werden alle Daten bei der Übertragung verschlüsselt? | Ja (HTTPS) |
| Wie können Konten angelegt werden? | Nutzername und Passwort; mit dem Google-Login zusätzlich OAuth |
| Link zum Löschen des Kontos | siehe oben |
| Löschen einzelner Daten ohne Kontolöschung möglich? | Ja, in der App |

Für jede Zeile: **erhoben: ja**, **geteilt: nein**, **nur kurzzeitig
verarbeitet: nein**.

| Datentyp bei Google | Pflicht? | Zweck |
|---|---|---|
| Name | freiwillig | App-Funktionen |
| E-Mail-Adresse | erforderlich | App-Funktionen, Kontoverwaltung |
| Nutzer-IDs | erforderlich | App-Funktionen, Kontoverwaltung |
| Adresse | freiwillig | App-Funktionen |
| Telefonnummer | freiwillig | App-Funktionen |
| Sonstige Finanzinformationen | freiwillig | App-Funktionen |
| Fotos | freiwillig | App-Funktionen |
| Sonstige von Nutzern erstellte Inhalte | freiwillig | App-Funktionen |
| Diagnosedaten | erforderlich | Analyse |
| Geräte- oder andere IDs | erforderlich | Analyse |

- **Diagnosedaten und Geräte-IDs** kommen nur vom QR-Scanner (Google ML Kit),
  nicht von uns. Vor dem Abgeben mit Googles
  [Liste für ML Kit](https://developers.google.com/ml-kit/android-data-disclosure)
  abgleichen. Auf dem iPhone nutzt der Scanner Apples eigene Technik, deshalb
  fehlen beide bei Apple.
- **Warum nicht „geteilt“:** Supabase, Brevo, Hetzner und Cloudflare arbeiten
  in unserem Auftrag. Übergaben und gemeinsame Bestände löst der Nutzer selbst
  aus. Beides nimmt Google nach unserem Stand vom „Teilen“ aus; im Formular
  prüfen.

## Später ergänzen

| Sobald … | Apple | Google |
|---|---|---|
| Fehlerberichte (Sentry) | Absturzdaten, ggf. Leistungsdaten | Absturzprotokolle, Diagnosedaten |
| Abos (RevenueCat) | Käufe (Kaufverlauf) | Kaufverlauf |
| Push (FCM) | Geräte-ID | Geräte- oder andere IDs |

## Vor dem Einreichen

- [ ] Datenschutzerklärung und Lösch-Seite unter der echten Domain online.
- [x] Privacy Manifest für iOS angelegt (`ios/Runner/PrivacyInfo.xcprivacy`).
      Ändert sich die Apple-Tabelle oben, muss es mitgeändert werden.
- [ ] Manifest mit einem iOS-Build prüfen: in Xcode aus dem Archiv einen
      „Privacy Report“ erzeugen. `icloud_storage`, `printing` und
      `sqlite3_flutter_libs` bringen selbst kein Manifest mit; meldet Apple
      nach dem Hochladen eine fehlende Angabe, zuerst dort suchen.
- [ ] Testzugang für die Prüfer von Apple und Google anlegen, weil die App ein
      Konto verlangt.
