# Beschlussprotokoll

Gehört zum [Plan Mehrgeräte-Nutzung, Server-Sync und Web](README.md).

Status:

- **beschlossen**: Mit dem Product Owner abgestimmt.
- **vorgeschlagen**: Empfehlung aus der Planung, gilt bis zum Widerspruch.
  Wird vor der betroffenen Phase bestätigt.
- **offen**: Muss noch entschieden werden, mit Frist.

Alle bis zum 12.12.2026 vorgeschlagenen Punkte wurden am 12.12.2026 bestätigt.

Änderungen an beschlossenen Punkten bekommen einen neuen Eintrag, der den alten
ersetzt („ersetzt B-xx“). Alte Einträge werden nicht gelöscht.

## Produkt und Preise

| Nr. | Thema | Beschluss | Status | Datum |
|---|---|---|---|---|
| B-01 | Lokale Nutzung | Bleibt kostenlos und unbegrenzt, ohne Konto, mit allen heutigen Funktionen. | beschlossen | 08.12.2026 |
| B-02 | Bezahlmodell | Server-Funktionen (Sync, Web, Server-Backup, Push) kosten. Abo mit Stufen S/M/L nach aktiven Vögeln. | beschlossen | 08.12.2026 |
| B-03 | Kostenloses Konto | Konto gratis, inklusive Übergaben **und** einem kleinen Sync-Kontingent: bis 10 aktive Vögel, 1 Bild pro Vogel. | beschlossen | 12.12.2026 |
| B-04 | Bildmenge | Die Bildmenge wird pro Stufe begrenzt, um die Datenmenge im Rahmen zu halten (siehe B-21). | beschlossen | 12.12.2026 |
| B-05 | Kündigung | Lokale Daten bleiben auf allen Geräten. Der Server-Bestand bleibt 12 Monate erhalten und wird nach Ankündigung gelöscht. | beschlossen | 12.12.2026 |
| B-06 | Über dem Gratis-Limit | Wer mehr als 10 aktive Vögel hat, bekommt mit dem Gratis-Konto keinen Sync, sondern einen Hinweis auf das Abo. Kein Teil-Sync. Konto und Übergaben funktionieren trotzdem. | beschlossen | 12.12.2026 |
| B-07 | Aktive Vögel | Gezählt werden Vögel des eigenen Bestands, die weder verstorben noch verkauft/abgegeben sind. Externe Ahnen (B-31) zählen nicht. | beschlossen | 12.12.2026 |
| B-08 | Über dem Abo-Limit | Weiche Grenze: zuerst ein Hinweis, dann 14 Tage Kulanz, danach pausiert der Sync. Lokal arbeiten geht immer weiter. | beschlossen | 12.12.2026 |
| B-09 | Preise und Grenzen S/M/L | S bis 50 aktive Vögel, 2,99 €/Monat oder 29,99 €/Jahr · M bis 200, 4,99 €/Monat oder 49,99 €/Jahr · L unbegrenzt, 8,99 €/Monat oder 89,99 €/Jahr. Preise inkl. MwSt.; Jahresabo ≈ 2 Monate gratis. | beschlossen | 12.12.2026 |
| B-09a | Testphase | 14 Tage kostenlos für jede Stufe, einmal pro Nutzer (Store-Einführungsangebot bzw. Paddle-Trial). Gilt auch für Nutzer über dem Gratis-Limit. | beschlossen | 12.12.2026 |
| B-09b | Verstorbene und abgegebene Vögel | Zählen nicht zum Kontingent (B-07), werden aber mitsynchronisiert, samt Bildern im Rahmen von B-21. | beschlossen | 12.12.2026 |

## Architektur und Sync

