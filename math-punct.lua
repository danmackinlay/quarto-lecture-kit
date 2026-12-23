-- Keep punctuation that follows inline maths on the same line as the maths.
-- KaTeX lays a formula out as inline-blocks, and browsers allow a line break after an
-- inline-block even before a comma, so "$\Delta(Y)$," can leave the comma at the start of
-- the next line.  For HTML output this filter moves a word that starts with punctuation
-- and directly follows inline maths into the maths as \text{…}: "$x$," becomes
-- "$x\text{,}$", and "$i$’s" becomes "$i\text{’s}$".  The source stays as typed.
-- \text, not bare punctuation, because KaTeX spaces a bare ":" as a relation.

local LEADING = { [","] = true, ["."] = true, [";"] = true, [":"] = true,
                  [")"] = true, ["]"] = true, ["?"] = true, ["!"] = true,
                  ["’"] = true, ["”"] = true }

function Inlines(inlines)
  if not FORMAT:match("html") then return nil end
  local i = 1
  while i < #inlines do
    local m, s = inlines[i], inlines[i + 1]
    if m.t == "Math" and m.mathtype == "InlineMath" and s.t == "Str"
        and LEADING[pandoc.text.sub(s.text, 1, 1)]
        and not s.text:find("[\\{}$%%#&_^~]") then
      m.text = m.text .. "\\text{" .. s.text .. "}"
      inlines:remove(i + 1)
    end
    i = i + 1
  end
  return inlines
end
