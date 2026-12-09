-- Website: Hilfsüberschriften der Einbinde-Seiten (website/seiten/literatur.qmd usw.)
--
-- Quarto erkennt nicht nummerierte Kapitel nur an der ersten Überschrift der Seite selbst,
-- nicht an eingebundenen Dateien. Darum steht in der Einbinde-Seite eine Hilfsüberschrift
-- {.unnumbered .hilfsueberschrift}, die Quarto als Seitentitel übernimmt. Die gleichlautende
-- Kapitelüberschrift aus kapitel/ erschiene dann doppelt, dieser Filter entfernt sie.
function Pandoc(doc)
  if not doc.meta.title then return nil end
  local titel = pandoc.utils.stringify(doc.meta.title)
  for i, b in ipairs(doc.blocks) do
    if b.t == "Header" and b.level == 1 then
      if pandoc.utils.stringify(b) == titel then
        doc.blocks:remove(i)
        return doc
      end
      return nil -- erste Überschrift ist eine andere: nichts tun
    end
  end
end
