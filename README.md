# Bericht 5230 – Geoinformation und Raumanalyse II

Quarto-Projekt für den Projektbericht «Revision der Arealstatistik und Agrarnutzungswechsel». Aus denselben Kapiteln entstehen das PDF und die Website.

- **Website:** <https://5230-vp-gis.github.io/bericht/>
- **Analysen:** [Revision](https://github.com/5230-VP-GIS/Revision) (Teilprojekt A), [Agrarnutzungswechsel](https://github.com/5230-VP-GIS/Agrarnutzungswechsel) (Teilprojekt B)

## Kurz

```bash
quarto render                                # PDF erzeugen
quarto preview --profile website             # Website lokal ansehen
quarto publish gh-pages --profile website    # Website publizieren
```

Text bearbeiten in `kapitel/`, Abkürzungen in `abkuerzungen.yml`, Literatur in `VP_GIS_HS26.bib`.

## Anleitungen

| Anleitung | Inhalt |
|---|---|
| [Rendern](anleitungen/rendern.md) | Voraussetzungen, PDF erzeugen, RStudio unter macOS |
| [Schreiben](anleitungen/schreiben.md) | Kapitel, Querverweise, Abkürzungen, Literatur, Bilder und Tabellen aus den Analysen |
| [Website aktualisieren](anleitungen/website.md) | Notebooks rendern, Website publizieren, Probleme |
| [Aufbau](anleitungen/aufbau.md) | Ordner, Konfiguration, wo was geändert wird, neues Hauptkapitel |
