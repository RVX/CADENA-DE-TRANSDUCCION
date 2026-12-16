--[[
Enlaza en la web la primera aparición de cada término del glosario en cada
capítulo del ensayo; las siguientes quedan como texto para no saturar la lectura.
Un capítulo es una carpeta (c01/, c02/…) o, fuera de ellas, una página suelta.
Como cada página se renderiza por separado, antes de procesarla se recorren las
páginas anteriores del mismo capítulo (en el orden del menú de _quarto.yml) y se
dan por enlazados los términos que ya aparecieron en ellas.
Los términos, sus anclas y las formas que se buscan se leen
de glosario.qmd (atributo «formas» de cada entrada), de modo que el glosario es
la única fuente. Las fichas de autores se leen igual de autores.qmd y enlazan
con esa página. El enlace lleva la definición en data-definicion; el script de
assets/head-theme.html la muestra al pasar el puntero.
]]

local EXCLUIDAS = {
  ["glosario.qmd"] = true,
  ["index.qmd"] = true,
  ["sintesis.qmd"] = true,
  ["indice.qmd"] = true,
  ["referencias.qmd"] = true,
  ["bibliografia.qmd"] = true,
  ["registro-materiales.qmd"] = true,
  ["criterios-editoriales.qmd"] = true,
  ["laboratorio-plataforma.qmd"] = true,
}

local PUNTUACION = {
  ".", ",", ";", ":", "!", "?", "¡", "¿", "(", ")", "[", "]", "«", "»",
  "“", "”", "‘", "’", "\"", "'", "—", "–", "…",
}

local FUENTES = {
  { pagina = "glosario.qmd", pie = "Glosario" },
  { pagina = "autores.qmd", pie = "Autores" },
}

local terminos = {}
local prefijo = ""
local ya_enlazados = {}

local function solo_puntuacion(s)
  for _, signo in ipairs(PUNTUACION) do
    s = s:gsub(signo:gsub("%p", "%%%0"), "")
  end
  return s == ""
end

local function cargar_fuente(directorio, fuente)
  local fichero = io.open(pandoc.path.join({ directorio, fuente.pagina }), "r")
  if not fichero then
    return
  end
  local texto = fichero:read("a")
  fichero:close()

  pandoc.read(texto, "markdown"):walk({
    DefinitionList = function(lista)
      for _, item in ipairs(lista.content) do
        local termino, definiciones = item[1], item[2]
        for _, il in ipairs(termino) do
          if il.t == "Span" and il.identifier ~= "" and il.attributes.formas and #definiciones > 0 then
            local entrada = {
              id = il.identifier,
              nombre = pandoc.utils.stringify(il.content),
              definicion = pandoc.utils.stringify(definiciones[1]),
              pagina = fuente.pagina,
              pie = fuente.pie,
            }
            for forma in il.attributes.formas:gmatch("[^|]+") do
              local palabras = {}
              for palabra in forma:gmatch("%S+") do
                table.insert(palabras, pandoc.text.lower(palabra))
              end
              if #palabras > 0 then
                table.insert(terminos, { entrada = entrada, palabras = palabras })
              end
            end
          end
        end
      end
    end,
  })
end

local function cargar_glosario(directorio)
  for _, fuente in ipairs(FUENTES) do
    cargar_fuente(directorio, fuente)
  end

  -- Las formas más largas tienen prioridad («espectro electromagnético» antes que «espectro»).
  table.sort(terminos, function(a, b)
    return #a.palabras > #b.palabras
  end)
end

