# Bericht 5230 – Geoinformation und Raumanalyse II

Quarto-Projekt für den Projektbericht. Hauptdokument ist `bericht.qmd`, die Kapitel liegen in `kapitel/` und werden dort eingebunden.

## Voraussetzungen

- **Quarto ≥ 1.4** (die mit RStudio mitgelieferte Version ist oft zu alt)
- LaTeX für das PDF (z. B. `quarto install tinytex`)
- Schriften Times New Roman und Arial

## Abkürzungen

Die Erweiterung [acronyms](https://github.com/rchaput/acronyms) liegt im Repo unter `_extensions/` und muss nicht installiert werden.

- Abkürzungen in `abkuerzungen.yml` eintragen (`Kurzform: Langform`)
- Im Text: `{{< acr AS >}}` → erste Verwendung „Arealstatistik (AS)“, danach „AS“
- Nicht in Überschriften verwenden
- Das Abkürzungsverzeichnis wird automatisch erzeugt

## Rendern

Leider funktioniert der Render-Button in RStudio nicht mehr, weil RStudio dafür seine eigene, zu alte Quarto-Version verwendet. Gerendert wird deshalb im Terminal-Tab von RStudio (im Projektordner) mit dem vollen Pfad zum neuen Quarto:

```bash
/Applications/quarto/bin/quarto render
```

Falls der Pfad nicht existiert, `/usr/local/bin/quarto render` versuchen. Im normalen macOS-Terminal reicht `quarto render`.

## Website (GitHub Page)

Die Website zeigt den Bericht Kapitel für Kapitel, das PDF zum Herunterladen und die Arbeitsschritte (gerenderte Notebooks) der beiden Teilprojekte: <https://5230-vp-gis.github.io/bericht/>

Das PDF und die Website verwenden dieselben Kapitel in `kapitel/`. Die Konfiguration ist auf zwei Profile verteilt:

| Datei | Inhalt |
|---|---|
| `_quarto.yml` | Gemeinsame Einstellungen (Sprache, Literatur, Abkürzungen) |
| `_quarto-pdf.yml` | PDF, Standardprofil: `quarto render` funktioniert wie bisher |
| `_quarto-website.yml` | Website (Quarto-Book), Seitenleiste, Kapitelreihenfolge |

Für die Website gibt es im Projektordner kleine Seiten (`einleitung.qmd`, `anhang.qmd` usw.), die nur das Kapitel aus `kapitel/` einbinden. Der Text wird also weiterhin nur in `kapitel/` bearbeitet. `index.qmd` ist die Startseite, `arbeitsschritte/` enthält die Übersichten der Notebooks. Hilfsfilter und das Kopier-Skript liegen in `website/`.

### Website aktualisieren und publizieren

Die drei Repos müssen nebeneinander liegen (`5230/bericht`, `5230/Revision`, `5230/Agrarnutzungswechsel`).

1. In den Repos **Revision** und **Agrarnutzungswechsel** die Notebooks rendern (dafür braucht es die Rohdaten). Das Ergebnis landet jeweils im Ordner `html_githubpage/`:

   ```bash
   quarto render
   ```

2. Hier im Repo **bericht** das PDF rendern (wird auf der Website zum Herunterladen angeboten):

   ```bash
   quarto render
   ```

3. Website ansehen (optional). Kopiert vorher automatisch die Notebooks aus den beiden `html_githubpage/`-Ordnern nach `arbeitsschritte/`:

   ```bash
   quarto preview --profile website
   ```

4. Publizieren. Rendert die Website und schiebt sie auf den Branch `gh-pages`:

   ```bash
   quarto publish gh-pages --profile website
   ```

5. Die kopierten Notebooks unter `arbeitsschritte/` committen und pushen. So kann die Website später auch ohne Analyse-Repos und Rohdaten neu publiziert werden. Fehlt ein `html_githubpage/`-Ordner, bleibt die Kopie im Repo einfach bestehen.

Beim ersten Mal unter *Settings → Pages* im Repo **bericht** als Quelle den Branch `gh-pages` wählen. GitHub Pages funktioniert für eine kostenlose Organisation nur mit öffentlichen Repos.
