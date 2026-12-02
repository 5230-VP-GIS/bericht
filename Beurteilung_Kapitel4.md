# Beurteilung Kapitel 4 (Teilprojekt B): Fehler und Schwächen

Stand: Commit `87b4a76`. Pro Punkt abhaken, wenn erledigt, oder kommentieren.

---

## Inhaltliche Schwächen

### 1. Die grösste Abweichung in der eigenen Tabelle wird nicht erklärt ✅ umgesetzt

Im direkten Vergleich 2017 stimmt Dauergrünland nur zu 68,5 % mit der AS überein. 91 von 495 BLW-Dauergrünland-Punkten (18,4 %) klassiert die AS als Ackerland. Das ist mehr als der hervorgehobene Fall Kunstwiese → Naturwiese (12,2 %) und läuft in die Gegenrichtung.

**Umgesetzt:** Ein Satz in den Resultaten (4.4, Vergleich mit der AS) und ein Absatz in der Diskussion (FF-AG-2) mit möglichen Ursachen: Wiesenerneuerung, Dauerwiesen in Fruchtfolgeflächen. Die Beantwortung der Hauptforschungsfrage nennt jetzt beide Richtungen.

Kommentar:

### 2. BLW-Daten werden als Wahrheit behandelt ✅ umgesetzt

«Die AS unterschätzt die Agrarfläche», «nicht erkannt», «geht vor allem auf die Klassierung in der AS zurück». Beide Datensätze definieren Landwirtschaft unterschiedlich: Direktzahlungsflächen gegenüber Bedeckungsregeln der AS (bestockte Weide).

**Umgesetzt:** Neutrale Formulierungen in Methode, Resultaten (Text und Tabelle) und Diskussion. In der Diskussion steht jetzt ausdrücklich der Definitionsunterschied.

Kommentar:

### 3. Validierung ist optimistischer als die Anwendung

Training und Validierung nutzen dieselben Punkte, nur andere Jahre. Die Rekonstruktion 2016 liegt ausserhalb des beobachteten Zeitraums. Die gute Kalibrierung (ECE 0,4) ist darum fast erwartbar.

- [ ] Ein Satz als Grenze in der Diskussion (FF-AG-1c)

Kommentar:

### 4. Repräsentativität der Vergleichspunkte ✅ umgesetzt

Beide AS-Vergleiche stützen sich nur auf Gemeinden mit Daten ab 2017.

**Nachgerechnet:** In der Zusammensetzung sind die Punkte kaum verzerrt. Für 2025 liegen 40 / 49 / 10 % auf Acker / Dauergrünland / Kunstwiese, im ganzen Kanton 40 / 48 / 12 %. Die Schwäche ist also kleiner als zuerst angenommen. Bleiben die räumliche Häufung und die kleine Fallzahl bei Kunstwiesen (33 von 271, 95-%-Vertrauensintervall rund 9–17 %).

**Umgesetzt:** Absatz in der Diskussion (FF-AG-2) mit diesen Zahlen.

Kommentar:

### 5. Spekulationen, die mit den Daten prüfbar wären

- FF-AG-1a: «Ein Teil dürfte auf administrative Umteilungen zurückgehen.» Prüfbar: Wie viele Wechsel Kunstwiese → Dauergrünland folgen auf 5 oder mehr Jahre Kunstwiese (Umdeklaration nach sechs Jahren, VLN Art. 19)?
- Resultate: Wechsel Dauergrünland → Fruchtfolgefläche (2'407) sind häufiger als umgekehrt (1'673). Überraschend, wird aber nicht kommentiert.
- FF-AG-1b: «Darunter sind viele Kunstwiesen, die bereits vor 2017 angesät wurden und lange bestehen.» Nicht belegt, ausserdem beginnt die Beobachtung je nach Gemeinde erst 2018 oder 2019.

- [ ] Nachrechnen und belegen
- [ ] Spekulative Sätze abschwächen oder streichen

Kommentar:

### 6. Erklärung des Unsicherheitsmusters zu vorsichtig