| Nr. | Thema | Beschluss | Status | Datum |
|---|---|---|---|---|
| B-10 | Betrieb | Zum Start fertige Dienste statt Selbstbetrieb. | beschlossen | 08.12.2026 |
| B-11 | Plattformen | Smartphone, Tablet und Web. | beschlossen | 08.12.2026 |
| B-12 | Anmeldung | E-Mail + Passwort, Sign in with Apple, Google. | beschlossen | 12.12.2026 |
| B-13 | Architektur | Local-first: Die lokale Datenbank ist immer die Quelle, der Sync ist ein optionales Modul. | beschlossen | 08.12.2026 |
| B-14 | Backend | Supabase Cloud, Region EU (Frankfurt). | beschlossen | 08.12.2026 |
| B-15 | Sync-Engine | Ein Prototyp in Phase 0 vergleicht PowerSync und einen eigenen Sync anhand fester Kriterien (Gate G1). Erst danach wird entschieden. | ersetzt durch B-15a | 12.12.2026 |
| B-15a | Sync-Engine (ersetzt B-15) | **Eigener Sync** auf Drift und Supabase (Push/Pull per SQL-RPC, Zeitstempel pro Feld, Hybrid Logical Clock, Outbox). Drift bleibt die lokale Datenbank, kein weiterer Dienst, keine Zusatzkosten. PowerSync (ab ca. 49 $/Monat zusätzlich zu Supabase) ist nur noch Reserve, falls der Prototyp scheitert. Brick und ElectricSQL wurden betrachtet und nicht gewählt. Phase 0 baut einen Prototyp des eigenen Syncs; Gate G1 ist ein Go/No-Go anhand des Konvergenz-Tests. | beschlossen | 12.12.2026 |
| B-15b | Sync-Protokoll auf dem Server (präzisiert B-15a) | Fachliche Spalten sind auf dem Server nullable, weil ein Push nur geänderte Felder trägt; Pflichtfelder prüft die App. Zeitstempel pro Feld sind Hybrid-Zeitstempel als Text fester Breite (`<Millisekunden, 15 Stellen>:<Zähler, 5 Stellen>:<Geräte-ID>`) und werden als Text verglichen; gleiche Zeit auf zwei Geräten entscheidet die Geräte-ID. Pushes in denselben Bestand laufen nacheinander (Advisory Lock pro Bestand), damit `server_seq` innerhalb eines Bestands der Commit-Reihenfolge folgt und ein Pull ab einem Cursor nichts überspringt. | vorgeschlagen | 13.12.2026 |
| B-16 | Konflikte | Pro Feld: Die letzte Änderung gewinnt. Ändern zwei Geräte unterschiedliche Felder desselben Datensatzes, bleiben beide Änderungen erhalten. | beschlossen | 12.12.2026 |
| B-16a | Verwaiste Einträge | Wird ein Vogel gelöscht, während ein anderes Gerät offline noch Gesundheitseinträge oder Bilder für ihn anlegt, wendet die App nach dem Sync dieselbe Aufräumlogik an wie heute beim Löschen (`deleteBird`): Gesundheitseinträge und Bilder weg, Verweis im Ei geleert. Gilt sinngemäß für Paare, Bruten und Kontakte. | beschlossen | 12.12.2026 |
| B-16b | Papierkorb | Gelöschte Vögel, Paare, Bruten und Kontakte landen 30 Tage im Papierkorb, zusammen mit ihren abhängigen Einträgen (Bilder, Gesundheit, Eier). Auch lokal ohne Konto. Wiederherstellen wirkt auf allen Geräten. Danach wird endgültig gelöscht. Dafür bekommen alle Tabellen eine Löschmarkierung `deleted`, unabhängig von der Sync-Engine. | beschlossen | 12.12.2026 |
| B-16d | Papierkorb lokal (präzisiert B-16b) | Ein Eintrag und seine abhängigen Einträge bekommen beim Löschen denselben Zeitstempel in `deleted`. Wiederherstellen holt genau die Einträge mit diesem Zeitstempel zurück; was vorher schon einzeln gelöscht war, bleibt gelöscht. Abhängig sind: beim Vogel Bilder und Gesundheitseinträge, beim Zuchtpaar seine Bruten und deren Eier, bei der Brut ihre Eier. Der Verweis im Ei auf einen gelöschten Vogel bleibt bis zum endgültigen Löschen, damit er beim Wiederherstellen zurückkommt. Abgelaufenes löscht die App beim Laden der Daten. Bilddateien gelöschter Einträge bleiben bis zum endgültigen Löschen erhalten. | beschlossen | 13.12.2026 |
| B-16c | Dubletten | Legen zwei Geräte offline dasselbe an (Vogel mit gleicher Ringnummer und Art, gleicher Kontakt, gleiche Farbe/Art), erkennt die App das nach dem Sync und zeigt einen Hinweis. „Zusammenführen“ hängt alle Verweise auf einen Datensatz um und löscht den anderen. Dieselbe Funktion nutzt später das Zusammenführen von Beständen (Phase 6). | beschlossen | 12.12.2026 |
| B-17 | Zweites Gerät mit eigenen Daten | Die lokalen Daten werden automatisch als Backup gesichert, dann wird der Server-Bestand übernommen. Zusammenführen kommt später (Phase 6). | beschlossen | 12.12.2026 |
| B-17a | Zusammenführen beim zweiten Gerät | Als Alternative zu „Bestand übernehmen“: Backup, dann den Bestand des Kontos laden und die Einträge des Geräts ergänzen. Zuordnung über dieselbe ID, sonst über Inhalt: Arten, Farben, Käfige nach Namen, Kontakte nach Name und Züchternummer, der eigene Kontakt immer zum eigenen Kontakt, Vögel nach Ringnummer und Art, abhängige Einträge über ihre zugeordneten Eltern. Bei Treffern gilt der Stand des Kontos. Vorher zeigt eine Vorschau, was dazukommt, was es schon gibt und wo Angaben abweichen; das Limit (B-06) gilt für den zusammengeführten Bestand. | beschlossen | 19.12.2026 |
| B-18 | Abmelden | Die App fragt: Daten als lokalen Bestand behalten (vom Konto getrennt) oder vom Gerät entfernen. Im Web wird immer entfernt. | beschlossen | 12.12.2026 |
| B-19 | Bestand (Workspace) | Alle fachlichen Daten bekommen eine `workspace_id`. Anfangs gibt es genau einen Bestand pro Nutzer, gemeinsame Bestände sind später möglich. | beschlossen | 08.12.2026 |
| B-19a | Kompatibilität mit ausgelieferten Versionen | Ein Nutzer arbeitet noch mit **v1.13.0** (Datenbank-Schema 5, Backup-Format 2). Daraus folgt: (1) Jede neue Version übernimmt eine Datenbank ab Schema 1 verlustfrei, auch im Sprung über viele Versionen (z. B. Schema 5 → neueste in einem Schritt). (2) Backups aus v1.13 und allen späteren Versionen lassen sich in jeder neuen Version wiederherstellen. (3) Alte Versionen funktionieren lokal unverändert weiter; nichts in neuen Releases erzwingt ein Update für die lokale Nutzung. Die Mindestversion (B-62) gilt nur für Server-Funktionen (Sync, Übergabe per Link). (4) Ein Backup aus einer neueren Version darf eine alte App nicht beschädigen: Sobald neue Versionen ein Schema schreiben, das alte nicht öffnen können, steigt das Backup-Format (auf 3), und alte Apps lehnen es mit Meldung ab (diese Prüfung gibt es seit v1.13). Abgesichert durch Migrationstests in CI (Paket 1.0). | beschlossen | 12.12.2026 |
| B-19b | Bestands-ID lokal (präzisiert B-19) | Die ID des lokalen Bestands steht in der Datenbank (Tabelle `workspaces`, genau eine Zeile), nicht in den Einstellungen. So behält ein wiederhergestelltes Backup seinen Bestand, und die Migration kann alle Datensätze direkt zuordnen. `created`/`updated` sind nach der Migration auf Schema 10 überall gefüllt und werden vom Repository immer gesetzt; in Drift bleiben die Spalten technisch nullable, damit Modelle und Mapper unverändert bleiben. Die alte Spalte `user` bleibt vorerst und fällt mit dem Server-Schema weg. `pdf_header_profiles` bekommt Bestand und Löschmarkierung erst, wenn es synchronisiert wird (Phase 4). | beschlossen | 13.12.2026 |

