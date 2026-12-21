-- Ficha lateral de la mediateca con vídeo de YouTube.
-- En HTML muestra una miniatura en grises que recupera el color al pasar el
-- cursor; el reproductor (youtube-nocookie) solo se carga al pulsar.
-- En PDF deja una línea con el código y el enlace a la ficha publicada.
--
-- {{< mediateca-video id="…" etiqueta="Escucha · Autor" titulo="Obra"
--     fecha="1958" codigo="EC-AUD-01" ficha="registro-materiales.qmd#ancla" >}}

local SITE = "https://rvx.github.io/CADENA-DE-TRANSDUCCION/"

local function arg(kwargs, key)
  local value = kwargs[key]
  if value == nil then return "" end
  return pandoc.utils.stringify(value)
end

local function escape_html(s)
  return (s:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"):gsub('"', "&quot;"):gsub("'", "&#39;"))
end

local function inline_md(s)
  if s == "" then return pandoc.Inlines({}) end
  return pandoc.utils.blocks_to_inlines(pandoc.read(s, "markdown").blocks)
end

local function player(id, titulo)
  local label = escape_html("Reproducir " .. titulo)
  local inner = table.concat({
    "<!doctype html><html lang='es'><meta charset='utf-8'><style>",
    "body{margin:0;font:16px system-ui,sans-serif}",
    "a{position:relative;display:grid;height:100vh;place-items:center;overflow:hidden;background:#222;color:#fff;border-radius:.3rem;text-decoration:none}",
    "img{position:absolute;inset:0;width:100%;height:100%;object-fit:cover;filter:grayscale(1);transition:filter .25s}",
    "a:hover img,a:focus-visible img{filter:none}",
    "a:focus-visible::after{content:'';position:absolute;inset:3px;border:2px solid #fff;box-shadow:0 0 0 1px #222;pointer-events:none}",
    "span{position:relative;display:grid;place-items:center;width:3rem;height:3rem;border-radius:50%;background:#222;font-size:1.25rem}",
    "</style>",
    "<a href='https://www.youtube-nocookie.com/embed/", id, "?playsinline=1&amp;autoplay=1' aria-label='", label, "'>",
    "<img src='https://i.ytimg.com/vi/", id, "/hqdefault.jpg' alt='' referrerpolicy='no-referrer'>",
    "<span aria-hidden='true'>▶</span></a></html>",
  })
  return table.concat({
    '<iframe title="', escape_html("Reproductor: " .. titulo), '" height="170"',
    ' style="display:block;width:100%;min-width:180px;border:0;margin:.35rem 0"',
    ' loading="lazy" allow="autoplay; encrypted-media; fullscreen"',
    ' referrerpolicy="strict-origin-when-cross-origin"',
    ' srcdoc="', escape_html(inner), '"></iframe>',
  })
end

-- Reproductor de audio para obras sin imagen necesaria.
-- {{< mediateca-audio src="https://…/obra.mp3" etiqueta="Escucha · Autor"
--     titulo="Obra" fecha="1922" codigo="EC-AUD-03" peaks="EC-AUD-03"
--     fuente="UbuWeb" fuente-url="https://…" ficha="registro-materiales.qmd#ancla" >}}
-- La forma de onda sale de assets/mediateca/peaks/<peaks>.json, generado con
-- tools/mediateca_peaks.py. Si falta, se dibuja una línea plana.

local function format_time(seconds)
  local s = math.floor((tonumber(seconds) or 0) + 0.5)
  return string.format("%d:%02d", s // 60, s % 60)
end

local function read_peaks(name)
  if name == "" or not name:match("^[%w_-]+$") then return nil end
  local root = (quarto.project and quarto.project.directory) or "."
  local file = io.open(root .. "/assets/mediateca/peaks/" .. name .. ".json", "r")
  if not file then return nil end
  local ok, data = pcall(pandoc.json.decode, file:read("a"), false)
  file:close()
  if ok and type(data) == "table" and type(data.peaks) == "table" then return data end
  return nil
end

local function wave_svg(peaks, class)
  local n = #peaks
  local parts = {
    '<svg class="', class, '" viewBox="0 0 ', tostring(n * 3), ' 40"',
    ' preserveAspectRatio="none" aria-hidden="true" focusable="false"><g fill="currentColor">',
  }
  for i, p in ipairs(peaks) do
    local h = math.max(1.2, (tonumber(p) or 0) * 38)
    parts[#parts + 1] = string.format('<rect x="%d" y="%.1f" width="2" height="%.1f"/>', (i - 1) * 3, (40 - h) / 2, h)
  end
  parts[#parts + 1] = "</g></svg>"
  return table.concat(parts)
end

local ICON_PLAY = '<svg class="ma-icon-play" viewBox="0 0 16 16" aria-hidden="true" focusable="false"><path d="M5 3.2v9.6L13 8z" fill="currentColor"/></svg>'
local ICON_PAUSE = '<svg class="ma-icon-pause" viewBox="0 0 16 16" aria-hidden="true" focusable="false"><path d="M4.5 3h2.6v10H4.5zM8.9 3h2.6v10H8.9z" fill="currentColor"/></svg>'

local function audio_player(src, titulo, data)
  local peaks = data and data.peaks or {}
  if #peaks == 0 then
    for i = 1, 160 do peaks[i] = 0 end
  end
  local duration = data and tonumber(data.duracion) or 0
  local t = escape_html(titulo)
  return table.concat({
    '<div class="ma-player" data-duration="', string.format("%.2f", duration), '">',
    '<audio controls preload="none" src="', escape_html(src), '"></audio>',
    '<div class="ma-ui">',
    '<button type="button" class="ma-play" aria-label="Reproducir: ', t, '">', ICON_PLAY, ICON_PAUSE, '</button>',
    '<div class="ma-wave" role="slider" tabindex="0" aria-label="Posición en ', t, '"',
    ' aria-valuemin="0" aria-valuemax="', string.format("%d", math.floor(duration)), '" aria-valuenow="0"',
    ' aria-valuetext="0:00 de ', format_time(duration), '">',
    wave_svg(peaks, "ma-base"), wave_svg(peaks, "ma-prog"),
    '</div>',
    '<div class="ma-time"><span class="ma-cur">0:00</span><span class="ma-dur">',
    duration > 0 and format_time(duration) or "", '</span></div>',
    '<p class="ma-error" hidden>No se ha podido cargar el audio. Puede escucharse en la fuente original.</p>',
    '</div></div>',
  })
end

local function external_link(text, url)
  return pandoc.Link(text, url, "", pandoc.Attr("", {}, { { "target", "_blank" }, { "rel", "noopener noreferrer" } }))
end

return {
  ["mediateca-audio"] = function(_, kwargs)
    local src = arg(kwargs, "src")
    if not src:match("^https://[%w%.%-]+/[%w%-%._~/%%]+%.[%w]+$") then
      error("mediateca-audio: src debe ser una URL https directa a un archivo de audio: " .. src)
    end
    local etiqueta = arg(kwargs, "etiqueta")
    local titulo = arg(kwargs, "titulo")
    local fecha = arg(kwargs, "fecha")
    local codigo = arg(kwargs, "codigo")
    local ficha = arg(kwargs, "ficha")
    local fuente = arg(kwargs, "fuente")
    local fuente_url = arg(kwargs, "fuente-url")
    if fuente_url ~= "" and not fuente_url:match("^https://") then
      error("mediateca-audio: fuente-url debe empezar por https://")
    end
    local peaks_name = arg(kwargs, "peaks")
    if peaks_name == "" then peaks_name = codigo end

    local obra = inline_md(titulo)
    local blocks = pandoc.Blocks({ pandoc.Para({ pandoc.Strong(inline_md(etiqueta)) }) })
    local obra_para = pandoc.Inlines({ pandoc.Emph(obra) })
    if fecha ~= "" then obra_para:insert(pandoc.Str(" (" .. fecha .. ")")) end
    blocks:insert(pandoc.Para(obra_para))

    local is_html = quarto.doc.is_format("html")
    if is_html then
      quarto.doc.add_html_dependency({
        name = "mediateca-audio",
        version = "1.0.0",
        scripts = { "mediateca-audio.js" },
        stylesheets = { "mediateca-audio.css" },
      })
      local data = read_peaks(peaks_name)
      if not data then
        quarto.log.warning("mediateca-audio: sin forma de onda para " .. peaks_name)
      end
      blocks:insert(pandoc.RawBlock("html", audio_player(src, pandoc.utils.stringify(obra), data)))
    end

    local links = pandoc.Inlines({})
    if fuente ~= "" and fuente_url ~= "" then
      links:insert(external_link("Fuente: " .. fuente, fuente_url))
    end
    if ficha ~= "" then
      if #links > 0 then links:extend({ pandoc.Space(), pandoc.Str("·"), pandoc.Space() }) end
      if is_html then
        local texto = codigo ~= "" and (codigo .. " · Ficha en la mediateca") or "Ficha en la mediateca"
        links:insert(pandoc.Link(texto, ficha))
      else
        local texto = codigo ~= "" and (codigo .. " · Ficha de escucha") or "Ficha de escucha"
        links:insert(pandoc.Link(texto, SITE .. ficha:gsub("%.qmd", ".html")))
      end
    end
    if #links > 0 then blocks:insert(pandoc.Para(links)) end
    return blocks
  end,

  ["mediateca-video"] = function(_, kwargs)
    local id = arg(kwargs, "id")
    if not id:match("^[%w_-]+$") then
      error("mediateca-video: id de YouTube no válido: " .. id)
    end
    local etiqueta = arg(kwargs, "etiqueta")
    local titulo = arg(kwargs, "titulo")
    local fecha = arg(kwargs, "fecha")
    local codigo = arg(kwargs, "codigo")
    local ficha = arg(kwargs, "ficha")

    local obra = inline_md(titulo)
    local blocks = pandoc.Blocks({ pandoc.Para({ pandoc.Strong(inline_md(etiqueta)) }) })
    local obra_para = pandoc.Inlines({ pandoc.Emph(obra) })
    if fecha ~= "" then obra_para:insert(pandoc.Str(" (" .. fecha .. ")")) end
    blocks:insert(pandoc.Para(obra_para))

    if quarto.doc.is_format("html") then
      blocks:insert(pandoc.RawBlock("html", player(id, pandoc.utils.stringify(obra))))
      if ficha ~= "" then
        local texto = codigo ~= "" and (codigo .. " · Ficha en la mediateca") or "Ficha en la mediateca"
        blocks:insert(pandoc.Para({ pandoc.Link(texto, ficha) }))
      end
      return blocks
    end

    if ficha ~= "" then
      local destino = ficha:gsub("%.qmd", ".html")
      local texto = codigo ~= "" and (codigo .. " · Ficha de escucha") or "Ficha de escucha"
      blocks:insert(pandoc.Para({ pandoc.Link(texto, SITE .. destino) }))
    end
    return blocks
  end,
}
