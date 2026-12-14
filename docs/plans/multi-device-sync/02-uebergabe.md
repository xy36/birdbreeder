# 02 Übergabe

Ein Züchter gibt einen Vogel an einen anderen ab. Der Käufer bekommt eine
**Kopie** mit allen nötigen Daten in seinen eigenen Bestand. Der Verkäufer
behält seinen Datensatz als „verkauft/abgegeben“ (B-30, B-38).

Es gibt zwei Wege, und beide nutzen **dasselbe Datenpaket** (Vogelpass-Format):

| Weg | Voraussetzung | Phase |
|---|---|---|
| Vogelpass-Datei | keine (auch lokal ohne Konto) | 1 |
| Übergabe per Link/QR | Verkäufer mit Konto, Käufer mit Konto **oder** Datei-Download | 3 |

## Inhalt eines Pakets

| Teil | Standard | Bemerkung |
|---|---|---|
| Vogel: Stammdaten | immer | Ringnummer, Art, Farbe/Mutation, Geschlecht, Züchter, Geburtsdatum |
| Lebenslaufdaten | an | gelegt, geschlüpft, ausgeflogen (B-33) |
| Brutdaten | an | Herkunft: Paar, Brut, Ei. Wird beim Käufer als Herkunftsangabe gespeichert, nicht als eigene Brut. |
| Gesundheitsdaten | an | alle `health_records` des Vogels |
| Bilder | an | Originale + Vorschaubilder, beim Käufer im Rahmen seines Bild-Limits |
| Notizen | aus | oft privat |
| Ahnen | 3 Generationen, Basisdaten | max. 14 Vögel. Basisdaten: Ringnummer, Art, Farbe/Mutation, Geschlecht, Schlupfjahr, Züchter. „Vollständig“ wählbar. |
| Preis | leer | optional, mit Währung |
| Kontakte, Käfige, Finanzen | nie | Daten des Verkäufers |

Arten und Farben gehen als **Namen** mit, nicht als IDs. Beim Import werden sie
den Arten und Farben des Käufers zugeordnet (gleicher Name, Groß-/Kleinschreibung
egal) oder neu angelegt.

## Paketformat `.bbpass.zip`

```
manifest.json      Formatversion, App-Version, Erstellzeit, Optionen,
                   Verkäufername (optional), Prüfsummen
bird.json          der Vogel inkl. Lebenslauf, Herkunft, Gesundheit
ancestors.json     Liste der Ahnen mit Verweis auf Vater/Mutter,
                   jeweils mit origin_id (ID beim Verkäufer)
images/<sha256>.jpg
thumbs/<sha256>.jpg
```

- Jede Datei hat eine Formatversion (`format: 1`). Neuere Apps lesen ältere
  Formate, ältere Apps lehnen neuere Formate mit einem klaren Hinweis ab.
- Jeder Vogel trägt `origin_id`, `origin_workspace_id` (falls vorhanden) und
  `origin_breeder` (Name). Daran erkennt der Käufer bei weiteren Übergaben
  Ahnen, die er schon hat (Wiederverwendung, B-31).
- Der Aufbau lehnt sich an das bestehende Backup-Bundle an (`manifest.json` +
  Blobs, siehe `BackupService`).

## Ablauf: Vogelpass-Datei (Phase 1)

1. Verkäufer: Vogel → „Übergeben“ → „Als Datei“. Optionen prüfen, optional einen
   Preis eintragen.
2. Die App erstellt die Datei und öffnet das Teilen-Menü (AirDrop, Mail,
   Messenger).
3. Optional wird der Vogel als „verkauft/abgegeben“ markiert, eine Einnahme wird
   vorgeschlagen.
4. Käufer: Datei öffnen (Dateizuordnung `.bbpass.zip`) oder in der App
   importieren.
