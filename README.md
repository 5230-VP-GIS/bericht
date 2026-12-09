# Bericht 5230 – Geoinformation und Raumanalyse II

Quarto-Projekt für den Projektbericht «Revision der Arealstatistik und Agrarnutzungswechsel». Aus denselben Kapiteln entstehen das PDF und die Website.

- **Website:** <https://5230-vp-gis.github.io/bericht/>
- **Analysen:** [Revision](https://github.com/5230-VP-GIS/Revision) (Teilprojekt A), [Agrarnutzungswechsel](https://github.com/5230-VP-GIS/Agrarnutzungswechsel) (Teilprojekt B)

## Zusammenfassung

Wie viel CO₂ die Schweiz durch die Nutzung ihres Bodens freisetzt oder bindet, berechnet das Treibhausgasinventar mit Flächen aus der Arealstatistik. Diese erfasst alle 9 bis 12 Jahre die Nutzung und Bedeckung von rund 4.1 Millionen Stichprobenpunkten. Zwei Dinge können die daraus abgeleiteten Nutzungswechsel verfälschen: Die laufende Revision korrigiert frühere Erhebungen rückwirkend, und Wechsel zwischen Ackerland und Grünland zwischen zwei Erhebungen bleiben unsichtbar. Beides untersucht dieser Bericht in je einem Teilprojekt.

Das erste Teilprojekt vergleicht in sechs Kantonen der Nordwestschweiz die Arealstatistik vor und nach der Revision und berechnet, wie sich die Kohlenstoffbilanz der Nutzungswechsel ändert. Die Revision wirkt auf die Wechsel viel stärker als auf die einzelnen Erhebungen: Zwischen 2004/09 und 2013/18 wurden nur 3 % der Punkte korrigiert, aber 16 % der Wechsel haben sich geändert. Meist kommen neue Wechsel hinzu, vor allem von Ackerland zu Dauergrünland. Die CO₂-Bilanz verschiebt sich dagegen um höchstens rund 3 % des umgesetzten CO₂, weil sich die Korrekturen weitgehend ausgleichen. Entscheidend ist dabei der Kohlenstoffvorrat: Wenige zusätzliche Wechsel vom Wald zum Grünland wiegen mehr als viele vom Ackerland zum Grünland.

Das zweite Teilprojekt wertet die jährlichen Kulturflächen des Kantons Zürich von 2017 bis 2025 aus. Die Kunstwiese erweist sich dabei als fester Teil der Fruchtfolge: Sie bleibt meist zwei Jahre bestehen, danach folgt fast immer wieder eine Ackerkultur. Ein Markov-Modell rechnet die Kulturgruppe des Vorjahres in 73 % der Fälle richtig zurück, häufiger als die Annahme einer gleichbleibenden Nutzung (61 %). Die so für 2016 rekonstruierte Nutzung stimmt bei 88 % der Punkte mit der Arealstatistik überein. Abweichungen gibt es vor allem zwischen Kunstwiese und Dauergrünland: Die Arealstatistik ordnet 12 % der Kunstwiesen den Naturwiesen zu und 18 % des Dauergrünlands dem Ackerland.

Beide Teilprojekte treffen sich an der Grenze zwischen Ackerland und Grünland: Hier korrigiert die Revision am meisten, und hier ist die Unterscheidung von Kunst- und Dauerwiese auf dem Luftbild besonders schwierig. Die CO₂-Bilanz reagiert auf die Revision nur schwach, die einzelnen Wechsel zwischen Ackerland und Grünland sind aber mit Vorsicht zu lesen.

## Am Bericht arbeiten

Was wo bearbeitet wird:

| Was | Wo |
|---|---|
| Text, Bilder und Tabellen der Kapitel | `kapitel/` |
| Abkürzungen | `abkuerzungen.yml` |
| Literatur | `VP_GIS_HS26.bib` (Export aus Zotero) |

Die wichtigsten Befehle, alle im Ordner `bericht/` im Terminal ausführen:

| Befehl | Was passiert |
|---|---|
| `quarto render` | Erzeugt den Bericht als `bericht.pdf`. Nach jeder Änderung am Text ausführen, um das Ergebnis zu prüfen. |
| `quarto preview --profile website` | Zeigt die Website im Browser an, nur lokal. Gut zum schnellen Kontrollieren einzelner Kapitel. |
| `quarto publish gh-pages --profile website` | Lädt die Website mit dem aktuellen PDF hoch. Vorher `quarto render` ausführen, damit das PDF aktuell ist. |

Details stehen in den Anleitungen unten.

## Anleitungen

| Anleitung | Inhalt |
|---|---|
| [Rendern](anleitungen/rendern.md) | Voraussetzungen, PDF erzeugen, RStudio unter macOS |
| [Schreiben](anleitungen/schreiben.md) | Kapitel, Querverweise, Abkürzungen, Literatur, Bilder und Tabellen aus den Analysen |
| [Website aktualisieren](anleitungen/website.md) | Notebooks rendern, Website publizieren, Probleme |
| [Aufbau](anleitungen/aufbau.md) | Ordner, Konfiguration, wo was geändert wird, neues Hauptkapitel |
