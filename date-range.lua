-- Zakres dat z miesiącami we wpisie (.entry-date), zapisany w źródle jako "A - B",
-- składa się w trzy linie: A, wyśrodkowany myślnik, B (np. 01/2025, -, 06/2025). Źródło
-- zostaje proste; wygląd (trzy linie na komputerze, jedna linia na telefonie)
-- załatwia styles.scss (.dr).
function Div(el)
  if not el.classes:includes('entry-date') then return nil end
  for i, b in ipairs(el.content) do
    if b.t == 'Para' or b.t == 'Plain' then
      local txt = pandoc.utils.stringify(b)
      local from, to = txt:match('^(.-) %- (.+)$')
      -- same lata (np. 2026 - 2027) zostają w jednej linii, bez zmian
      local years_only = from and to and from:match('^%d%d%d%d$') and to:match('^%d%d%d%d$')
      if from and to and not years_only then
        el.content[i] = pandoc.Plain({
          pandoc.Span({
            pandoc.Span({pandoc.Str(from)}, pandoc.Attr('', {'dr-from'})),
            pandoc.Span({pandoc.Str('-')}, pandoc.Attr('', {'dr-sep'})),
            pandoc.Span({pandoc.Str(to)}, pandoc.Attr('', {'dr-to'})),
          }, pandoc.Attr('', {'dr'}))
        })
      end
      break
    end
  end
  return el
end