-- Si las palabras de la forma empiezan en la posición i, devuelve el índice
-- final, la puntuación previa y posterior, y el texto coincidente.
local function coincide(elementos, i, palabras)
  local p, antes_total, despues_total = i, "", ""
  local contenido = pandoc.Inlines({})
  for k, palabra in ipairs(palabras) do
    if k > 1 then
      local separador = elementos[p]
      if not separador or (separador.t ~= "Space" and separador.t ~= "SoftBreak") then
        return nil
      end
      contenido:insert(pandoc.Space())
      p = p + 1
    end
    local el = elementos[p]
    if not el or el.t ~= "Str" then
      return nil
    end
    local a, b = pandoc.text.lower(el.text):find(palabra, 1, true)
    if not a then
      return nil
    end
    local antes, despues = el.text:sub(1, a - 1), el.text:sub(b + 1)
    if (k > 1 and antes ~= "") or not solo_puntuacion(antes) then
      return nil
    end
    if (k < #palabras and despues ~= "") or not solo_puntuacion(despues) then
      return nil
    end
    if k == 1 then
      antes_total = antes
    end
    if k == #palabras then
      despues_total = despues
    end
    contenido:insert(pandoc.Str(el.text:sub(a, b)))
    p = p + 1
  end
  return p - 1, antes_total, despues_total, contenido
end

local CONTENEDORES = {
  Emph = true, Strong = true, Span = true, Quoted = true, Underline = true,
  SmallCaps = true, Strikeout = true, Superscript = true, Subscript = true,
}

-- Texto del menú y la navegación que Quarto pasa por los filtros; no se enlaza.
local function es_navegacion(el)
  return el.classes and (el.classes:includes("quarto-markdown-envelope-contents")
    or el.classes:includes("quarto-navigation-envelope"))
end

local function enlazar(elementos)
  local salida = pandoc.Inlines({})
  local cambiado = false
  local i = 1
  while i <= #elementos do
    local el = elementos[i]
    local enlazado = false
    if el.t == "Str" then
      for _, t in ipairs(terminos) do
        local fin, antes, despues, contenido = coincide(elementos, i, t.palabras)
        -- Una forma ya enlazada en el capítulo se consume igualmente, para que
        -- una forma más corta («espectro») no se enlace dentro de ella.
        if fin and ya_enlazados[t.entrada.id] then
          for k = i, fin do
            salida:insert(elementos[k])
          end
          i = fin + 1
          enlazado = true
          break
        end
        if fin then
          ya_enlazados[t.entrada.id] = true
          if antes ~= "" then
            salida:insert(pandoc.Str(antes))
          end
          salida:insert(pandoc.Link(contenido, prefijo .. t.entrada.pagina .. "#" .. t.entrada.id, "", pandoc.Attr("", { "termino-glosario" }, {
            ["data-termino"] = t.entrada.nombre,
            ["data-definicion"] = t.entrada.definicion,
            ["data-fuente"] = t.entrada.pie,
          })))
          if despues ~= "" then
            salida:insert(pandoc.Str(despues))
          end
          i = fin + 1
          enlazado, cambiado = true, true
          break
        end
      end
    end
    if not enlazado then
      -- Se entra en cursivas, negritas, etc. en el acto para respetar el orden de lectura.
      if CONTENEDORES[el.t] and not es_navegacion(el) and not (el.t == "Span" and el.attributes.formas) then
        local interior = enlazar(el.content)
        if interior then
          el.content = interior
          cambiado = true
        end
      end
      salida:insert(el)
      i = i + 1
    end
  end
  if cambiado then
    return salida
  end
end

local function no_descender(el)
  return el, false
end

local recorrido = {
  traverse = "topdown",
  Header = no_descender,
  Link = no_descender,
  Cite = no_descender,
  Code = no_descender,
  CodeBlock = no_descender,
  Div = function(div)
    if div.classes:includes("referencias-capitulo") or es_navegacion(div) then
      return div, false
    end
  end,
  Span = function(span)
    -- La propia entrada de una ficha (autores.qmd) no se enlaza a sí misma.
    if es_navegacion(span) or span.attributes.formas then
      return span, false
    end
  end,
  Inlines = enlazar,
}

-- Páginas del mismo capítulo (misma carpeta) que preceden a la actual en el menú.
local function paginas_anteriores(proyecto, relativa)
  local carpeta = relativa:match("^(.*)/[^/]+$")
  if not carpeta then
    return {}
  end
  local fichero = io.open(pandoc.path.join({ proyecto, "_quarto.yml" }), "r")
  if not fichero then
    return {}
  end
  local anteriores = {}
  for linea in fichero:lines() do
    local ruta = linea:match("href:%s*([^%s#]+%.qmd)")
    if ruta then
      if ruta == relativa then
        break
      end
      if ruta:match("^(.*)/[^/]+$") == carpeta and not EXCLUIDAS[ruta] then
        table.insert(anteriores, ruta)
      end
    end
  end
  fichero:close()
  return anteriores
end

local function marcar_anteriores(proyecto, relativa)
  for _, ruta in ipairs(paginas_anteriores(proyecto, relativa)) do
    local fichero = io.open(pandoc.path.join({ proyecto, ruta }), "r")
    if fichero then
      local texto = fichero:read("a")
      fichero:close()
      local ok, previo = pcall(pandoc.read, texto, "markdown")
      if ok and previo.meta["glosario-enlaces"] ~= false then
        -- Solo se actualiza ya_enlazados; el resultado se descarta.
        previo.blocks:walk(recorrido)
      end
    end
  end
end

function Pandoc(doc)
  if not quarto.doc.is_format("html") or doc.meta["glosario-enlaces"] == false then
    return doc
  end
  local proyecto = quarto.project.directory
  local entrada = quarto.doc.input_file
  if not proyecto or not entrada then
    return doc
  end
  local relativa = pandoc.path.make_relative(entrada, proyecto):gsub("\\", "/")
  if EXCLUIDAS[relativa] then
    return doc
  end
  local _, profundidad = relativa:gsub("/", "")
  prefijo = string.rep("../", profundidad)

  cargar_glosario(proyecto)
  if #terminos == 0 then
    return doc
  end
  ya_enlazados = {}
  marcar_anteriores(proyecto, relativa)
  doc.blocks = doc.blocks:walk(recorrido)
  return doc
end
