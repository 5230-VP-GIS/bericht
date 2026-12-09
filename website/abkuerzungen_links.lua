-- Website: Die Erweiterung acronyms verlinkt Abkürzungen auf #acronyms_KEY.
-- Im PDF liegt das Ziel im selben Dokument, auf der Website auf einer eigenen Seite.
-- Darum werden diese Links auf abkuerzungsverzeichnis.html umgeleitet.
-- quarto.project.offset: Pfad von der aktuellen Seite zum Projektordner (z. B. "../.." für website/arbeitsschritte/)
function Link(link)
  if FORMAT:match("html") and link.target:match("^#acronyms_") then
    local offset = (quarto.project and quarto.project.offset) or "."
    link.target = offset .. "/website/seiten/abkuerzungsverzeichnis.html" .. link.target
    return link
  end
end