Die Klasse mit über 90 % Top-1-Wahrscheinlichkeit (3'475 Punkte) besteht fast nur aus Dauergrünland (3'338). Ihre Übereinstimmung (84,8 %) entspricht der des Dauergrünlands (84,4 %). Das «könnte» im letzten Absatz von FF-AG-2 kann eine klare Aussage werden.

- [ ] Umformulieren

Kommentar:

### 7. CO₂-Relevanz bleibt offen

Einleitung (1.1) und Kapiteltitel («Unerkannte Wechsel …») versprechen mehr, als das Kapitel liefert.

- [ ] Grobe Grössenordnung ergänzen (Anteil Kunstwiesen am Ackerland × 12 % × rund 30 t CO₂/ha aus TP A)
- [ ] Titel und Einleitung an das Gelieferte anpassen

Kommentar:

### 8. Abschnitt «Grenzen» fehlt

TP A hat einen, TP B nicht. Verstreute Einschränkungen: nur Zürich und frühe Gemeinden, nur Hauptkultur pro Jahr, BLW nicht Ground Truth, kleine Fallzahlen, Validierung (Punkt 3).

- [ ] Kurzen Absatz am Ende der Diskussion ergänzen

Kommentar:

---

## Konkrete Fehler ✅ alle umgesetzt

| | Stelle | Fehler | Korrektur |
|---|---|---|---|
| ✅ | `4_03_Methode.qmd` Z. 14 | «validiert anhand von Daten aus Zürich **und der Nordwestschweiz**»: Eine NWS-Validierung gibt es nicht | «und der Nordwestschweiz» streichen |
| ✅ | `4_03_Methode.qmd` Z. 93 | Rendert als «((Guo et al. 2017), Abschnitt 2, Gleichung 3)»; «(Siehe» gross | `[@guoCalibrationModernNeural2017, Abschnitt 2, Gl. 3]`; «(siehe» |
| ✅ | `4_03_Methode.qmd` Z. 101 | «welche AS17-Klasse am häufigsten **beobachtet** wurde» klingt nach Zirkelschluss; die Zuordnung stammt aus der Code-Tabelle | «… anhand der Zuordnungstabelle der Kulturcodes ermittelt …» |
| ✅ | `4_01_Fragestellung.qmd` Z. 3 | Rendert als «Wie in (Kapitel 1.1) erläutert» | `Wie in @sec-ausgangslage erläutert` |
| ✅ | `4_01_Fragestellung.qmd` Z. 9 | «Um diese Frage zu beantworten werden 4 Unterfragen»: Komma fehlt, Zahl ausschreiben | «…zu beantworten, werden vier Unterfragen…» |
| ✅ | `4_01_Fragestellung.qmd` | «**FF-AG-2**:» Doppelpunkt ausserhalb des Fettdrucks | «**FF-AG-2:**» |
| ✅ | `4_04_Resultate.qmd` | 7'662 rekonstruiert, 5'502 verglichen: dass das die Punkte mit Flugjahr 2016 sind, fehlt | Halbsatz ergänzen |
| ✅ | `4_05_Diskussion.qmd` Überschrift FF-AG-2 | «2013-2018» mit Bindestrich | «2013–2018» |

## Formales (kapitelübergreifend) ✅ umgesetzt in Kapitel 4 und im Anhang-Teil TP B

- [x] **Dezimaltrennzeichen:** TP A «1.6 %», TP B «4,5 %». Einheitlich machen; in der Schweiz ist der Punkt üblich.
- [x] **Tausendertrennzeichen:** drei Varianten («12 000», «55’620», «7'662»). TP A nutzt «510'051».
- [x] **Prozentzeichen:** Tabelle Trefferquoten «61,1%» ohne Leerzeichen.
- [x] **Doppelter Verweis:** `4_03_Methode.qmd` Z. 28 verweist zweimal im selben Satz auf Abschnitt 4.3.1.1.
- [x] **Anzahl Kulturgruppen:** 13 bei der Typisierung, 12 beim Markov-Modell (ohne «Andere Nutzung»). Ein Halbsatz zur Erklärung.