## Bilder

| Nr. | Thema | Beschluss | Status | Datum |
|---|---|---|---|---|
| B-20 | Bildgröße | Bleibt wie heute: lange Kante max. 1600 px, JPEG-Qualität 85 (`BirdImagePicker`), meist 200–400 KB. | beschlossen | 12.12.2026 |
| B-21 | Bilder pro Vogel (Sync) | Gratis-Konto 1 · Abo S 3 · Abo M 5 · Abo L 10. Lokal unbegrenzt. (S am 12.12.2026 von 1 auf 3 erhöht, damit S sich auch bei Bildern vom Gratis-Konto abhebt.) | beschlossen | 12.12.2026 |
| B-22 | Vorschaubilder | Das Gerät erzeugt ein Vorschaubild (ca. 320 px, ~20 KB), das mitsynchronisiert wird. Originale werden erst beim Öffnen geladen. | beschlossen | 12.12.2026 |
| B-23 | Bilder über dem Limit | Lokal vorhandene Bilder über dem Stufen-Limit bleiben lokal und werden nicht hochgeladen. In der App ist das gekennzeichnet („nur auf diesem Gerät“). | beschlossen | 12.12.2026 |
| B-107 | Kontaktfotos | Jeder Kontakt kann ein Foto haben. Es liegt im selben Speicher wie die Vogelfotos, wird unabhängig von der Stufe synchronisiert und zählt nicht zum Limit pro Vogel (B-21). | vorgeschlagen | 24.12.2026 |

## Eigener Züchter (Profil)

Heute legt das Onboarding einen eigenen Kontakt an (`contacts.is_app_user =
true`). Vögel verweisen über `owner`, `breeder`, `bought_from` und `sold_to`
auf Kontakte; „eigener Vogel“ heißt: Besitzer ist dieser Kontakt.

| Nr. | Thema | Beschluss | Status | Datum |
|---|---|---|---|---|
| B-25 | Profil und Konto | Der eigene Kontakt (`is_app_user`) bleibt das Züchterprofil (Name, Züchternummer), auch mit Konto. Das Konto ist nur der Login. Der Kontakt wird wie alle Kontakte synchronisiert. Ohne Konto bleibt alles wie heute. | beschlossen | 12.12.2026 |
| B-26 | Onboarding | Drei Wege: „Lokal starten“ (eigenen Züchter anlegen, wie heute, hervorgehoben), „Backup wiederherstellen“ (wie heute), „Mit Konto anmelden“. Hat das Konto schon einen Bestand, kommen Profil und Bestand vom Server, es wird kein neuer Kontakt angelegt. Hat es noch keinen, wird zuerst der eigene Züchter angelegt und dann verknüpft. | beschlossen | 12.12.2026 |
| B-27 | Genau ein eigener Kontakt | Pro Bestand gibt es genau einen Kontakt mit `is_app_user`. Markieren zwei Geräte offline verschiedene Kontakte, behält die App nach dem Sync den zuletzt geänderten und nimmt die Markierung bei den anderen zurück (wie heute beim Bearbeiten). Der Server erzwingt das nicht per eindeutigem Index, damit Uploads nicht scheitern. | beschlossen | 12.12.2026 |
| B-28 | Aktive Vögel technisch | B-07 entspricht dem heutigen `isOwnAndAlive`: Besitzer ist der eigene Kontakt, nicht verstorben, nicht verkauft, nicht extern. `workspace_usage` auf dem Server zählt genauso (Verknüpfung mit `contacts.is_app_user`). Dass ein Nutzer Vögel einem anderen Kontakt zuordnen kann, um das Limit zu umgehen, nehmen wir in Kauf: keine harte Prüfung, die ehrliche Nutzer trifft. Stattdessen gibt es eine Auswertung ohne Sperre (`supabase/admin/fremdbesitz.sql`): Bestände, in denen auffällig viele lebende Vögel fremden Kontakten gehören und trotzdem Bruten oder Gesundheitseinträge bekommen. Zeigt sich echter Missbrauch, wird die Regel später verschärft. | beschlossen | 12.12.2026 |

## Übergabe

