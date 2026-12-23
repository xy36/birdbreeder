# 05 App

## Neue und geänderte Module

| Pfad | Inhalt |
|---|---|
| `lib/shared/repositories/` | `ICrudRepository` bekommt `watchAll()` und `watchById()`, umgesetzt in `LocalResourceRepository`. Zentrales Setzen von `updated`, `workspace_id` und UUIDv7. |
| `lib/shared/cubits/bird_breeder_cubit/` | Abonniert die Streams statt `initialLoad()`. |
| `lib/services/platform/` | Schnittstellen für alles, was heute `dart:io` braucht: `FileStore`, `ExportSink`, `ImageBlobStore`, `BackupTarget`. Je eine Variante für mobile Geräte und für den Browser (bedingte Imports). |
| `lib/services/workspace/` | `WorkspaceService`: lokale `workspace_id`, Wechsel beim Verknüpfen/Abmelden. |
| `lib/services/authentication/` | `SupabaseAuthenticationService` implementiert `IAuthenticationService`, mit Apple und Google. Bekommt `signInWithApple()`, `signInWithGoogle()`, `resetPassword()`, `deleteAccount()`. |
| `lib/services/sync/` | `ISyncService` (start, stop, status stream) (eigener Sync, B-15a: Outbox, Push/Pull-Worker, Hybrid Logical Clock), `SyncStatusCubit`, Bild-Upload-Warteschlange. |
| `lib/services/entitlements/` | `EntitlementService` (RevenueCat), `PlanCubit` (aktuelle Stufe, Limits, Nutzung), Zählung aktiver Vögel. |
| `lib/services/transfer/` | Vogelpass bauen/lesen, **ein** Import für Datei, Link, mit und ohne Sync (B-39a), Supabase-Aufrufe für Übergaben, Verkäufer-Abgleich angenommener Übergaben (B-38a). |
| `lib/services/server/` | Dünne Clients für RPCs und Edge Functions. `contracts/` enthält freezed-Klassen für jede Ein- und Ausgabe (Kapitel 04). Fehler werden auf eigene Exceptions abgebildet (`QuotaExceededException`, `TransferExpiredException`, …). |
| `lib/features/transfer/` | Übergabe-Optionen, QR-Bildschirm, „Meine Übergaben“, Import-Vorschau. |
| `lib/features/account/` | Anmelden/Registrieren, Konto-Bereich, Sync-Status-Karte, Paywall, Konto löschen, Abmelden mit Auswahl (B-18). |
| `lib/services/injection.dart` | `registerLocal()` bleibt. `registerCloud()` kommt dazu und registriert Auth, Sync und Berechtigungen (additiv, nicht als Alternative). |
| `lib/core/routing/` | Routen für Übergaben (`/t/:code`), Auth-Callback, Paywall. Deep Links über `app_links`. |

## Neue Pakete

| Paket | Wofür | Warum dieses |
|---|---|---|
| `supabase_flutter` | Auth, Datenbankzugriff, Funktionen, Storage | Offizielles SDK, läuft auf allen Plattformen inklusive Web |
| `purchases_flutter` | Käufe über RevenueCat | Ein SDK für App Store, Play Store und Web |
| `sign_in_with_apple` | native Apple-Anmeldung | Standardpaket, liefert das ID-Token für Supabase |
| `app_links` | Universal/App Links | Verbreitet, unterstützt alle Plattformen |
| `qr_flutter` | QR-Code anzeigen | Reines Dart, leichtgewichtig |
| `mobile_scanner` | QR-Code scannen (in der App) | Aktiv gepflegt, nutzt die nativen Scanner-APIs |
| `uuid` (vorhanden) | UUIDv7 | schon im Projekt |
| `sentry_flutter` | Fehlerberichte (B-55) | EU-Region verfügbar |
| `firebase_messaging` | Push (Phase 6) | Standard für FCM |

Jedes Paket kommt erst in der Phase dazu, die es braucht.

## Bildschirme und Abläufe

- **Onboarding (vorhanden, B-26):** Heute legt es den eigenen Züchter
  (Kontakt mit `isAppUser`) an oder stellt ein Backup wieder her. Neu ist der
  dritte Weg „Mit Konto anmelden“:
  - Konto mit Bestand: Profil und Bestand kommen vom Server, kein neuer Kontakt.
  - Konto ohne Bestand: zuerst den eigenen Züchter anlegen, dann verknüpfen.
  - „Lokal starten“ bleibt der hervorgehobene Standard.
  - Das App-Gate (`isAppUser` vorhanden → Router) bleibt; nach „Mit Konto
    anmelden“ wartet es, bis der erste Sync den eigenen Kontakt geliefert hat.
