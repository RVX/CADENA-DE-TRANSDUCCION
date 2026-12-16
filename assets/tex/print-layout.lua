local chapter_targets = {}

local function prepare_chapters(doc)
  local blocks = pandoc.Blocks({})
  local note_chapter
  local file
  for _, block in ipairs(doc.blocks) do
    blocks:insert(block)
    if block.t == "RawBlock" then
      local encoded = block.text:match("<!%-%- quarto%-file%-metadata: (.-) %-%->")
      if encoded then
        local metadata = quarto.json.decode(quarto.base64.decode(encoded))
        if metadata.bookItemFile then
          file = metadata.bookItemFile
        end
      end
    elseif block.t == "Header" and block.level == 1 and file then
      chapter_targets[file] = "#" .. block.identifier
      -- Los nodos se maquetan por separado, pero comparten capítulo de tesis.
      local chapter = file:match("^(c%d%d)[/\\]") or file
      if chapter ~= note_chapter then
        blocks:insert(pandoc.RawBlock("latex", "\\setcounter{sidenote}{1}"))
        note_chapter = chapter
      end
      file = nil
    end
  end
  chapter_targets["index.qmd"] = "#portada-pdf"
  doc.blocks = blocks
  return doc
end

function Header(header)
  if FORMAT:match("latex") and header.level == 1 and #header.content == 0 then
    return {}
  end
end

function Link(link)
  if FORMAT:match("latex") and chapter_targets[link.target] then
    link.target = chapter_targets[link.target]
    return link
  end
end

local function is_node(text)
  return text:match("^C%d%d%-%u+%-%d%d$")
end

local function node_box(text)
  return pandoc.RawInline("latex", "\\nodecode{" .. text .. "}")
end

local function print_index(div)
  div = div:walk({
    Header = function(header)
      header.classes:insert("unlisted")
      return header
    end,
    Code = function(code)
      if is_node(code.text) then
        return node_box(code.text)
      end
    end,
    Link = function(link)
      local text = pandoc.utils.stringify(link.content)
      if is_node(text) then
        if link.target:sub(1, 1) == "#" then
          link.content = {node_box(text)}
          return link
        end
        return node_box(text)
      end
    end,
    BulletList = function(list)
      local rows = pandoc.List()
      for i, item in ipairs(list.content) do
        rows:insert(pandoc.RawBlock("latex", "\\begin{samepage}"))
        rows:extend(item)
        rows:insert(pandoc.RawBlock("latex", "\\par\\end{samepage}"))
        if i < #list.content then
          rows:insert(pandoc.RawBlock("latex",
            "\\nobreak\\smallskip{\\color{bordeindice}\\hrule height 0.3pt}\\smallskip"))
        end
      end
      return rows
    end
  })
  local blocks = pandoc.List({
    pandoc.RawBlock("latex",
      "\\begin{addmargin}[0pt]{-\\dimexpr\\marginparwidth+\\marginparsep\\relax}"
      .. "\\indexfont")
  })
  local section_open = false
  for _, block in ipairs(div.content) do
    if block.t == "Header" then
      if section_open then
        blocks:insert(pandoc.RawBlock("latex", "\\end{samepage}"))
      end
      blocks:insert(pandoc.RawBlock("latex", "\\begin{samepage}"))
      section_open = true
    end
    blocks:insert(block)
  end
  if section_open then
    blocks:insert(pandoc.RawBlock("latex", "\\end{samepage}"))
  end
  blocks:insert(pandoc.RawBlock("latex", "\\end{addmargin}"))
  return blocks
end

local BLOQUES_REVISION = {
  ["propuesta"] = "7E22CE",
  ["por-revisar"] = "1D4ED8",
}

-- Coloured rules instead of a box: longtable cannot live inside tcolorbox.
local function revision_block(div, color)
  local rule = "\\par\\noindent{\\color[HTML]{" .. color .. "}\\rule{\\linewidth}{0.8pt}}\\par"
  local content = pandoc.List({pandoc.RawBlock("latex", rule)})
  content:extend(div.content)
  content:insert(pandoc.RawBlock("latex", rule))
  return content
end

function Div(div)
  if FORMAT:match("latex") and div.classes:includes("indice-tesis") then
    return print_index(div)
  end
  if FORMAT:match("latex") then
    for clase, color in pairs(BLOQUES_REVISION) do
      if div.classes:includes(clase) then
        return revision_block(div, color)
      end
    end
  end
  if not FORMAT:match("latex") or not div.classes:includes("column-page-right")
    or #div.content ~= 1 or div.content[1].t ~= "Table" then
    return
  end
  -- Keep wide tables in the text flow rather than on a separate float page.
  return {
    pandoc.RawBlock("latex",
      "\\begin{addmargin}[0pt]{-\\dimexpr\\marginparwidth+\\marginparsep\\relax}"
      .. "\\setstretch{1}\\fontsize{9.5}{13}\\selectfont"),
    div.content[1],
    pandoc.RawBlock("latex", "\\end{addmargin}")
  }
end

function CodeBlock(block)
  if not FORMAT:match("latex") or not block.classes:includes("quarto-title-block") then
    return
  end

  local meta = pandoc.read(block.text, "markdown").meta
  -- Keep Quarto's complete title block when chapter-level credits are present.
  if meta.author or meta.authors or meta["by-author"] or meta.date or meta.abstract then
    return
  end
  if not meta.subtitle then
    return {}
  end
  local subtitle = pandoc.write(pandoc.Pandoc({pandoc.Para(meta.subtitle)}), "latex")
  return pandoc.RawBlock("latex",
    "{\\lightfont\\fontsize{14}{20}\\selectfont " .. subtitle .. "\\par}")
end

local COLORES_REVISION = {
  ["por-verificar"] = "1B7A3E",
  ["por-citar"] = "A15C07",
  ["por-revisar"] = "1D4ED8",
}

function Span(span)
  if not FORMAT:match("latex") then
    return
  end
  local color
  for clase, valor in pairs(COLORES_REVISION) do
    if span.classes:includes(clase) then
      color = valor
    end
  end
  if not color then
    return
  end
  local content = pandoc.List({pandoc.RawInline("latex", "\\textcolor[HTML]{" .. color .. "}{")})
  content:extend(span.content)
  content:insert(pandoc.RawInline("latex", "}"))
  return content
end

local function wide_float(float)
  if not FORMAT:match("latex") or not float.classes:includes("column-page-right") then
    return
  end
  -- Quarto would emit a floating table*; keep wide tables in the text flow instead.
  float.classes = float.classes:filter(function(class)
    return class ~= "column-page-right"
  end)
  float.attributes["tbl-pos"] = "H"
  float.attributes["tbl-cap-location"] = "top"
  return {
    pandoc.RawBlock("latex",
      "\\begin{addmargin}[0pt]{-\\dimexpr\\marginparwidth+\\marginparsep\\relax}"
      .. "\\setstretch{1}\\fontsize{9.5}{13}\\selectfont"),
    float,
    pandoc.RawBlock("latex", "\\end{addmargin}")
  }
end

return {
  {Pandoc = prepare_chapters},
  {Header = Header, Link = Link, Div = Div, CodeBlock = CodeBlock, Span = Span,
   FloatRefTarget = wide_float}
}
