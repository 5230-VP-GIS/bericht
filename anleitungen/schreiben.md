# Am Bericht schreiben

## Kapitel

Jedes Kapitel ist eine eigene Datei in `kapitel/`. Die Nummer im Dateinamen entspricht der Kapitelnummer, z. B. `3_04_Resultate.qmd` = Kapitel 3.4. Die Hauptkapitel (`x_00_…`) binden ihre Unterkapitel ein, `bericht.qmd` bindet die Hauptkapitel ein.

Neues Unterkapitel: Datei anlegen und im passenden Hauptkapitel einbinden:

```markdown
{{< include /kapitel/3_06_NeuesUnterkapitel.qmd >}}
```

Pfade für Includes und Bilder immer **mit `/` am Anfang** angeben, also `/kapitel/…`. Der Schrägstrich steht für den Projektordner. Ohne ihn funktioniert das PDF zwar noch, auf der Website fehlen dann aber Kapitel oder Bilder, weil die Seiten der Website im Unterordner `website/seiten/` liegen. Dateien in R-Chunks (z. B. `read.csv("tabellen/…")`) werden ohne `/` angegeben, sie werden immer vom Projektordner aus gelesen.

Für ein neues Hauptkapitel muss zusätzlich die Website angepasst werden, siehe [Aufbau](aufbau.md#neues-hauptkapitel).

## Querverweise

Überschriften, Abbildungen und Tabellen bekommen eine ID und werden mit `@` referenziert:

| Element | ID | Verweis im Text |
|---|---|---|
| Kapitel | `# Methode {#sec-revision-methode}` | `@sec-revision-methode` |
| Abbildung | `![Beschriftung](/kapitel/images/…png){#fig-karte}` | `@fig-karte` |
| Tabelle | `: Beschriftung {#tbl-perioden}` | `@tbl-perioden` |

Die Verweise funktionieren im PDF und über die Seiten der Website hinweg.

## Abkürzungen

Die Erweiterung [acronyms](https://github.com/rchaput/acronyms) liegt im Repo unter `_extensions/` und muss nicht installiert werden.

- Abkürzungen in `abkuerzungen.yml` eintragen (`Kurzform: Langform`)
- Im Text: `{{< acr AS >}}` → erste Verwendung «Arealstatistik (AS)», danach «AS»
- Nicht in Überschriften verwenden
- Das Abkürzungsverzeichnis wird automatisch erzeugt, mit allen Einträgen der Datei. Unbenutzte Einträge also dort löschen.

## Literatur

Die Literatur kommt aus `VP_GIS_HS26.bib` (Export aus Zotero), zitiert wird im Stil `taylor_francis_harvard_x.csl`.

- `[@schluessel]` → (Autor Jahr)
- `[@schluessel, S. 3]` → mit Seitenangabe
- `[BFS -@schluessel]` → eigener Text statt Autor, z. B. bei Abkürzungen

Das Literaturverzeichnis wird automatisch erzeugt.

## Bilder und Tabellen aus den Analyse-Repos

Grafiken und Tabellen werden in den Repos **Revision** und **Agrarnutzungswechsel** erzeugt. Sie aktualisieren sich im Bericht **nicht automatisch**, sondern werden von Hand kopiert:

| Was | Ziel im Bericht |
|---|---|
| Grafiken (PNG) | `kapitel/images/Revision/` bzw. `kapitel/images/Agrarflaechen/` |
| Tabellen (CSV) | `tabellen/Revision/` bzw. `tabellen/Agrarflaechen/` |

Nach einer Änderung in der Analyse also die betroffenen Dateien neu kopieren und den Bericht neu rendern.

## Tabellen im Tabellenverzeichnis

Lange Beschriftungen erscheinen im PDF-Tabellenverzeichnis gekürzt, wenn ein Kurztitel angegeben ist:

```markdown
: Lange Beschriftung mit Quelle {#tbl-perioden tbl-scap="Kurztitel"}
```

Bei Tabellen aus R-Chunks: `#| tbl-scap: "Kurztitel"`. Umgesetzt wird das vom Filter `kurztitel.lua`.

## Nur im PDF oder nur auf der Website

Seitenumbrüche (`{{< pagebreak >}}`) und LaTeX-Code in ```` ```{=latex} ```` wirken nur im PDF, auf der Website werden sie ignoriert. Für andere Inhalte, die nur in einem Format erscheinen sollen:

```markdown
::: {.content-visible when-format="pdf"}
Nur im PDF
:::
```
