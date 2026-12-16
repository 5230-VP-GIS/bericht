# PDF rendern

## Voraussetzungen

- **Quarto ≥ 1.4** (die mit RStudio mitgelieferte Version ist oft zu alt)
- **R** mit den Paketen `knitr`, `yaml` und `dplyr` (für die Tabellen im Anhang)
- **LaTeX** für das PDF (z. B. `quarto install tinytex`)
- Schriften **Times New Roman** und **Arial**

## Rendern

Im Projektordner `bericht/`:

```bash
quarto render
```

Das erzeugt `bericht.pdf` (und `bericht.html`). Beide sind nicht im Repo. Nur das PDF-Profil ist aktiv, die Website wird dabei nicht neu gebaut (siehe [Website aktualisieren](website.md)).

### RStudio (macOS)

Der Render-Button in RStudio funktioniert nicht, weil RStudio seine eigene, zu alte Quarto-Version verwendet. Gerendert wird deshalb im Terminal-Tab von RStudio mit dem vollen Pfad zum neuen Quarto:

```bash
/Applications/quarto/bin/quarto render
```

Falls der Pfad nicht existiert, `/usr/local/bin/quarto render` versuchen. Im normalen macOS-Terminal reicht `quarto render`.

### Einzelnes Kapitel testen

Kapitel werden nur über `bericht.qmd` eingebunden. Ein Kapitel allein zu rendern ergibt kein sinnvolles Dokument. Zum schnellen Kontrollieren eignet sich die Website-Vorschau, die nur geänderte Seiten neu rendert:

```bash
quarto preview --profile website
```