| Nr. | Thema | Beschluss | Status | Datum |
|---|---|---|---|---|
| B-30 | Grundprinzip | Übergabe kopiert, statt zu verschieben. Beide behalten ihre eigene Historie. | beschlossen | 12.12.2026 |
| B-31 | Ahnen | Kommen als eigene, nur lesbare Kopie (Momentaufnahme) mit Basisdaten: Ringnummer, Art, Farbe/Mutation, Geschlecht, Schlupfjahr, Züchter. Standard: 3 Generationen. Zählen nicht ins Kontingent. Der Verkäufer kann pro Übergabe „vollständig“ wählen. Spätere Änderungen beim Verkäufer wirken nicht beim Käufer. Gleiche Ahnen aus mehreren Übergaben werden wiederverwendet. | beschlossen | 12.12.2026 |
| B-32 | Bilder | Werden in den Bestand des Käufers kopiert, kein Verweis. Löscht der Verkäufer sie, bleiben sie beim Käufer erhalten. | beschlossen | 12.12.2026 |
| B-33 | Weitere Inhalte | Standardmäßig gehen mit: Gesundheitsdaten, Brutdaten (Herkunft aus Brut/Paar), Lebenslaufdaten (gelegt/geschlüpft/ausgeflogen). Notizen gehen standardmäßig nicht mit. Der Verkäufer kann alles pro Übergabe ändern. | beschlossen | 12.12.2026 |
| B-34 | Weg zum Käufer | QR-Code und Link (einmal gültig, 7 Tage gültig, widerrufbar). Keine Nutzersuche nach E-Mail. | beschlossen | 12.12.2026 |
| B-35 | Käufer ohne Konto/App | Der Link öffnet eine Vorschau im Browser. Der Käufer nimmt an, indem er ein Gratis-Konto anlegt, **oder** lädt den Vogel als Vogelpass-Datei herunter und importiert ihn lokal. | beschlossen | 12.12.2026 |
| B-36 | Finanzen | Optionaler Preis. Beim Verkäufer wird eine Einnahme, beim Käufer eine Ausgabe vorgeschlagen, beide bestätigen selbst. | beschlossen | 12.12.2026 |
| B-37 | Verkäufer ohne Sync | Auch Verkäufer mit Gratis-Konto ohne Sync können per Link übergeben. Die App lädt dazu eine Momentaufnahme hoch, im selben Format wie der Vogelpass. | beschlossen | 12.12.2026 |
| B-38 | Status beim Verkäufer | Nach der Annahme wird der Vogel beim Verkäufer automatisch auf „verkauft/abgegeben“ gesetzt, mit Datum und Käufername, sofern er nicht schon so markiert ist. | beschlossen | 12.12.2026 |
| B-39 | Annahme mit Sync | ~~Hat der Käufer Sync, kopiert der Server die Übergabe direkt in seinen Bestand.~~ Ersetzt durch B-39a. | ersetzt | 12.12.2026 |
| B-39a | Annahme (ersetzt B-39) | Die App des Käufers importiert die Übergabe **immer selbst**, mit und ohne Sync, auch im Web. Mit Sync lädt der Sync die importierten Daten und Bilder danach hoch, andere Geräte haben sie wenige Sekunden später. Die Import-Logik gibt es nur einmal, in Dart. | beschlossen | 12.12.2026 |
| B-38b | Verkäufer beim Käufer | Das Paket enthält Name und Züchternummer aus dem Profil des Verkäufers. In der Import-Vorschau wird daraus ein neuer Kontakt oder ein vorhandener zugeordnet (Vorschlag über Züchternummer, dann Name). Am Vogel: `owner` = eigener Kontakt, `bought_from` = Verkäufer, `bought_at`/`bought_price` aus der Übergabe, `breeder` = Verkäufer, wenn er der Züchter ist, sonst Züchtername nur als Text (`origin_breeder`). Züchter der Ahnen nur als Text, keine Kontakte. | beschlossen | 12.12.2026 |
| B-38c | Käufer beim Verkäufer | Beim Annehmen ist „Meinen Namen und meine Züchternummer an den Verkäufer senden“ vorausgewählt und abwählbar. Die Verkäufer-App legt daraus einen Kontakt an bzw. ordnet zu und setzt `sold_to`, `sold_at`, `final_price`. Ohne Freigabe bleibt `sold_to` leer. | beschlossen | 12.12.2026 |
| B-38a | Status beim Verkäufer (präzisiert B-38) | Die App des Verkäufers erkennt angenommene Übergaben (beim Start, beim Sync und beim Öffnen von „Meine Übergaben“) und setzt den Vogel auf „verkauft/abgegeben“. Die Einnahme wird vorgeschlagen. Der Server schreibt nie in den Bestand des Verkäufers. | beschlossen | 12.12.2026 |

## Web

