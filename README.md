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
