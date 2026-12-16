# Holt die gerenderten Notebooks der Analyse-Repos in die Website.
#
# Läuft automatisch vor `quarto render --profile website` (pre-render),
# kann aber auch allein ausgeführt werden: Rscript website/arbeitsschritte_kopieren.R
#
# Erwartet, dass die Repos neben diesem liegen:
#   5230/bericht/                         (dieses Repo)
#   5230/Revision/html_githubpage/        (quarto render im Repo Revision)
#   5230/Agrarnutzungswechsel/html_githubpage/
#
# Fehlt ein Ordner, bleibt die bereits im Repo gespeicherte Kopie unverändert.
# Die Kopien unter website/arbeitsschritte/ werden committet, damit die Website auch
# ohne Analyse-Repos und Rohdaten publiziert werden kann.

quellen <- c(
  revision             = "../Revision/html_githubpage",
  agrarnutzungswechsel = "../Agrarnutzungswechsel/html_githubpage"
)

for (name in names(quellen)) {
  quelle <- quellen[[name]]
  ziel <- file.path("website", "arbeitsschritte", name)

  if (!dir.exists(quelle)) {
    message("Arbeitsschritte ", name, ": ", quelle, " nicht gefunden, bestehende Kopie bleibt.")
    next
  }

  unlink(ziel, recursive = TRUE)
  dir.create(ziel, recursive = TRUE)
  dateien <- list.files(quelle, recursive = TRUE, all.files = FALSE)
  for (d in dateien) {
    dir.create(file.path(ziel, dirname(d)), recursive = TRUE, showWarnings = FALSE)
    file.copy(file.path(quelle, d), file.path(ziel, d), overwrite = TRUE)
  }
  message("Arbeitsschritte ", name, ": ", length(dateien), " Dateien aus ", quelle, " kopiert.")
}