| Nr. | Thema | Beschluss | Status | Datum |
|---|---|---|---|---|
| B-40 | Domain | Ist vorhanden, im Plan als `<domain>` geführt. | beschlossen | 12.12.2026 |
| B-41 | Aufbau | `<domain>`: schlanke Webseite (Start, Preise, FAQ, Rechtliches, Übergabe-Vorschau mit Link-Vorschau). `app.<domain>`: Flutter-Web-App. | beschlossen | 12.12.2026 |
| B-42 | Web-App-Zugang | Nur mit Konto. Im Web keine Lokal-Nutzung. | beschlossen | 08.12.2026 |
| B-44 | Web für das Gratis-Konto | Das Gratis-Konto kann die Web-App im Rahmen seines Sync-Kontingents (10 aktive Vögel) nutzen, weil der Browser nur ein weiteres Gerät ist. | beschlossen | 12.12.2026 |
| B-45 | Layout je Gerät | Eine Flutter-Codebasis, Layout nach Bildschirmbreite. Smartphone wie heute (eine Spalte, Navigation unten, schnelle Einträge im Vogelraum). Tablet und Web: seitliche Navigation, Liste links und Details rechts, breite Tabellen. Im Web zusätzlich Maus und Tastatur (Sortieren, Filtern, Tastenkürzel, Mehrfachauswahl). | beschlossen | 12.12.2026 |
| B-46 | Funktionsumfang Web | Zum Start kann die Web-App alles, was die App kann, mit den technisch bedingten Ausnahmen aus Kapitel 06 (keine lokale Nutzung ohne Konto, keine lokalen Benachrichtigungen, Dateien über den Browser). | beschlossen | 12.12.2026 |
| B-47 | Ausbau für große Bildschirme | Nach dem Start, als eigene Ausbaustufe (Phase 6), für Web und Tablet: interaktiver Stammbaum über mehrere Generationen (zoomen, scrollen), Zuchtplanung als Tafel mit Paaren per Drag and Drop und direkter Inzucht-Anzeige, Dashboard mit Auswertungen über die Jahre (Bruterfolg, Finanzen), weitere Druckvorlagen (Käfigkarten, Verkaufslisten), Vergleich mehrerer Vögel nebeneinander. Baut auf Vorhandenem auf: Ahnentafel-PDF, Inzucht-Berechnung, Brut-Statistik. | beschlossen | 12.12.2026 |
| B-43 | Webseiten-Technik | Statische Seite (Astro) mit einer serverseitigen Funktion für die Übergabe-Vorschau. Hosting beider Teile auf Cloudflare Pages. | beschlossen | 12.12.2026 |

## Zahlungen, Recht und Betrieb

| Nr. | Thema | Beschluss | Status | Datum |
|---|---|---|---|---|
| B-50 | Zahlungen | RevenueCat für App Store, Play Store und Web. | beschlossen | 08.12.2026 |
| B-51 | Web-Zahlung | Paddle als Verkäufer (Merchant of Record): kümmert sich um Umsatzsteuer, Rechnungen und Erstattungen. | beschlossen | 12.12.2026 |
| B-52 | Betreiber | Privat, ein Gewerbe wird vor dem Abo-Start angemeldet. | beschlossen | 12.12.2026 |
| B-53 | Umgebungen | Zwei Supabase-Projekte: `dev` und `prod`. Staging erst bei Bedarf. | beschlossen | 12.12.2026 |
| B-54 | E-Mail-Versand | Eigener SMTP-Anbieter mit EU-Sitz, Absender `noreply@<domain>`. | beschlossen | 12.12.2026 |
| B-55 | Fehlerberichte | Sentry (EU-Region) für App, Web und Edge Functions. | beschlossen | 12.12.2026 |
| B-56 | Analytics | Kein Tracking in der App. Auf der Webseite höchstens eine cookielose, aggregierte Statistik. | beschlossen | 12.12.2026 |
| B-57 | Datenbank-Backups | Tägliche Supabase-Backups (Pro-Plan) plus wöchentlicher eigener Export in einen getrennten EU-Speicher. Wiederherstellung einmal pro Quartal testen. | beschlossen | 12.12.2026 |
| B-66 | Supabase-Tarif | `dev` bleibt dauerhaft im Free-Plan. `prod` startet ebenfalls im Free-Plan (R3 Konto/Übergaben, R4 Beta) und wechselt vor dem öffentlichen Abo-Start (R5, Gate G3) auf Pro (ca. 25 $/Monat). Bis dahin ersetzt ein nächtlicher eigener Export die fehlenden Supabase-Backups (B-57). Bilder bleiben in Supabase Storage, kein externer S3-Speicher. | beschlossen | 12.12.2026 |
| B-58 | Push | Firebase Cloud Messaging für Android und iOS, ab Phase 6. | beschlossen | 12.12.2026 |
| B-59 | Support und Administration | Zum Start kein eigenes Admin-Tool: Supabase-Dashboard, RevenueCat-Dashboard (Gratis-Abos als Promotional Entitlement) und dokumentierte SQL-Abfragen im Repository. | beschlossen | 12.12.2026 |
| B-60 | Schema doppelt | Drift bleibt das Schema der App, die Server-Tabellen entstehen als handgeschriebene SQL-Migrationen. Ein CI-Test vergleicht Tabellen, Spalten und Typen beider Seiten und schlägt bei Abweichungen fehl. | beschlossen | 12.12.2026 |
| B-61 | Sprache und Ort der Server-Logik | Alles läuft in Supabase, ohne Zusatzdienst: Regeln, Trigger, Statuswechsel und Zeitpläne als SQL in Postgres; wenige kleine Edge Functions in TypeScript nur für Dinge, die SQL nicht kann (Webhook, Mails, Konto löschen, öffentliche Übergabe-Vorschau/Download). Fachlogik bleibt in Dart in der App. Kein .NET-Dienst: Er würde einen zweiten Anbieter und eine eigene Pipeline bedeuten, und das Kriterium „einfach, ohne Zusatzkosten“ ist entscheidend. | beschlossen | 12.12.2026 |
| B-62 | Versionierung der Server-Schnittstellen | Abwärtskompatible Änderungen sind erlaubt. Brechende Änderungen bekommen einen neuen Namen (`accept_transfer_v2`). Der alte bleibt, bis die Mindestversion angehoben ist. | beschlossen | 12.12.2026 |
| B-63 | Zeitstempel für den Sync | Sync-relevante Zeitstempel (`updated`, `created`, `deleted`) werden in Millisekunden gespeichert (UTC-ISO-Text, umgesetzt in Paket 1.2). Feste Typ-Zuordnung zwischen Drift und Postgres (Kapitel 03). | beschlossen | 12.12.2026 |
| B-64 | Rate-Limits | Eigener Zähler in Postgres (Tabelle `rate_limits` + Funktion `check_rate_limit`) für öffentliche und teure Aufrufe. | beschlossen | 12.12.2026 |
| B-65 | Zeitpläne und Mails | `pg_cron` plant die Jobs. Reine Datenjobs laufen als SQL, für Mails ruft `pg_net` die Edge Function `send-mail` auf, die über die API des Mail-Anbieters verschickt. Mailvorlagen in 6 Sprachen. | beschlossen | 12.12.2026 |