5. Vorschau: Vogel, Ahnen, Bilder, Preis. Dazu gefundene Übereinstimmungen
   („Vater 1234-22 ist schon in deinem Bestand, verknüpfen?“) und der
   Verkäufer: neuer Kontakt oder Zuordnung zu einem vorhandenen (B-38b).
6. Import in einem Schritt (Transaktion): neue IDs, Ahnen als `is_external`,
   Zuordnung von Arten und Farben, optional eine Ausgabe buchen.

## Ablauf: Übergabe per Link/QR (Phase 3)

```
Verkäufer-App                 Supabase                          Käufer
─────────────                 ────────                          ──────
Paket + Vorschau bauen (Dart)
  ──► rpc create_transfer ──► transfers (open), Code
  ──► Upload Paket + preview.jpg ──► Storage transfers/<id>/
◄── Link https://<domain>/t/<code>
QR zeigen / Link teilen ──────────────────────────────────────► Link öffnen
                                                                │
              ┌─────────────────────────────────────────────────┤
              │ App installiert: Universal Link → App            │
              │ sonst: Webseite /t/<code> → transfer-public      │
              │        (Vorschau, öffentlich, Rate-Limit)        │
              ▼                                                  │
  Annehmen in App oder Web-App (mit Konto):                      │
     rpc accept_transfer(code, Profil?) → status accepted        │
     App lädt Paket aus Storage, importiert lokal (Dart, B-39a)  │
     mit Sync: Sync lädt Vogel, Ahnen, Bilder hoch               │
  Ohne Konto: „Als Datei herunterladen“                          │
     transfer-public?action=download → signierte URL,            │
     status accepted (file) → Import später in der App           │
                                                                │
Verkäufer-App sieht „angenommen“ (rpc list_my_transfers) ◄───────┘
  → Vogel auf verkauft, Käufer als Kontakt (falls freigegeben, B-38c),
    Einnahme vorschlagen, rpc ack_transfer (B-38a)
```

Stand 13.12.2026 (Paket 3.5): umgesetzt in der App. Ohne Sync verknüpft
`ensure_my_workspace` beim ersten Übergeben den lokalen Bestand mit dem Konto,
wie es der erste Sync täte; hat das Konto schon einen Bestand, bleibt es dabei.
Annehmen geht über „Übergabe annehmen“ mit dem Code; „Meine Übergaben“ zeigt
offene und erhaltene Übergaben. Angenommene übernimmt die App beim Verkäufer
automatisch (B-38a): beim Start mit Konto, nach jeder Anmeldung und wenn sie
wieder in den Vordergrund kommt (höchstens einmal pro Minute), außerdem beim
Öffnen von „Meine Übergaben“. Offline wird es beim nächsten Anlass wiederholt.
Der Link `https://<domain>/t/<code>` erscheint, sobald die Webseite
steht (`BIRDBREEDER_WEB_URL`, Paket 3.6); bis dahin wird nur der Code geteilt.
QR-Scannen in der App folgt mit den Deep Links (Paket 3.7).

Der Server öffnet das Paket nie. Er verwaltet nur Code, Status, Zugriff und
Speicher. Die gesamte Fachlogik (Paket bauen, importieren, Ahnen abgleichen)
gibt es genau einmal, in Dart. Sie wird für Datei, Link, mit und ohne Sync
gleich genutzt.

### Regeln

- **Code:** 10 Zeichen, Base32 ohne verwechselbare Zeichen. Zufällig mit
  ausreichend Entropie, damit man ihn nicht erraten kann. Einmal gültig, läuft
  nach 7 Tagen ab, der Verkäufer kann ihn widerrufen (B-34).
- **Momentaufnahme:** Das Paket wird beim Erstellen eingefroren. Spätere
  Änderungen beim Verkäufer ändern es nicht.
- **Verkäufer ohne Sync (B-37):** Funktioniert genauso, denn die App lädt das
  Paket selbst hoch.
- **Vorschau ohne Konto:** zeigt Vogel (Art, Farbe, Geschlecht, Ringnummer), ein
  Vorschaubild, die Anzahl der Ahnen und den Verkäufernamen, falls angegeben.
  Keine Gesundheitsdaten.
