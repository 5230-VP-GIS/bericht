# Bericht 5230 – Geoinformation und Raumanalyse II

Quarto-Projekt für den Projektbericht «Revision der Arealstatistik und Agrarnutzungswechsel». Aus denselben Kapiteln entstehen das PDF und die Website.

- **Website:** <https://5230-vp-gis.github.io/bericht/>
- **Analysen:** [Revision](https://github.com/5230-VP-GIS/Revision) (Teilprojekt A), [Agrarnutzungswechsel](https://github.com/5230-VP-GIS/Agrarnutzungswechsel) (Teilprojekt B)

## Zusammenfassung

Der Boden kann CO~2~ freisetzen oder binden, je nachdem, wie er genutzt wird und wie sich diese Nutzung verändert. Das Treibhausgasinventar der Schweiz stützt sich dafür auf die Arealstatistik, die alle 9 bis 12 Jahre anhand von Luftbildern die Nutzung und Bedeckung von rund 4.1 Millionen Stichprobenpunkten erfasst. Wird ein Punkt falsch klassiert, kann ein Nutzungswechsel ausgewiesen werden, den es nie gegeben hat, oder ein tatsächlicher Wechsel unbemerkt bleiben. Im Rahmen des Vertiefungsprojekts GIS II wird deshalb in zwei Teilprojekten untersucht, wie sich die Revision der Arealstatistik auf die CO~2~-Bilanz auswirkt und wie zuverlässig die Arealstatistik Ackerland und Grünland unterscheidet.
 
Mit der laufenden Revision prüft das Bundesamt für Statistik die früheren Erhebungen der Arealstatistik und behebt Fehler in der Klassierung rückwirkend. Die revidierten Daten liegen bereits für zehn Kantone vor, sechs davon in der Nordwestschweiz bilden das Untersuchungsgebiet des ersten Teilprojekts. Verglichen werden die Daten vor und nach der Revision, die CO~2~-Wirkung ergibt sich aus der Differenz der Kohlenstoffvorräte. In der Erhebung 2013/18 wurden rund 3 % der Punkte korrigiert. Für das Treibhausgasinventar sind jedoch vor allem die Übergänge zwischen zwei Erhebungen massgebend. Von den Nutzungswechseln zwischen 2004/09 und 2013/18 sind 16 % betroffen, also rund fünfmal so viel. Wie viel CO~2~ dabei freigesetzt oder gebunden wird, hängt stark von der Art des Wechsels ab. So wirkt ein Wechsel vom Wald zum Grünland pro Hektare rund zwanzigmal stärker als einer vom Ackerland zum Grünland, den die Revision jedoch am häufigsten betrifft. Da sich zusätzliche Emissionen und zusätzliche Bindung durch die Korrekturen weitgehend ausgleichen, verschiebt sich die CO~2~-Bilanz um höchstens 3 % der bewegten CO~2~-Menge.

Ackerland und Grünland sind auf Luftbildern nur schwer voneinander zu trennen, weil auf Ackerland zeitweise auch Wiesen wachsen. Diese Kunstwiesen sind Teil der Fruchtfolge und zählen zum Ackerland, Dauerwiesen dagegen zum Grünland. Wie eine Fläche tatsächlich bewirtschaftet wird, zeigen die landwirtschaftlichen Kulturflächen, die der Kanton Zürich seit 2017 jährlich veröffentlicht. Das zweite Teilprojekt wertet sie bis 2025 aus und zeigt, dass Kunstwiesen meist zwei Jahre bestehen bleiben und danach in 95 % der Fälle wieder eine Ackerkultur folgt. Die Luftbilder der Arealstatistik stammen im Kanton Zürich mehrheitlich von 2016. Für den Vergleich wird die Kultur dieser Punkte deshalb mit einem Markov-Modell um ein Jahr zurückgerechnet, was in der Validierung bei 73 % der Punkte gelingt. Die so rekonstruierte Nutzung stimmt bei 88 % der Punkte mit der Arealstatistik überein. Abweichungen gibt es vor allem bei Kunstwiesen und Dauergrünland. Im direkten Vergleich für 2017 ordnet die Arealstatistik 12 % der Kunstwiesen den Naturwiesen zu und 18 % des Dauergrünlands dem Ackerland.

Beide Teilprojekte zeigen, dass die Übergänge zwischen Ackerland und Grünland in der Arealstatistik besonders unsicher sind. Wird eine Kunstwiese als Dauerwiese erfasst, kann ein scheinbarer Nutzungswechsel entstehen, der ins Treibhausgasinventar einfliesst. Die Wirkung ist gering, weil sich die Kohlenstoffvorräte von Ackerland und Grünland nur wenig unterscheiden. Die Emissionen einzelner Jahre können dadurch aber zu hoch oder zu tief ausfallen. Fehler zwischen Wald und Grünland wirken deutlich stärker. Wie häufig sie sind, ist noch zu prüfen.

## Am Bericht weiterarbeiten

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
