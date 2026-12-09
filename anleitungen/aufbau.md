# Aufbau des Projekts

Aus denselben Kapiteln entstehen zwei Ausgaben: das **PDF** (`bericht.pdf`) und die **Website** (<https://5230-vp-gis.github.io/bericht/>). Der Text wird nur in `kapitel/` bearbeitet.

## Ordner und Dateien

| Pfad | Inhalt |
|---|---|
| `bericht.qmd` | Hauptdokument des PDF: Titel, Autorinnen und Autoren, bindet die Kapitel ein |
| `kapitel/` | Text aller Kapitel, Bilder in `kapitel/images/` |
| `tabellen/` | CSV-Tabellen aus den Analyse-Repos (für den Anhang) |
| `abkuerzungen.yml` | Abkürzungen |
| `VP_GIS_HS26.bib`, `taylor_francis_harvard_x.csl` | Literatur und Zitierstil |
| `kurztitel.lua` | Filter fürs PDF-Tabellenverzeichnis |
| `_extensions/` | Erweiterung acronyms |
| `index.qmd` | Startseite der Website (muss im Projektordner liegen) |
| `website/` | Alles Weitere nur für die Website: |
| `website/seiten/` | Seiten der Kapitel (`einleitung.qmd` … `anhang.qmd`), binden nur das Kapitel ein |
| `website/arbeitsschritte/` | Übersichten der Notebooks und die kopierten Notebooks selbst |
| `website/*.R`, `website/*.lua` | Kopier-Skript für die Notebooks und zwei Filter |
| `website/fhnw.scss` | Gestaltung der Website (Farben, Schrift), angelehnt an www.fhnw.ch |
| `anleitungen/` | Diese Anleitungen |

## Konfiguration

Die Einstellungen sind auf drei Dateien verteilt (Quarto-Profile):

| Datei | Inhalt | Aktiv bei |
|---|---|---|
| `_quarto.yml` | Gemeinsame Einstellungen: Sprache, Literatur, Abkürzungen, R-Code läuft im Projektordner | immer |
| `_quarto-pdf.yml` | PDF-Layout, Titelblatt, Kopf- und Fusszeile | `quarto render` (Standard) |
| `_quarto-website.yml` | Website: Seiten, Seitenleiste, Reihenfolge (muss im Projektordner liegen) | `--profile website` |

## Wo ändere ich was?

| Was | Wo |
|---|---|
| Text des Berichts | `kapitel/*.qmd` (gilt für PDF und Website) |
| Titel, Autorinnen und Autoren | `bericht.qmd` **und** `_quarto-website.yml` (unter `book:`) |
| PDF-Layout | `_quarto-pdf.yml` |
| Startseite der Website (Karten, Buttons) | `index.qmd` |
| Liste der Notebooks | `website/arbeitsschritte/revision.qmd`, `website/arbeitsschritte/agrarnutzungswechsel.qmd` |
| Reihenfolge und Titel in der Seitenleiste | `_quarto-website.yml` |
| Farben und Schrift der Website | `website/fhnw.scss` |

## Neues Hauptkapitel

1. Datei in `kapitel/` anlegen (z. B. `kapitel/5_00_Synthese.qmd`) und in `bericht.qmd` einbinden. Damit ist es im PDF.
2. Für die Website eine Einbinde-Seite in `website/seiten/` anlegen, z. B. `website/seiten/synthese.qmd`:

   ```markdown
   {{< include /kapitel/5_00_Synthese.qmd >}}
   ```

   Ist das Kapitel nicht nummeriert, zusätzlich eine Hilfsüberschrift davor setzen (siehe unten):

   ```markdown
   # Synthese {.unnumbered .hilfsueberschrift}

   {{< include /kapitel/5_00_Synthese.qmd >}}
   ```

3. In `_quarto-website.yml` die Seite (`website/seiten/synthese.qmd`) unter `project: render:` und unter `book: chapters:` (mit Titel für die Seitenleiste) eintragen.

## Besonderheiten der Website

- **Einbinde-Seiten:** Quarto liest Titel und Nummerierung der Website aus der Seite selbst, nicht aus eingebundenen Dateien. Darum stehen die Titel für die Seitenleiste in `_quarto-website.yml`, und nicht nummerierte Kapitel (Literatur, Abkürzungen, Hilfsmittel, Anhang) haben eine Hilfsüberschrift. Der Filter `website/hilfsueberschrift.lua` entfernt danach die doppelte Überschrift.
- **Unterordner `website/seiten/`:** Weil die Seiten der Website nicht im Projektordner liegen, beginnen alle Pfade in `kapitel/` mit `/` (siehe [Schreiben](schreiben.md#kapitel)). Im PDF macht Quarto daraus wieder `./kapitel/…`.
- **Abkürzungs-Links:** Im PDF verweisen Abkürzungen ins Verzeichnis im selben Dokument. Auf der Website leitet `website/abkuerzungen_links.lua` sie auf die Seite Abkürzungsverzeichnis um.
- **Notebooks:** `website/arbeitsschritte_kopieren.R` läuft vor jedem Website-Rendern und kopiert die gerenderten Notebooks aus `../Revision/html_githubpage/` und `../Agrarnutzungswechsel/html_githubpage/` nach `website/arbeitsschritte/`. Details in [Website aktualisieren](website.md).