- **Eigener Kontakt nach dem Sync (B-27):** Gibt es nach einem Sync mehr als
  einen Kontakt mit `isAppUser`, behält die App den zuletzt geänderten und
  nimmt die Markierung bei den anderen zurück (bestehende Logik in
  `bird_breeder_cubit.contacts.dart`).
- **Konto-Bereich:**
  - Profil-Karte (angemeldet/lokal) und Sync-Karte (Status, letzter Sync,
    ausstehende Änderungen, „Jetzt synchronisieren“).
  - Abo-Karte (Stufe, Nutzung „37 / 50 aktive Vögel“, verwalten).
  - „Meine Übergaben“, Abmelden, Konto löschen, Datenexport.
  - Stand 13.12.2026 (Paket 3.3, erster Teil): Karte „Online-Konto“ mit
    Anmelden/Registrieren per E-Mail, Bestätigungsmail erneut senden,
    Passwort vergessen, Abmelden und Konto löschen. Sie erscheint nur in
    Builds mit `SUPABASE_URL` und `SUPABASE_PUBLISHABLE_KEY`
    (`--dart-define`). Datenexport ist das vorhandene manuelle Backup; seit
    17.12.2026 hat die Karte dafür eine eigene Zeile „Daten exportieren“
    (Teilen-Dialog auf Geräten, Download im Web, Fotos eingeschlossen). Noch
    offen: der dritte Onboarding-Weg, „Abmelden mit Auswahl“ (B-18) und der
    Verknüpfen-Dialog; sie brauchen den Sync (Phase 4). Apple und Google
    kommen mit Paket 3.2.
  - Stand 23.12.2026 (Paket 3.2): „Weiter mit Google“ im Web und auf
    Android. Der Knopf erscheint, sobald Google auf dem Server eingeschaltet
    ist (`/auth/v1/settings`), auf dem iPhone noch nicht.
  - Stand 14.12.2026 (Paket 4.2): Verknüpfen-Seite (Zeile „Sync“ →
    „Einschalten“) mit Fortschritt; erstes Gerät lädt hoch (vorher Backup,
    Kontingent-Prüfung B-06), weiteres Gerät übernimmt den Bestand (B-17), ein
    leerer Server-Bestand nimmt die lokalen Daten auf. Abmelden fragt bei
    verknüpften Geräten „Daten behalten“ oder „Vom Gerät entfernen“ (B-18,
    im Web immer entfernen); behaltene Daten bekommen eine neue
    Bestands-ID, damit ein anderes Konto sie verknüpfen kann. Onboarding hat
    den Weg „Mit Konto anmelden“ (B-26). Noch offen: die Bereinigung
    mehrerer eigener Kontakte nach dem Sync (B-27, 4.10).
  - Stand 14.12.2026 (Paket 4.3): Fotos laufen nach jedem Sync mit
    (`ImageSync`): erst die Vorschau, dann das Original hochladen, je Datei
    nur einmal (Dateiname = Inhalt). Weitere Geräte laden nur Vorschaubilder;
    das Original holt die Detailansicht bei Bedarf (B-22). Fotos über dem
    Limit des Tarifs bleiben auf dem Gerät und tragen in der Fotoverwaltung
    das Zeichen „Nur auf diesem Gerät“ (B-23). Im Browser noch ohne Fotos
    (Bildablage im Web: Phase 5).
  - Stand 14.12.2026 (Paket 4.4): Zeile „Tarif“ in der Online-Konto-Karte
    mit aktiven Vögeln gegen das Limit, über dem Limit mit dem Tag, an dem
    der Sync pausiert, und bei Pause mit dem Weg zurück. Der Sync zeigt
    „Pausiert“ und versucht es ohne Backoff bei der nächsten Änderung neu.
    Seit 21.12.2026 (B-96) gibt es die Pause nicht mehr: Am Limit lassen sich
    nur keine neuen aktiven Vögel anlegen.
  - Stand 14.12.2026 (Paket 4.6): Eine angenommene Übergabe importiert die
    App wie bisher (B-39a). Der Import schreibt über die Repositories, also
    merkt der Sync jede Zeile vor und lädt sie zwei Sekunden später hoch,
    die Fotos folgen über den Bild-Sync. Abnahme gegen Supabase: Handy nimmt
    an, das Tablet hat Vogel, 14 Ahnen und Foto nach einer Sync-Runde.
  - Stand 14.12.2026 (Paket 4.10): Nach jedem Sync räumt `SyncCleanup` auf,
    vor dem Bild-Sync: Einträge gelöschter Vögel, Paare und Bruten kommen
    mit der Löschmarke des Elternteils in den Papierkorb (B-16a), und nur der
    zuletzt geänderte eigene Kontakt behält die Markierung (B-27). Mögliche
    Dubletten (Vogel: Ringnummer + Art; Kontakt: Züchternummer oder Name;
    Art, Farbe: Name) zeigt die Konto-Karte als Zeile; auf der Seite „Mögliche
    Dubletten“ wählt man den Eintrag, der bleibt. Alle Verweise wandern zu
    ihm, die anderen kommen in den Papierkorb (B-16c). Externe Ahnen gelten
    nicht als Dubletten.
