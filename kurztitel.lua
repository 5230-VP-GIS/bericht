-- Eigener Filter (Bericht): Tabellen im PDF
-- 1) Kurzname fürs Tabellenverzeichnis: Attribut tbl-scap (Quarto unterstützt nur fig-scap)
-- 2) Lange Tabellen aus R-Chunks: Beschriftung nur auf der ersten Seite,
--    sonst erscheint die Tabelle pro Seite einmal im Tabellenverzeichnis

local function kurz_latex(text)
  local inl = pandoc.read(text, "markdown").blocks[1].content
  return pandoc.write(pandoc.Pandoc({pandoc.Plain(inl)}), "latex"):gsub("%s+$", "")
end

-- Kopf (bis \endhead) zusätzlich als \endfirsthead einfügen
local function erster_kopf(raw)
  local t = raw.text
  if t:find("\\endfirsthead", 1, true) or t:find("\\begin{longtable}", 1, true) then return nil end
  local pos = t:find("\\endhead", 1, true)
  if not pos then return nil end
  local kopf = t:sub(1, pos - 1)
  raw.text = kopf .. "\\endfirsthead\n" .. kopf .. t:sub(pos)
  return raw
end

local function bearbeite_chunk(div)
  local scap = div.attributes["tbl-scap"]
  local hat_caption = false
  div = div:walk({
    RawInline = function(r)
      if r.format == "latex" and r.text == "\\caption" then
        hat_caption = true
        if scap then r.text = "\\caption[" .. kurz_latex(scap) .. "]" end
        return r
      end
    end
  })
  if hat_caption then
    div = div:walk({ RawBlock = function(r) if r.format == "latex" then return erster_kopf(r) end end })
  end
  return div
end

return {
  {
    Table = function(tbl)
      local scap = tbl.attributes["tbl-scap"]
      if scap and FORMAT:match("latex") then
        tbl.caption.short = pandoc.read(scap, "markdown").blocks[1].content
        return tbl
      end
    end,
    Div = function(div)
      if FORMAT:match("latex") and div.classes:includes("cell") then
        return bearbeite_chunk(div)
      end
    end
  }
}
