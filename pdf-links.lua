-- In the PDF, make links to another lecture's file land on that lecture. Written by Cheng Soon Ong.
-- A link such as [Variational Bayes](01-variational-bayes.qmd), which index.qmd uses, is a page
-- link in HTML, but the PDF is one document, where it would point at a file that isn't there.
-- For output other than HTML, this filter points it at the id of the file's first heading
-- (`# Variational Bayes {#sec-variational-bayes}`), or at the link's own #fragment if it has
-- one. A file whose first heading has no id keeps its link unchanged.

local heading_ids = {}

local function first_heading_id(file)
  if heading_ids[file] == nil then
    heading_ids[file] = false
    local f = io.open(quarto.project.directory .. "/" .. file, "r")
    if f then
      for line in f:lines() do
        if line:match("^# ") then
          heading_ids[file] = line:match("{[^}]*#([%w_:%-]+)") or false
          break
        end
      end
      f:close()
    end
  end
  return heading_ids[file]
end

function Link(link)
  if FORMAT:match("html") then return nil end
  local file, fragment = link.target:match("^([%w_%-]+%.qmd)#?(.*)$")
  if not file then return nil end
  local id = fragment ~= "" and fragment or first_heading_id(file)
  if not id then return nil end
  link.target = "#" .. id
  return link
end
