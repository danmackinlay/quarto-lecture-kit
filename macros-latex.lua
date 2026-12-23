-- Make the macros in _macros.qmd reach LaTeX as well as KaTeX. Written by Cheng Soon Ong.
-- _macros.qmd defines them in a hidden display-maths block of \gdef lines, which KaTeX reads
-- and which Quarto drops from PDF output, so LaTeX would never see them. For any output other
-- than HTML, this filter turns such a block into raw LaTeX before Quarto drops it. \gdef is
-- also plain TeX, so the definitions pass through unchanged, and repeating them in each
-- lecture is harmless. _macros.qmd stays the one source of the notation.
-- Each body gets an extra pair of braces, because LaTeX, unlike KaTeX, fails on an accent over
-- a macro whose expansion is several tokens: \check\bz would become \check\boldsymbol{z}.
-- KaTeX's own built-ins \R, \Z, \N, \argmin and \argmax are defined for LaTeX in _quarto.yml,
-- under format: pdf: include-in-header.

function Div(div)
  if FORMAT:match("html") or not div.classes:includes("hidden") then return nil end
  local defs, other = {}, false
  div:walk({
    Math = function(m)
      if m.text:match("^%s*\\gdef") then
        table.insert(defs, (m.text:gsub("(\\gdef\\%a+)(%b{})", "%1{%2}")))
      else
        other = true
      end
    end
  })
  if #defs == 0 or other then return nil end
  return pandoc.RawBlock("latex", table.concat(defs, "\n"))
end