- **Aufbewahrung:** Paket und Bilder in `transfers/<id>/` bleiben bis 7 Tage
  nach Erstellung. Nach der Annahme bleiben sie noch 24 Stunden, damit ein
  abgebrochener Import wiederholt werden kann. Danach werden sie gelöscht.
- **Doppelte Annahme:** `accept_transfer` setzt den Status in einer
  Transaktion. Ein zweiter Versuch eines **anderen** Nutzers bekommt „bereits
  angenommen“. Derselbe Käufer darf innerhalb der 24 Stunden erneut laden.
- **Eigene Übergabe:** Verkäufer und Käufer dürfen nicht derselbe Bestand sein.
- **Limit des Käufers:**
  - Mit Sync und voll ausgeschöpftem Kontingent wird trotzdem angenommen,
    danach gelten die Limit-Regeln aus Kapitel 01. Wir blockieren keine Käufe.
  - Bilder über dem Bild-Limit bleiben lokal (B-23).
- **Missbrauch:** Rate-Limit auf `transfer-public` und `accept_transfer`
  (B-64). Ein Konto darf höchstens 50 offene Übergaben haben.
- **Import in der App:** läuft in einer lokalen Transaktion. Schlägt er fehl,
  bleibt nichts halb importiert, und der Käufer kann es erneut versuchen.

## Datenmodell (Auszug)

Lokal, in `birds`:

| Spalte | Bedeutung |
|---|---|
| `origin_bird_id` | ID beim Verkäufer |
| `origin_workspace_id` | Bestand des Verkäufers (bei Datei-Import ohne Konto leer) |
| `origin_breeder` | Name des Verkäufers/Züchters als Text |
| `is_external` | `true` für mitgelieferte Ahnen: nur lesbar, zählt nicht, standardmäßig aus Listen ausgeblendet |
| `transfer_id` | Übergabe, aus der der Vogel stammt |

Kontakte am übergebenen Vogel (B-38b, B-38c):

| Feld | Beim Käufer | Beim Verkäufer |
|---|---|---|
| `owner` | eigener Kontakt (`is_app_user`) | bleibt |
| `bought_from` / `bought_at` / `bought_price` | Verkäufer-Kontakt, Annahmedatum, Preis | – |
| `breeder` | Verkäufer-Kontakt, wenn er der Züchter ist; sonst leer und Name in `origin_breeder` | bleibt |
| `sold_to` / `sold_at` / `final_price` | – | Käufer-Kontakt (nur mit Freigabe), Annahmedatum, Preis |
| Ahnen | Züchter nur als Text in `origin_breeder` | – |

Das Paket enthält dafür einen Block `seller` mit Name und Züchternummer aus dem
eigenen Kontakt des Verkäufers, keine Adresse, Telefonnummer oder E-Mail.

Externe Ahnen kann der Käufer später „übernehmen“, z. B. wenn er den Vater auch
kauft. Dann wird aus dem externen Vogel ein normaler.

Server: Tabelle `transfers`, siehe [04 Server](04-server.md).

## UI

- Vogel-Detail → Aktion „Übergeben“ mit den Optionen „Als Datei“ und „Per
  Link/QR“ (der zweite Weg nur mit Konto, sonst Hinweis auf das Gratis-Konto).
- Übergabe-Optionen als Bottom Sheet: Schalter pro Inhalt, Ahnen-Generationen
  (0–5), Basis/Vollständig, Preis.
- QR-Bildschirm mit Code, Link teilen, Ablaufdatum, Widerrufen.
- Liste „Meine Übergaben“ (offen/angenommen/abgelaufen) im Konto-Bereich.
- Import-Vorschau mit Zuordnungen und Bestätigung.
- Ahnentafel: Externe Ahnen sind farblich bzw. mit Symbol gekennzeichnet.
