# Website aktualisieren

Die Website <https://5230-vp-gis.github.io/bericht/> wird **nicht automatisch** aktualisiert. Nach Änderungen am Bericht oder an den Notebooks muss jemand sie lokal rendern und publizieren. Das dauert etwa 5 Minuten.

## Was brauche ich?

- **Quarto ≥ 1.4**, R mit den Paketen der Analyse, LaTeX und die Schriften Times New Roman und Arial (wie fürs PDF, siehe [Rendern](rendern.md))
- Schreibrechte auf das Repo `bericht`
- Die drei Repos **nebeneinander** im selben Ordner:

  ```
  5230/
  ├── bericht/
  ├── Revision/
  └── Agrarnutzungswechsel/
  ```

- Nur wenn Notebooks neu gerendert werden: die **Rohdaten** in den beiden Analyse-Repos (vom S-Laufwerk, siehe README dort)

Unter macOS im RStudio-Terminal statt `quarto` den vollen Pfad verwenden: `/Applications/quarto/bin/quarto` (siehe [Rendern](rendern.md)).

## Welcher Fall trifft zu?

| Was hat sich geändert? | Schritte |
|---|---|
| Nur Text, Bilder oder Tabellen im Bericht (`kapitel/`) | **B** |
| Notebooks in Revision oder Agrarnutzungswechsel | **A**, dann **B** |

### A: Notebooks neu rendern (nur wenn sie sich geändert haben)

Im Repo, dessen Notebooks sich geändert haben, also in **Revision** und/oder **Agrarnutzungswechsel**:

```bash
git pull
quarto render
```

Das Ergebnis landet im Ordner `html_githubpage/`. Er wird nicht committet, sondern in Schritt B kopiert.

> **Achtung Agrarnutzungswechsel:** Die Notebooks schreiben beim Rendern auch Zwischenergebnisse neu, etwa `Analyse/06_Markov_Funktionen.R`. Danach mit `git status` prüfen und ungewollte Änderungen verwerfen, z. B. mit `git restore Analyse/06_Markov_Funktionen.R`.

### B: Website publizieren

Im Repo **bericht**:

```bash
git pull
quarto render                               # 1. PDF neu erzeugen (wird auf der Website verlinkt)
quarto publish gh-pages --profile website   # 2. Website rendern und publizieren
```

Bei Schritt 2 kopiert ein Skript zuerst die Notebooks aus den Ordnern `../Revision/html_githubpage/` und `../Agrarnutzungswechsel/html_githubpage/` nach `website/arbeitsschritte/`. Fehlt ein Ordner, bleibt die bisherige Kopie stehen (Meldung «nicht gefunden, bestehende Kopie bleibt»). Das ist in Ordnung, wenn sich diese Notebooks nicht geändert haben.

Falls Quarto fragt, ob publiziert werden soll, mit `Y` bestätigen.

Wenn in Schritt A Notebooks gerendert wurden, die neuen Kopien committen:

```bash
git add website/arbeitsschritte
git commit -m "Notebooks auf der Website aktualisiert"
git push
```

Nach 1–2 Minuten ist die neue Version online. Im Browser eventuell neu laden (Ctrl/Cmd + Shift + R).

## Vorschau ohne Publizieren

```bash
quarto preview --profile website
```

Öffnet die Website lokal im Browser und lädt bei Änderungen neu. Mit Ctrl + C beenden.

## Wo ändere ich was?

Siehe [Aufbau des Projekts](aufbau.md).

## Probleme

| Meldung | Lösung |
|---|---|
| `the remote origin does not have a branch named "gh-pages"` | Der Branch `gh-pages` wurde gelöscht. Einmal neu anlegen: `git commit-tree $(git hash-object -t tree /dev/null) -m "gh-pages"` ausführen und die ausgegebene ID mit `git push origin <ID>:refs/heads/gh-pages` pushen, dann neu publizieren. |
| `Der Prozess kann nicht auf die Datei zugreifen` (Windows) | Ein Programm hat den Ordner `_site` offen (Explorer, Terminal, Browser-Vorschau). Schliessen und neu starten. |
| Website zeigt 404 | Unter *Settings → Pages* prüfen, dass der Branch `gh-pages` (Ordner `/ (root)`) gewählt und das Repo öffentlich ist. |
| Notebook-Links führen ins Leere | Die Notebooks wurden noch nie kopiert: Schritt A für beide Repos ausführen, dann Schritt B. |
| PDF-Link auf der Website zeigt alte Version | `quarto render` vor `quarto publish` vergessen. |