## Tests und Auslieferung

| Nr. | Thema | Beschluss | Status | Datum |
|---|---|---|---|---|
| B-70 | UI-Tests auf Geräten | Keine automatisierten Geräte-Tests. Vor jedem Release gibt es eine manuelle Checkliste (~30 Min.) auf iPhone, Android und iPad. Automatisiert ist nur ein Rauchtest der Web-App mit Playwright. | beschlossen | 12.12.2026 |
| B-71 | Öffentliches Repository | Das Repository bleibt öffentlich, auch mit Server-Code. Keine Secrets im Repo, Secret Scanning und Push Protection sind aktiv. Die Sicherheit kommt aus RLS und Server-Prüfungen. | beschlossen | 12.12.2026 |
| B-72 | CI und Builds | GitHub Actions prüft jeden Pull Request (Tests, Server, Web) und deployt Server und Web. Codemagic baut weiterhin die iOS- und Android-Releases, neu mit Flavors und Server-Schlüsseln als Umgebungsvariablen. | beschlossen | 12.12.2026 |
| B-73 | Release-Kopplung | Ein Release-Tag mit gleicher Versionsnummer für Server, Web und Apps. Reihenfolge: Server → Web → Apps (nach Store-Prüfung). Hotfixes nur fürs Web sind erlaubt. | beschlossen | 12.12.2026 |
| B-74 | Testebenen | Testebenen und PR-Pflichtprüfungen wie in Kapitel 09. Mindestens 80 % Abdeckung in Sync, Übergabe, Berechtigungen, Repositories und Migrationen. Branch-Schutz auf `main`. | beschlossen | 12.12.2026 |
| B-75 | Sync-Konvergenz-Test | Simulierte Geräte mit zufälligen, reproduzierbaren Abfolgen gegen die lokale Supabase-Instanz: 50 Läufe pro PR, 5.000 nachts. | beschlossen | 12.12.2026 |
| B-76 | Beta-Umgebung | Die Beta läuft gegen `prod`. Sandbox-Käufe gelten während der Beta, danach werden sie per Schalter ignoriert. | beschlossen | 12.12.2026 |

## Web-Betrieb

| Nr. | Thema | Beschluss | Status | Datum |
|---|---|---|---|---|
| B-80 | DNS der Domain | Die Domain bleibt bei checkdomain registriert. Die Nameserver werden dort auf Cloudflare (Free-Plan) umgestellt; die DNS wird danach nur noch bei Cloudflare gepflegt. Die Domain ist heute ungenutzt (keine Mails, keine Webseite), der Umzug ist daher ohne Risiko. | beschlossen | 12.12.2026 |
| B-81 | Schriften und Render-Engine lokal | Google Fonts kommen als Assets in die App, das Nachladen ist aus (App und Web). Flutter Web wird ohne Google-CDN gebaut. | beschlossen | 12.12.2026 |
| B-82 | Updates im Browser | Banner „Neue Version verfügbar“. Unter der Mindestversion ist Neu laden Pflicht, vorher werden ausstehende Uploads übertragen. Kein Offline-Service-Worker. | beschlossen | 12.12.2026 |
| B-83 | Mehrere Tabs | Absprache über `BroadcastChannel`: Eine neuere Version lässt ältere Tabs neu laden, bevor das lokale Schema migriert. | beschlossen | 12.12.2026 |
| B-83a | Ein aktiver Tab | Umsetzung von B-83: Die Web-App läuft immer nur in einem Tab. Er hält eine Web-Lock-Sperre; jeder weitere Tab zeigt „Schon geöffnet“ mit „Hier verwenden“, das den aktiven Tab per `BroadcastChannel` pausieren lässt. Damit migriert nie eine neue Version, während eine alte offen ist, und Sync, Wiederherstellen und Zurücksetzen laufen nie doppelt. Grund: Getestet öffnen zwei Tabs dieselbe OPFS-Datenbank, sehen Änderungen des anderen aber erst spät. | vorgeschlagen | 17.12.2026 |
| B-84 | Rollback | Web über Cloudflare-Deployments. Lokale Daten im Browser werden bei Schema-Konflikt zurückgesetzt und neu synchronisiert. Server-Migrationen sind nur additiv, Fehler werden vorwärts korrigiert. | beschlossen | 12.12.2026 |
| B-85 | Sicherheits-Header | Strenge CSP ohne fremde Quellen, HSTS und weitere Header wie in Kapitel 10. Kein Cookie-Banner nötig. | beschlossen | 12.12.2026 |
| B-86 | Web-Umgebungen | Vorschau pro PR und `dev` gegen Supabase `dev`, `prod` nur per Release-Tag. | beschlossen | 12.12.2026 |
| B-103 | Navigation im Web ohne „Mehr“ | Neben der Seitenleiste zeigt die Web-App Auswertung, Kontakte, Stammdaten, Vogelpass importieren, Papierkorb und Konto als eigene Einträge. Stammdaten ist eine Seite mit Arten, Volieren, Farben und Finanzkategorien. Die Leiste lässt sich verbreitern. Die Apps behalten „Mehr“. | beschlossen | 22.12.2026 |
| B-103a | Einzelheiten dazu | Die Leiste ist ab 1200 px Fensterbreite anfangs breit, ab 840 px umschaltbar, und merkt sich die Wahl im Browser. Unter 600 px bleibt die untere Leiste mit „Mehr“. | vorgeschlagen | – |