- **Anmelden:** E-Mail/Passwort, „Mit Apple anmelden“, „Mit Google anmelden“.
  Registrieren, Passwort vergessen, Bestätigungsmail erneut senden.
- **Verknüpfen-Dialog** nach dem ersten Login (Kapitel 03), mit Fortschritt für
  den ersten Upload.
- **Paywall:** Stufen mit Preisen aus RevenueCat-Offerings, aktueller Nutzung,
  Pflichtangaben, Käufe wiederherstellen.
- **Hinweise:**
  - Ein Banner bei Limit/Kulanz/Pause, das sich ausblenden lässt, aber im
    Konto-Bereich sichtbar bleibt.
  - Das Symbol „nur auf diesem Gerät“ an Bildern über dem Limit.
- **Mindestversion:** Liegt die App unter der Mindestversion aus `app_config`,
  pausiert der Sync. Ein Dialog führt zum Store.
  - **Stand (Paket 4.8):** Die App schickt Version und Plattform bei jeder
    Anfrage mit. Der Server prüft sie vor jeder Anfrage und antwortet zu alten
    Apps mit HTTP 426. Der Sync bleibt dann stehen, bis die App aktualisiert
    ist; Änderungen bleiben auf dem Gerät vorgemerkt. Statt eines Dialogs
    zeigen ein Banner unter der App, das sich nicht schließen lässt, und die
    Sync-Zeile im Konto-Bereich den Hinweis mit „Aktualisieren“
    (Play Store; App Store, sobald `BIRDBREEDER_APP_STORE_ID` beim Build
    gesetzt ist). Im Web heißt der Knopf „Neu laden“ (vorgeschlagen).

## Migration der App-Daten

- **Drift-Schema 9:**
  - `workspace_id`, `created`/`updated` nicht null, Herkunftsfelder.
    Vorschaubilder brauchen keine Spalte, sie tragen den Hash des Originals.
  - Vorschaubilder für bestehende Bilder entstehen im Hintergrund, nicht in der
    Migration.
- **Tests:** Migrationstest in `test/migrations` mit einer Schema-8-Datenbank,
  dazu ein echtes anonymisiertes Backup als Testdaten.
- **Backups:** `BackupService` liest alte Backups (Schema ≤ 8) weiter ein und
  migriert sie beim Wiederherstellen.

## Qualität

- **i18n:** Alle neuen Texte in allen 6 Sprachen (`context.tr.*`),
  Plural-Fälle in `test/i18n/locales_test.dart`.
- **Icons:** ausschließlich über `AppIcons`.
- **Beträge:** über `context.money` (Preise in der Paywall kommen formatiert aus
  den Stores).
- **Tests:**
  - Unit-Tests für Repositories (Streams), Vogelpass (bauen/lesen/abgleichen),
    Kontingent-Berechnung, Zustandsautomat des Syncs.
  - Widget-Tests für Paywall, Sync-Karte und Import-Vorschau.
  - Integrationstest gegen die lokale Supabase-Instanz für Übergabe und Sync.

## Gemeinsame Bestände (#133, B-89 bis B-92)

- **Eine Datenbank je Bestand.** Der eigene Bestand bleibt in `birdbreeder`, ein gemeinsamer liegt in `birdbreeder-<id>`. `ActiveBestand` merkt sich in den Einstellungen, welcher angezeigt wird. Ein Wechsel startet die App neu.
- **Beitreten.** Mit dem Einladungscode tritt das Konto auf dem Server bei. `SharedBestandLoader` lädt den Bestand dann in seine eigene Datenbank, noch bevor die App wechselt. So startet sie nie auf einem leeren Bestand.
- **Verknüpfung je Bestand.** `SyncLink` speichert sie unter einem eigenen Schlüssel. Sync, Fotos und Abo-Anzeige folgen dem angezeigten Bestand; es gilt das Abo des Inhabers.
- **Gehört zum eigenen Bestand:**
  - Übergaben, Kontakt-Code und Kontakt-Verknüpfungen. Sie sind in einem gemeinsamen Bestand ausgeblendet, und angenommene Übergaben werden dort nicht eingespielt.
  - Backups: Sie sichern immer den eigenen Bestand, und eine Wiederherstellung zeigt danach den eigenen an.
  - Abmelden: Vorher wechselt die App zum eigenen Bestand.
- **Ende der Mitgliedschaft.** Verlässt man einen Bestand oder wird entfernt, vergisst das Gerät ihn. Seine Datenbank wird beim nächsten Start gelöscht.
