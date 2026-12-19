# 11 – Kostenmodell für 1.000 und 10.000 Konten

Paket 0.5, Grundlage für B-66. Alle Preise sind Supabase-Listenpreise
(Stand Dezember 2026, vor dem Wechsel auf Pro erneut prüfen).

## Gemessene Größen

| Größe | Wert | Herkunft |
|---|---|---|
| Datensätze je 500 Vögel | ca. 1.750 (500 Vögel, 137 Paare, 141 Bruten, 631 Eier, 145 Buchungen, 166 Gesundheitseinträge, Kontakte, Käfige) | `LargeFlock.build(birds: 500)` |
| Vogel als JSON | ca. 0,8 KB | ebenda |
| Datenbank je Datensatz | ca. 1 KB inkl. Indizes und Sync-Spalten | Annahme aus JSON-Größe |
| Datenbank je Vogel inkl. aller Bezüge | ca. 3,5 KB | 1.750 × 1 KB / 500 |
| Foto (Original) | ca. 300 KB | 1600 px Kante, JPEG 85 (B-20) |
| Vorschaubild | ca. 25 KB | 320 px Kante, JPEG 75 |
| Sync-Abruf | alle 5 Minuten bei offener App, dazu nach Änderungen | `SyncCubit.interval` |

## Annahmen zur Verteilung

| Stufe | Anteil | Aktive Vögel (Ø) | Vögel gesamt (× 2,5 für Historie) | Fotos je aktivem Vogel |
|---|---|---|---|---|
| Gratis-Konto | 70 % | 8 | 20 | 0,5 |
| Abo S | 15 % | 35 | 88 | 1 |
| Abo M | 10 % | 120 | 300 | 1,2 |
| Abo L | 5 % | 400 | 1.000 | 1,5 |

Nur Konten zählen. Wer lokal ohne Konto arbeitet, kostet nichts.

## Verbrauch

| Posten | je Gratis | je S | je M | je L | 1.000 Konten | 10.000 Konten |
|---|---|---|---|---|---|---|
| Datenbank | 0,07 MB | 0,3 MB | 1,05 MB | 3,5 MB | ca. 0,5 GB¹ | ca. 5 GB¹ |
| Dateispeicher | 1,3 MB | 11 MB | 47 MB | 195 MB | ca. 17 GB | ca. 170 GB |
| Traffic im Monat² | | | | | ca. 5 GB | ca. 50 GB |
| Anfragen am Tag³ | | | | | ca. 225.000 (≈ 3/s) | ca. 2,25 Mio. (≈ 26/s) |
| Edge Functions | | | | | wenige Tausend | wenige Zehntausend |

¹ Mit 30 % Aufschlag für Auth, Änderungsprotokoll, Papierkorb und Tabellenpflege.
² Vorschaubilder beim Verknüpfen eines Geräts, etwa 10 % der Originale pro
Monat geöffnet, dazu die Sync-Abrufe. Die Web-App selbst kommt von Cloudflare und
zählt nicht.
³ 1,5 Geräte je Konto, etwa 150 Anfragen je Gerät und Tag (eine Stunde offen).
Edge Functions laufen nur für Übergaben, Konto löschen, Webhooks und Zeitpläne.

## Kosten

| | Free-Plan | 1.000 Konten (Pro) | 10.000 Konten (Pro) |
|---|---|---|---|
| Grundpreis | 0 | 25 $ | 25 $ |
| Datenbank (8 GB enthalten) | 500 MB Grenze | 0 | 0 |
| Dateispeicher (100 GB enthalten, dann 0,021 $/GB) | 1 GB Grenze | 0 | ca. 1,50 $ |
| Traffic (250 GB enthalten, dann 0,09 $/GB) | 5 GB Grenze | 0 | 0 |
| Rechenleistung | | Micro (im Guthaben) | Small, ca. +15 $ |
| **Summe Supabase** | | **ca. 25 $** | **ca. 40–45 $** |

Dazu kommen die Fixkosten aus Kapitel 07 (SMTP, Rechtstexte, Apple). Store- und
Paddle-Anteile hängen am Umsatz, nicht an der Last.

## Einnahmen zum Vergleich

Netto nach Mehrwertsteuer und 15 % Store-Anteil: S ca. 2,14 €, M ca. 3,57 €,
L ca. 6,42 € im Monat.

| | 1.000 Konten | 10.000 Konten |
|---|---|---|
| Zahlende (30 %) | 300 | 3.000 |
| Einnahmen netto im Monat | ca. 1.000 € | ca. 10.000 € |
| Supabase-Anteil | ca. 2–3 % | unter 1 % |

## Folgerungen für B-66

- **Der Free-Plan reicht nicht für 1.000 Konten:** Die Datenbank liegt mit ca.
  0,5 GB an der Grenze, und die Fotos (17 GB) liegen weit über 1 GB. Für eine
  Beta mit wenigen Dutzend Nutzern reicht er (B-66 bleibt richtig).
- **Fotos sind der größte Posten.** Selbst bei 10.000 Konten kosten sie nur
  wenige Dollar im Monat, weil Pro 100 GB enthält. Externer S3-Speicher lohnt
  sich nicht (B-66 bleibt).
- **Die Datenbank bleibt klein.** 8 GB reichen bis weit über 10.000 Konten.
- **Rechenleistung ist der erste echte Engpass** bei etwa 10.000 Konten. Erst
  dann auf Small wechseln, nach Messung der CPU-Last in Supabase.
- **Kein Risiko durch Gratis-Konten:** 7.000 Gratis-Konten belegen zusammen
  ca. 0,5 GB Datenbank und 9 GB Fotos.
- **Ausgabenlimit:** Pro hat standardmäßig ein Ausgabenlimit (Spend Cap).
  Eingeschaltet lassen, bis die Last gemessen ist.

## Wann neu rechnen

- Wenn reale Zahlen vorliegen (nach R4/Beta): Anteile der Stufen, Fotos je
  Vogel, Anfragen je Gerät aus dem Supabase-Dashboard.
- Wenn Supabase die Preise ändert.