## Kontakte und gemeinsame Bestände (Phase 6)

| Nr. | Thema | Entscheidung | Status | Datum |
|---|---|---|---|---|
| B-87 | Kontakt mit App-Konto | Ein verknüpfter Kontakt bekommt Übergaben direkt in seine App (ohne Link oder QR-Code). Name und Züchternummer kommen aus seinem Konto. Konto-IDs verlassen den Server nicht. | beschlossen | 20.12.2026 |
| B-88 | Weg der Verknüpfung | Automatisch beim Annehmen einer Übergabe, zusätzlich per persönlichem Kontakt-Code (Konto → Mein Kontakt-Code). Keine Suche nach E-Mail-Adressen. | beschlossen | 20.12.2026 |
| B-89 | Rollen im gemeinsamen Bestand | Zwei Rollen: **Inhaber** (alles, dazu Mitglieder einladen und entfernen, Abo, Bestand löschen) und **Mitglied** (alle Daten lesen und bearbeiten). Keine Nur-Lese-Rolle. | beschlossen | 20.12.2026 |
| B-90 | Beitreten | Der Inhaber erzeugt einen Einladungscode (10 Zeichen, 7 Tage gültig, einmal einlösbar), der andere gibt ihn ein. Gleiches Muster wie bei Übergaben, keine Suche nach E-Mail-Adressen. | beschlossen | 20.12.2026 |
| B-91 | Mehrere Bestände je Konto | Ein Konto kann mehreren Beständen angehören und wechselt zwischen ihnen. Der eigene Bestand bleibt unangetastet. Auf dem Gerät liegt jeder Bestand in einer eigenen lokalen Datenbank. | beschlossen | 20.12.2026 |
| B-92 | Abo im gemeinsamen Bestand | Es gelten das Abo und die Limits des Inhabers. Mitglieder brauchen kein eigenes Abo. | beschlossen | 20.12.2026 |
| B-93 | Erinnerungen aller Bestände | Das Gerät plant die Zuchterinnerungen aus allen Beständen, die auf ihm liegen: dem eigenen und jedem gemeinsamen, egal welcher angezeigt wird. Pro Tag bleibt es eine Benachrichtigung. Kommen Aufgaben aus mehr als dem angezeigten Bestand, stehen sie unter dem Namen ihres Bestands („Mein Bestand“, „Bestand von Anna“). | beschlossen | 20.12.2026 |
| B-94 | Speicher für den Backup-Export | Der nächtliche verschlüsselte Export (B-57) liegt im Hetzner Object Storage (S3, Deutschland, fester Monatspreis von ca. 6 € inkl. 1 TB). Der Workflow ist anbieterneutral: Endpunkt, Region, Bucket und Schlüssel stehen in den GitHub-Einstellungen, ein Wechsel braucht keinen Umbau. Verschlüsselt wird mit einem Post-Quantum-age-Schlüssel, darum installiert der Workflow age 1.3. | beschlossen | 21.12.2026 |
| B-95 | Dateien im Backup-Export | Die Datenbank wird jede Nacht vollständig gesichert (30 Stände), jede Datei aus dem Supabase-Speicher nur einmal, einzeln verschlüsselt. Neue Dateien kommen dazu; auf dem Server gelöschte bleiben, bis der letzte Stand wegfällt, der sie enthält. Grund: Alle Fotos jede Nacht zu laden, würde den Traffic von Supabase aufbrauchen. Fotos bleiben in Supabase Storage (B-66). | beschlossen | 21.12.2026 |

## Konto für alle (Stand 21.12.2026)

| Nr. | Thema | Entscheidung | Status | Datum |
|---|---|---|---|---|
| B-96 | Konto ist Pflicht | Es gibt keine reine Lokal-Nutzung mehr: Wer die App nutzt, meldet sich an, und der Bestand synchronisiert automatisch. Das Gratis-Konto bleibt. Der Sync pausiert nie wegen des Limits; ein voller Tarif verhindert nur, neue aktive Vögel **anzulegen** (auch über Import und Vogelpass-Datei). Alles Vorhandene bleibt sichtbar und bearbeitbar, auch nach dem Ende eines Abos. Offline arbeiten geht weiter, Internet braucht nur die erste Anmeldung. Ersetzt B-01, B-06, B-08 und die Wege „Lokal starten“ in B-26; in B-13 ist der Sync nicht mehr optional, die lokale Datenbank bleibt aber die Quelle. | beschlossen | 21.12.2026 |
| B-96a | Angenommene Übergaben über dem Limit | Eine Übergabe per Link oder Kontakt kommt auch bei vollem Tarif im Bestand an, damit kein schon abgegebener Vogel verloren geht. | beschlossen | 21.12.2026 |
| B-97 | Nach dem Ende eines Abos | Das Konto fällt auf Gratis zurück, der Server-Bestand bleibt ohne Frist erhalten. Die Löschung nach 12 Monaten entfällt, weil es keinen eigenen lokalen Bestand mehr gibt, der sie auffangen würde. Ersetzt B-05. | beschlossen | 21.12.2026 |
| B-98 | Abmelden mit Konto-Pflicht | Beim Abmelden synchronisiert die App ein letztes Mal, dann verlassen die Daten das Gerät. Ersetzt B-18. | beschlossen | 21.12.2026 |
| B-99 | Übergang für bestehende Nutzer | Beim Update auf demselben Gerät bleiben alle Daten; der Nutzer legt ein Konto an, die App lädt alles hoch. Auf einem neuen Gerät: anmelden, dann Backup wiederherstellen. Nach dem Update geht es 30 Tage ohne Konto weiter, danach ohne Konto nur noch Ansehen und Exportieren. Der bestehende Nutzer (B-19a) wird dauerhaft unbegrenzt freigeschaltet (`grant_plan`, Tarif `internal`). | beschlossen | 21.12.2026 |
| B-100 | Demo ohne Konto | Der Startbildschirm bietet einen Beispielbestand ohne Konto an, auch für die Prüfung im App Store. Er liegt nur auf dem Gerät; „Demo beenden“ oder eine Anmeldung löscht ihn, er gelangt nie in ein Konto. | beschlossen | 21.12.2026 |
| B-101 | Automatisch verknüpfen | Nach der Anmeldung lädt die App den Bestand ohne Rückfrage hoch oder herunter. Sie fragt nur, wenn beide Seiten Einträge haben (übernehmen oder zusammenführen) und nach dem Einspielen eines Backups des eigenen Bestands (welcher Stand gilt). Daten eines anderen Kontos mischt sie nie dazu. | vorgeschlagen | 21.12.2026 |
| B-102 | Konto löschen | Mit dem Konto verschwinden auch die Daten auf dem Gerät; der Dialog verweist vorher auf den Export. | beschlossen | 21.12.2026 |
| B-99a | Umsetzung des Übergangs | Die 30 Tage zählen ab dem ersten Start der neuen Version mit vorhandenen Daten, nicht ab der Veröffentlichung. Ein Hinweis unten zeigt die restlichen Tage und lässt sich bis zum nächsten Start schließen. Danach weist jede Änderung an Datensätzen und am Papierkorb auf das Konto hin; Ansehen, Exporte, Backups, PDF-Kopfzeilen und Drucken gehen weiter. Eine Anmeldung hebt die Sperre sofort auf. Builds ohne Server sperren nie. | beschlossen | 21.12.2026 |
| B-104 | Passwort vergessen | Die Mail enthält einen sechsstelligen Code statt eines Links. Man gibt ihn zusammen mit dem neuen Passwort in der App ein und ist danach angemeldet. Das geht in App und Browser gleich, egal auf welchem Gerät man die Mail liest. | vorgeschlagen | 22.12.2026 |
| B-104a | Mailtexte | Eine Vorlage je Mail enthält alle sechs Sprachen und wählt nach der Sprache, die die App bei der Registrierung mitgibt; sonst Deutsch. | vorgeschlagen | 22.12.2026 |
| B-105 | Login und Checkout im Web | Anmelden mit Google/Apple und Bezahlen laufen per Weiterleitung auf eine eigene Seite und zurück, nicht als Popup oder eingebettet. So behält die Web-App ihre strengen Sicherheits-Header und den schnellen Speicher. Für Paddle bietet sich die fertige Bezahlseite von RevenueCat (Web Purchase Link) an. | beschlossen | 23.12.2026 |
| B-106 | Google-Login auf Android | Die App öffnet die Google-Anmeldung im Browser und kommt danach von selbst zurück, statt das native Google-Fenster einzubauen. So reicht ein Google-Zugang für Web und Android, ohne Paket und ohne Signatur-Schlüssel bei Google. Auf dem iPhone kommt Google erst zusammen mit „Mit Apple anmelden“, weil Apple das verlangt. | vorgeschlagen | 23.12.2026 |
| B-108 | Gate G1: eigener Sync | Der eigene Sync (B-15a) bleibt endgültig, PowerSync wird nicht geprüft. K1–K3 sind erfüllt, K4 und K5 bis auf drei Punkte: Akkuverbrauch auf einem echten Handy, echter Login mit Google/Apple, echter Testkauf. Akku und Login werden bis zum Ende der Beta geprüft, der Testkauf vor dem Verkaufsstart (G2). | beschlossen | 25.12.2026 |
| B-109 | Kein Google-Backup auf Android | Android sichert die App-Daten nicht mehr automatisch ins Google-Konto des Nutzers. Die lokale Datenbank enthält Kontakte, und der Bestand liegt ohnehin auf dem Server. Wer noch ohne Konto arbeitet, nutzt das Backup der App. | beschlossen | 26.12.2026 |

## Offene Punkte mit Frist

| Punkt | Frist |
|---|---|
| Gewerbeanmeldung, steuerliche Einordnung (Kleinunternehmer?) | vor Phase 4 (Gate G2) |
| Rechtstexte (Impressum, Datenschutz, AGB) | vor Phase 3 (erste Server-Daten) |
