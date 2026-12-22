# CADENA DE TRANSDUCCIÓN

Sitio web que documenta el proyecto de investigación y la tesis doctoral de Víctor Mazón Gardoqui a través de capítulos temáticos sobre percepción sonora, infrasonido, conducción ósea y mediación comunitaria.


**Sitio publicado:** https://rvx.github.io/CADENA-DE-TRANSDUCCION/


**Repositorio:** https://github.com/RVX/CADENA-DE-TRANSDUCCION


Construido con **[Quarto](https://quarto.org/)**.

---

## Trabajo diario: una página cada vez

Abre el `.qmd` que estés redactando. Pulsa **Ctrl + Shift + P → Tareas: Ejecutar tarea** y selecciona:

- **Generar HTML de página actual:** renderiza el `.qmd` activo para verlo en Go Live, sin regenerar el PDF.
- **Previsualizar página actual:** usa el servidor de Quarto y renderiza al guardar.
- **Generar web de tesis:** comprobación global del HTML, no del contenido de los PDF.
- **Generar ediciones completas:** ambos PDF y la web, solo para preparar la publicación.

Las dependencias y el intérprete Python están configurados en [.vscode/tasks.json](./.vscode/tasks.json). Prepara el entorno descrito en «Requisitos» antes de utilizar páginas con código Python. Para revisar cada ajuste en el navegador, sigue los [pasos de previsualización](#previsualizacion-qmd).

## 📖 Subir y publicar online
Primero ejecuta **Generar ediciones completas** y comprueba el resultado. Después, en la terminal:
git status

git diff --stat

Revisa que solo aparezcan cambios que quieras publicar. Entonces ejecuta cada comando por separado, continuando únicamente si el anterior termina correctamente:

git add .

git commit -m "Nuevo índice y diseño unificado"

git push

---

## 📖 Sobre el proyecto

Este repositorio contiene el código fuente (archivos `.qmd`) y la configuración de Quarto necesarios para generar un sitio web estático de tipo *website* con navegación por capítulos. Cada capítulo se organiza en "nodos" (Umbral, Prótesis, Deriva, Resonancia, Inducción) que corresponden a apartados de la tesis.

El HTML publicado (carpeta `docs/`) **se genera automáticamente** a partir de los archivos fuente `.qmd`; no debe editarse a mano.

---

##  Estructura del repositorio

```text
_quarto.yml              # Configuración del sitio y la navegación
_quarto-print.yml        # Perfil independiente para la maqueta PDF
index.qmd                # Portada bilingüe de la tesis
indice.qmd               # Índice general
sintesis.qmd             # Síntesis y Proposición
introduccion.qmd         # Introducción y motivación
conclusiones.qmd         # Síntesis final pendiente de desarrollo
referencias.qmd          # Fuentes citadas, pendientes de integración
bibliografia.qmd         # Bibliografía complementaria
registro-materiales.qmd  # Índices de figuras, tablas, registros y anexos
glosario.qmd             # Definiciones técnicas y metodológicas de trabajo
criterios-editoriales.qmd # Plan de citas APA 7 y documentación de la tesis
README.md                # Información y mantenimiento del repositorio
LICENSE                  # Licencia del contenido
.gitignore               # Archivos locales excluidos de Git
c01/                     # Capítulo 1: nodos en archivos .qmd
c02/                     # Capítulo 2: índice y nodos en archivos .qmd
assets/
  css/tesis.css          # Estilos del sitio
  head-theme.html        # Cabecera para el tema
  js/theme-toggle.js     # Cambio de tema
  tex/                   # Composición del PDF e índice con cajas
  img/
    c01/                 # Imágenes del capítulo 1
    c02/                 # Imágenes del capítulo 2
    c03/                 # Imágenes del capítulo 3
    c04/                 # Imágenes del caso C04
    c05/                 # Imágenes del caso C05
    introduccion/
    conclusiones/
    criterios-editoriales/
  audio/                 # Audio organizado por capítulo o sección
    c01/, c02/, c03/, c04/, c05/
    introduccion/
    conclusiones/
    criterios-editoriales/
  video/                 # Vídeo organizado por capítulo o sección
    c01/, c02/, c03/, c04/, c05/
    introduccion/
    conclusiones/
    criterios-editoriales/
docs/                    # Sitio generado por Quarto
  c01/, c02/             # Páginas de los capítulos
  assets/, site_libs/    # Recursos del sitio generado
  search.json            # Índice de búsqueda
  sitemap.xml            # Mapa del sitio
  robots.txt             # Indicaciones para rastreadores
  downloads/             # PDF publicado junto al sitio
scripts/publish-pdf.ts   # Copia el PDF a la web generada
```

> `docs/` es un artefacto de compilación: cada vez que se vuelve a renderizar el sitio, su contenido se sobrescribe por completo.

Guarda las imágenes en `assets/img/`, el audio en `assets/audio/` y los vídeos en `assets/video/`, dentro de la carpeta de su capítulo o sección. Los tres tipos de material comparten la organización: `c01`–`c05`, `introduccion`, `conclusiones` y `criterios-editoriales`. Utiliza nombres en minúsculas, sin espacios ni tildes, por ejemplo `c02-res-tarima.jpg`. Los archivos `.gitkeep` permiten conservar estas carpetas en Git aunque todavía no contengan materiales.

El [índice general](./indice.qmd) recoge el orden previsto: Síntesis y Proposición, introducción y motivación, hipótesis y objetivos, metodología, estado de la cuestión, marco teórico, desarrollo práctico-experimental (capítulos C01–C05), conclusiones finales, referencias y glosario. También enlaza a la bibliografía complementaria y al registro de materiales. Los apartados pendientes se indican en el índice sin crear páginas vacías. La edición actual sigue siendo un sitio Quarto de tipo `website`, no una edición `book` con numeración global.

El nombre del sitio enlaza a la portada, sin duplicar una entrada «Portada» en el menú. La barra superior muestra **Síntesis**; el índice y el PDF usan **Síntesis y Proposición**. La fuente es [sintesis.qmd](./sintesis.qmd) y Quarto redirige la antigua URL `abstract.html` a `sintesis.html`.

### Componentes de la plataforma

El [laboratorio de la plataforma](./laboratorio-plataforma.qmd) contiene muestras sintéticas de imagen, audio y vídeo, separadas del contenido doctoral y excluidas del libro PDF. Se accede desde la portada y desde «Documentación final». Sus archivos están en las carpetas `muestras` de `assets/img/`, `assets/audio/` y `assets/video/`; no son registros de obras ni evidencias científicas.

- Las imágenes admiten ampliación mediante el visor nativo de Quarto; se cierra con Esc.
- El audio y el vídeo utilizan controles nativos, sin reproducción automática y con `preload="none"`. Cada material tiene un enlace directo y una descripción accesible visible sin reproducirlo.
- Los vídeos pueden incorporar subtítulos mediante archivos WebVTT (`.vtt`). Las descripciones complementan los subtítulos, no los sustituyen cuando hay habla.
- La portada ofrece dos recorridos: lectura del argumento y exploración del registro de materiales. Las tarjetas y los reproductores se adaptan a pantallas estrechas.

Para incorporar un audio desde un nodo de C02:

```html
<audio controls preload="none" aria-label="Título descriptivo del registro">
  <source src="../assets/audio/c02/nombre-del-registro.wav" type="audio/wav">
  Tu navegador no admite este reproductor.
</audio>
```

Acompáñalo de un enlace al archivo, identificador, pie, procedencia, condiciones de registro y descripción o transcripción. Para vídeo, utiliza `<video controls playsinline preload="none">` con una imagen `poster` y un `<track>` de subtítulos cuando corresponda; el laboratorio contiene un ejemplo completo. Desde documentos de la raíz, omite `../` en las rutas.

Dentro de una tarjeta `.material-tesis`, usa bloques de código con el atributo `{=html}` para el HTML del reproductor y de los desplegables, como en el laboratorio: así Quarto no confunde sus cierres con los del bloque Markdown. Los archivos `.vtt` de `assets/video/` se incluyen explícitamente como recursos de publicación.

Los reproductores HTML no se reproducen dentro del PDF. En los capítulos, envuélvelos en un bloque `.content-visible` con `when-format="html"` y proporciona para la edición PDF una imagen representativa, descripción y enlace estable. No subas originales audiovisuales pesados al repositorio sin evaluar su tamaño y el alojamiento; conserva los originales aparte y publica copias de consulta.

Para un vídeo externo, enlaza el original y registra por separado los datos de la obra y los de la grabación. Si incluyes un reproductor, no cargues el servicio externo hasta que el lector lo active y conserva un enlace directo como alternativa. La Introducción muestra este patrón con *Music for Solo Performer*.

### Referencias audiovisuales y QR en PDF

La maqueta independiente se configura en [_quarto-laboratorio.yml](./_quarto-laboratorio.yml). Se genera en `build/laboratorio-pdf/laboratorio-plataforma.pdf` y se publica como `docs/downloads/laboratorio-plataforma.pdf`, accesible desde el laboratorio, sin incorporarse al libro de la tesis.

La tarea **Generar laboratorio** actualiza solo esta maqueta y su página HTML; requiere que el PDF de la tesis ya exista. Para publicar cambios generales con las descargas actualizadas, utiliza **Generar ediciones completas**.

El esquema de muestra dispone de una versión SVG para la web y una PDF vectorial del mismo nombre para la impresión. Este perfil utiliza la PDF existente sin depender de `rsvg-convert`. Si sustituyes un SVG, actualiza también su PDF; alternativamente, utiliza imágenes PNG o JPEG compatibles con ambas ediciones.

Cada material real debe tener un identificador estable y una ficha con un ancla en la [mediateca](registro-materiales.qmd#registros-sonoros-y-audiovisuales), accesible también desde el laboratorio. El ensayo enlaza esa ficha, donde se conservan archivo o enlace de origen, descripción y contexto; el QR del PDF apunta a la **misma URL pública completa**, no a `localhost` ni al archivo local. No cambies identificadores ni anclas después de citarlos sin conservar los destinos antiguos. La numeración de figuras y los identificadores de materiales son sistemas distintos.

Para generar un QR (no usa servicios externos):

```powershell
.\.venv\Scripts\python.exe .\scripts\generate-media-qr.py "https://rvx.github.io/CADENA-DE-TRANSDUCCION/laboratorio-plataforma.html#audio-muestra" .\assets\img\muestras\qr-audio.png
```

En un nodo de C02, el modelo reutilizable es:

```markdown
[MUESTRA-AUD-01 · ficha del material](https://rvx.github.io/CADENA-DE-TRANSDUCCION/laboratorio-plataforma.html#audio-muestra)

:::: {.content-visible when-format="pdf"}
::: {.column-margin}
![](../assets/img/muestras/qr-audio.png){width=26mm}

MUESTRA-AUD-01 · Escanear para consultar el audio.
:::
::::
```

Sustituye identificador, enlace y QR por los del material real. El laboratorio muestra audio y vídeo con este patrón. Conserva el QR negro sobre blanco y su borde libre; comprueba su lectura en el PDF y en una impresión. Los enlaces de las muestras funcionarán públicamente después de publicar los archivos en GitHub Pages.

Sitúa el bloque del QR al comienzo del material, cerca de su título, para reservar espacio en el margen. Revisa que no choque con otros comentarios ni quede cortado al final de una página.

### Vídeo y audio en el margen (extensión `mediateca`)

La extensión [_extensions/mediateca/](./_extensions/mediateca/) ofrece dos *shortcodes* para los márgenes del ensayo. Ambos enlazan la ficha de la mediateca y, en el PDF, se sustituyen por un enlace a la URL pública.

- `mediateca-video`: vídeo de YouTube con vista previa en grises, en modo `youtube-nocookie`. Úsalo para todo registro publicado en YouTube, incluidos los canales «Topic» de los sellos: las condiciones de la plataforma no permiten extraer el audio.
- `mediateca-audio`: reproductor minimalista, con forma de onda en cobre, para obras que son solo sonido y que un archivo abierto (UbuWeb, Internet Archive) publica como archivo de audio directo. El sonido se transmite desde el origen; el repositorio solo guarda el perfil de la onda. No lo uses con grabaciones cuya licencia lo prohíba.

```markdown
::: {.column-margin}
{{< mediateca-video id="ID_DE_YOUTUBE" etiqueta="Escucha · Autor" titulo="Obra" fecha="Año" codigo="EC-VID-NN" ficha="registro-materiales.qmd#ancla" >}}

{{< mediateca-audio src="https://archivo.org/ruta/obra.mp3" etiqueta="Escucha · Autor" titulo="Obra" fecha="Año" codigo="EC-AUD-NN" fuente="UbuWeb" fuente-url="https://archivo.org/pagina" ficha="registro-materiales.qmd#ancla" >}}
:::
```

`src` y `fuente-url` deben ser direcciones `https`. Antes de usar un audio nuevo, genera su forma de onda (requiere `ffmpeg` en el `PATH`, instalable con `scoop install ffmpeg`, y `numpy` en `.venv`):

```powershell
.\.venv\Scripts\python.exe .\tools\mediateca_peaks.py EC-AUD-NN "https://archivo.org/ruta/obra.mp3"
```

El script escribe `assets/mediateca/peaks/EC-AUD-NN.json` con la duración y 160 barras. Si la forma de onda corresponde a otro código (por ejemplo, una grabación secundaria de una ficha de vídeo), indícalo con `peaks="CODIGO"`. Sin ese archivo, el reproductor funciona con una línea plana y Quarto muestra un aviso.

### Código Python, imágenes y figuras

El laboratorio ejecuta un bloque Python que lee el WAV y muestra código, valores calculados y un gráfico. La ejecución ocurre al renderizar, no en el navegador del lector. No ejecutes celdas de terceros sin revisarlas: tienen los permisos del usuario que genera la web.

- **Imagen, fotografía o dibujo:** usa un bloque `::: {#img-identificador}` con la imagen, un pie como último párrafo y la referencia `@img-identificador`. Esta serie tiene numeración independiente de las figuras.
- **Figura:** `![Pie con contexto y procedencia](ruta.png){#fig-identificador fig-alt="Descripción"}`; se cita mediante `@fig-identificador`.
- **Figura calculada:** una celda Python con `#| label: fig-identificador` y `#| fig-cap: "Pie"` genera un gráfico referenciable.

En este proyecto se separan editorialmente las imágenes —incluidas fotografías y dibujos— de las figuras analíticas, como gráficos y esquemas. Cada una debe tener número, pie, referencia, texto alternativo, autoría y procedencia. La clasificación queda sujeta a la normativa institucional que se confirme. El libro numera cada serie de forma continua e independiente; la web numera por página. Un identificador de material permanece estable en ambas ediciones, aunque el número visible pueda cambiar.

En HTML y en PDF, el número, el título o texto del pie, los créditos y las notas de figuras, imágenes (incluidos fotografías y dibujos) y tablas se colocan debajo del elemento, no encima ni en el margen.

Ejemplo desde un nodo C02; sustituye archivo, pie y procedencia por datos comprobados:

```markdown
Como muestra @img-c02-registro, …

::: {#img-c02-registro}

![](../assets/img/c02/registro.png){fig-alt="Descripción del contenido de la imagen."}

Fotografía del dispositivo. Autoría, fecha, procedencia y licencia o permiso.

:::
```

El libro PDF genera listas separadas en «Figuras y otros materiales» con los materiales `fig-` e `img-` que contiene. En la web, los índices generales de esa sección se mantienen editorialmente, con enlaces a cada nodo: Quarto `website` no los agrega automáticamente. El laboratorio muestra ambos índices con materiales ficticios, que no se incorporan a la tesis.

---

## ✅ Requisitos

- **[Quarto CLI](https://quarto.org/docs/get-started/)** (última versión estable recomendada).
- **Git** para control de versiones.
- (Opcional) **VS Code** con la extensión oficial *Quarto* para previsualización integrada.

El laboratorio requiere **Python**, Jupyter y Matplotlib para ejecutar sus ejemplos; `qrcode` genera los QR locales. Las dependencias están en [requirements.txt](./requirements.txt). El resultado publicado sigue siendo HTML/CSS estático y no requiere Python en GitHub Pages.

Preparación inicial desde la raíz del proyecto (Python debe estar instalado):

```powershell
python -m venv .venv
if ($LASTEXITCODE -ne 0) { throw "No se pudo crear el entorno Python." }
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
if ($LASTEXITCODE -ne 0) { throw "No se pudieron instalar las dependencias." }
```

El entorno `.venv` no se publica. Las tareas de VS Code usan su intérprete; «Instalar dependencias Python» permite actualizar las dependencias después de crear el entorno. En cada terminal nueva, antes de renderizar o previsualizar páginas con Python:

```powershell
$env:QUARTO_PYTHON = (Resolve-Path .\.venv\Scripts\python.exe).Path
```

VS Code tiene configurado el intérprete predeterminado del proyecto en [.vscode/settings.json](./.vscode/settings.json): `${workspaceFolder}\.venv\Scripts\python.exe`. Si ya había otro seleccionado, usa **Python: Select Interpreter** y elige este entorno; cambiar el valor predeterminado no sustituye una selección existente.

Si aparece **Default interpreter path … could not be resolved**, revisa también la configuración de usuario de VS Code: no debe apuntar a una carpeta versionada de Scoop, como `scoop\apps\python\3.14.2`. Para el Python general de Scoop, usa su ruta estable `scoop\apps\python\current\python.exe`; para esta tesis, conserva el entorno local. Después de actualizar Python, comprueba que el entorno siga funcionando con `.\.venv\Scripts\python.exe --version`. La ruta estable evita referencias obsoletas, pero no garantiza la compatibilidad de un entorno virtual con futuras versiones de Python.

### Instalación y actualización de Quarto con Scoop (Windows)

En esta máquina (Windows 11), Quarto se instala y actualiza mediante el gestor de paquetes **[Scoop](https://scoop.sh/)**, en lugar del instalador `.msi` manual.

Instalación inicial (si Scoop ya está instalado):

```powershell
scoop bucket add extras
scoop install quarto
```

Para actualizar Quarto a la última versión disponible en Scoop:

```powershell
scoop update
scoop update quarto
```

Verifica la instalación y la ruta del ejecutable con:

```powershell
quarto check
quarto --version
where.exe quarto
```

> Si `quarto` no se reconoce como comando, abre una **nueva** ventana de PowerShell después de instalar/actualizar (Scoop modifica el `PATH` de la sesión) o revisa que `shims` de Scoop esté en el `PATH` del usuario.

---

<a name="previsualizacion-qmd"></a>

## Previsualización QMD --to html

**Quarto convierte el `.qmd` en HTML; Go Live muestra ese HTML.** Guardar el `.qmd` por sí solo no actualiza lo que ves en Go Live.

### Con Go Live (puerto 5500)

1. **Una sola vez al empezar:** abre el repositorio en VS Code e inicia **Go Live** si aún no está activo. Si ya está en el puerto `5500`, déjalo abierto mientras editas.
2. **Tras cada ajuste:** guarda con **Ctrl + S** y, con el `.qmd` que acabas de editar como archivo activo, ejecuta **Terminal → Ejecutar tarea → Generar HTML de página actual**.
3. **Espera a que termine el renderizado.** Quarto escribe la página en `docs/` y conserva la ruta relativa del archivo. Si Go Live sirve desde la raíz del repositorio:

   | Archivo editado | Página en Go Live |
   |---|---|
   | [`indice.qmd`](./indice.qmd) | [Índice](http://localhost:5500/docs/indice.html) |
   | [`introduccion.qmd`](./introduccion.qmd) | [Introducción](http://localhost:5500/docs/introduccion.html) |
   | [`c02/umb-01.qmd`](./c02/umb-01.qmd) | [C02 · Umbral](http://localhost:5500/docs/c02/umb-01.html) |

   Si Live Server ya sirve directamente desde `docs/`, quita `/docs` de esas direcciones.
4. **Revisa el resultado.** Si la pestaña no se recarga sola, pulsa **Ctrl + F5**. Para ver el código y la página lado a lado en VS Code, abre **Ctrl + Shift + P → Simple Browser: Show**, pega la dirección y mueve la pestaña del navegador al grupo de la derecha.
5. **Al cambiar de archivo**, deja Go Live abierto y repite desde el paso 2 con el nuevo `.qmd` activo. Abre su URL cuando termine el renderizado; el navegador no cambia de página por sí solo.

### Desde PowerShell

Desde la raíz del repositorio, la tarea de generación puntual equivale a:

```powershell
$env:QUARTO_PYTHON = (Resolve-Path .\.venv\Scripts\python.exe).Path
$env:TESIS_SOLO_HTML = "1"
try {
    quarto render indice.qmd --to html
} finally {
    Remove-Item Env:\TESIS_SOLO_HTML
}
```

Sustituye `indice.qmd` por la ruta del archivo que estés editando, por ejemplo `.\c02\umb-01.qmd`.

### Alternativa: Quarto con recarga al guardar

Si prefieres que Quarto vuelva a renderizar automáticamente al guardar, ejecuta **Previsualizar página actual** con el `.qmd` activo y abre la dirección que indique Quarto en la terminal, no la del puerto `5500`. Desde PowerShell, usa `quarto preview indice.qmd --to html` en lugar de `quarto render` en el bloque anterior. Detén la tarea con **Ctrl + C** en su terminal antes de previsualizar otro archivo o iniciar otro renderizado.

Estas dos tareas activan `TESIS_SOLO_HTML=1`: no necesitan PDF previos ni actualizan sus descargas. Los cambios se ven en local; no se publican. Los PDF que ya existan pueden corresponder a una revisión anterior. Si en este modo se genera la web completa (`quarto render --to html`), Quarto vacía `docs/`; el script [scripts/publish-pdf.ts](./scripts/publish-pdf.ts) repone entonces en `docs/downloads/` los PDF publicados tal como están en Git, sin recompilarlos.

**Generar web de tesis** genera el HTML del sitio completo y copia los PDF existentes, sin recompilarlos. Úsala para comprobar navegación o cambios globales; no como rutina de redacción. **Generar ediciones completas** recompila ambos PDF y después toda la web: se reserva para preparar una publicación coherente.

Quarto puede leer la configuración y los recursos del proyecto incluso al renderizar una sola página. La previsualización de un archivo reduce el alcance del renderizado, pero no garantiza un tiempo de arranque concreto. Un cambio global de menú, estilos, perfiles o filtros requiere una comprobación conjunta.

---

## ✍️ Cómo editar contenido

Para las citas, referencias, figuras y materiales de investigación sigo los [criterios editoriales](criterios-editoriales.qmd). El [glosario](glosario.qmd) recoge definiciones de trabajo; el procesamiento APA 7 está configurado (`referencias.bib` + `apa.csl`), pero la base bibliográfica espera la exportación de las fuentes verificadas desde Zotero con Better BibTeX.

### Editor visual y corrector ortográfico

Con la [extensión oficial de Quarto](https://marketplace.visualstudio.com/items?itemName=quarto.quarto), haz clic derecho en un `.qmd` y selecciona **Abrir con… → Quarto Visual Editor**. El proyecto activa el corrector ortográfico del editor visual con el diccionario **Español (España)** (`es_ES`) en [.vscode/settings.json](./.vscode/settings.json). Si el archivo ya estaba abierto en modo visual, ciérralo y vuelve a abrirlo. El corrector comprueba la ortografía, no la gramática, y puede marcar palabras del *abstract* en inglés.

### Agentes de revisión y edición

En el chat de Copilot, elige un agente en el selector de agentes:

- **Director/Revisor** ([director-revisor.agent.md](.github/agents/director-revisor.agent.md)):
  - audita la coherencia argumental y conceptual, la secuencia nodal UMB → IND, los tipos de evidencia, la [tríada organológica de los cuerpos de escucha](introduccion.qmd#tres-cuerpos) y las citas;
  - entrega un informe y **no modifica archivos**;
  - con el botón **Aplicar cambios aprobados** pasa el trabajo al Editor.
- **Editor Quarto** ([editor-quarto.agent.md](.github/agents/editor-quarto.agent.md)):
  - aplica en los `.qmd` los cambios aprobados;
  - conserva el YAML, las anclas, los bloques `:::`, las notas y las citas;
  - genera solo la página modificada;
  - con **Revisar los cambios** devuelve el trabajo al Director.

Acota cada petición a un archivo, un nodo o un capítulo para que el análisis sea rápido.

### Copilot, Claude Code y Codex

Las tres extensiones siguen las mismas reglas. La fuente única es [.github/copilot-instructions.md](.github/copilot-instructions.md):

- [CLAUDE.md](CLAUDE.md) la importa en **Claude Code**, que además ofrece los subagentes `director-revisor` y `editor-quarto` ([.claude/agents/](.claude/agents/)).
- [AGENTS.md](AGENTS.md) remite a ella en **Codex**.

Si cambias una regla, edítala solo en `copilot-instructions.md` o en `.github/agents/`.

| Paso | Herramienta | Qué se hace |
|---|---|---|
| 1. Redactar | Autor, en el editor visual de Quarto | Borrador con voz y datos propios. |
| 2. Ampliar o reordenar | Claude Code | Propuestas en bloques `::: {.propuesta}` que el autor acepta o rechaza. |
| 3. Revisar | Director/Revisor (Claude Code o Copilot) | Informe sin modificar archivos. |
| 4. Corregir | Editor Quarto | Aplica solo lo aprobado. |
| 5. Comprobar | Tarea **Previsualizar página actual** | Solo la página, sin PDF ni web completa. |
| 6. Guardar | Git | Un *commit* por apartado revisado. |
| 7. Problemas técnicos | Codex | Render, `_quarto.yml`, filtros Lua, CSS, `referencias.bib`, PDF. |
| 8. Publicar | Autor | Web y PDF completos y *push*, al cerrar un capítulo. |

Reglas de uso:

- Una herramienta por archivo a la vez.
- Un *commit* antes de cada sesión con un agente.
- Revisa el *diff* antes de aceptar.
- Ningún agente publica por su cuenta.
- El texto se envía a los servidores de cada proveedor: no incluyas datos personales de participantes.

### Citas con Zotero y Better BibTeX

1. Instala en Zotero el complemento [Better BibTeX](https://retorque.re/zotero-better-bibtex/).
2. En Zotero, haz clic derecho sobre la colección de la tesis y elige **Exportar colección…**.
3. Elige el formato **Better BibTeX**, marca **Mantener actualizado** y guarda sobre `referencias.bib`, en la raíz del repositorio.
4. Cita en el `.qmd` con `[@clave]`, `[@clave, p. 23]` o `@clave`. En el editor visual, **Insertar → Cita** busca en tu biblioteca local de Zotero.

El formato APA 7 lo aplica [apa.csl](apa.csl), copia del estilo oficial con licencia CC BY-SA 3.0. Una clave que no exista en `referencias.bib` aparece con un signo de interrogación y genera un aviso al generar la página.

### Marco de redacción: web primero, PDF por hitos

La fuente única es el `.qmd`: la web es el espacio principal de lectura y revisión; el PDF se compone a partir de esos mismos contenidos con el perfil de impresión. No se mantienen dos manuscritos ni se copia texto del HTML al PDF.

| Momento | Trabajo | Comprobación |
|---|---|---|
| Incorporar | Recibir un bloque del ensayo y localizarlo en su sección | Texto fuente; sin render |
| Articular | Identificar su función, ordenar el argumento y resolver repeticiones | Lectura del bloque y sus transiciones; sin render |
| Revisar | Corregir lengua y terminología; distinguir evidencia, interpretación y dudas | Fuentes y criterios editoriales; sin render |
| Integrar | Incorporar Markdown, citas verificadas, notas y materiales | HTML de la página afectada, cuando sea necesario |
| Cerrar un hito | Revisar un apartado o capítulo completo y sus conexiones | Web; PDF solo si se revisa composición |
| Publicar | Generar las ediciones coherentes y revisar sus descargas | Render completo, una vez al preparar la publicación |

**Unidad de trabajo: un apartado argumental**, no toda la introducción ni todo un capítulo. Para ensayos de alrededor de 127 867 caracteres sin espacios, primero se acuerda el mapa de secciones y luego se incorporan bloques con contexto anterior y posterior. No se divide el texto por una cuota arbitraria ni se resume para hacerlo encajar en la plataforma.

Para cada bloque se entrega: ubicación, texto integrado, cambios relevantes y dudas que necesitan confirmación. Los asuntos bibliográficos o científicos no resueltos se señalan en la revisión, sin inventar citas ni presentar el bloque como validado. Los registros de proceso y los resultados de la práctica conservan su diferencia respecto de las interpretaciones.

El orden práctico es **estructura → argumento → lengua y fuentes → Markdown → lectura web**. Los materiales audiovisuales y el código se incorporan cuando ayudan al argumento, no como requisitos de cada apartado. Se conserva la organización UMB, PRO, DER, RES e IND sin obligar a todos los bloques a repetir la misma fórmula.

Un documento largo puede seguir siendo un único `.qmd` con secciones `##` y subsecciones `###`, anclas estables y párrafos legibles. Si su manejo resulta incómodo, se podrán separar sus secciones en fragmentos incluidos desde el documento principal, después de acordar el mapa; no se crean páginas nuevas ni se modifica la numeración por el mero tamaño del texto.

**Acuerdo operativo:** una corrección textual no desencadena una compilación completa. Se revisa el HTML al cerrar un bloque o cuando cambie su presentación; el PDF se revisa por hitos de maquetación y antes de publicar. Una página larga sigue requiriendo renderizar esa página completa, no solo el párrafo editado.

La impresión del sitio dispone de estilos específicos de consulta en A4. No constituye una edición doctoral unificada: los criterios editoriales recogen lo pendiente sobre notas al pie, paginación continua, índices y formato de entrega.

### Maqueta PDF de trabajo

La web sigue siendo la edición de consulta y se configura en `_quarto.yml`. El perfil [_quarto-print.yml](./_quarto-print.yml) configura por separado una maqueta de libro en PDF. La referencia visual es el [ejemplo de composición Tufte de Quarto](https://quarto-dev.github.io/quarto-gallery/page-layout/tufte.html): texto sin remates alineado a la izquierda, subtítulos ligeros y notas marginales subordinadas al texto.

La maqueta utiliza Segoe UI de Windows: cuerpo de 11 puntos, títulos en Semibold y subtítulos en Light. La columna principal mide 112 mm; la de notas, 49 mm, con una separación de 6,5 mm. Las notas son de 9 puntos (aproximadamente el 82 % del cuerpo), en gris `#5A6570`. Esta prueba se compone a una cara, con notas a la derecha y sin páginas en blanco forzadas al comenzar capítulos. La impresión definitiva a doble cara requerirá revisar de nuevo los márgenes de encuadernación.

La introducción contiene dos notas explicativas de prueba, escritas con la sintaxis `[^id]`. No son referencias bibliográficas. En HTML también se presentan en el margen cuando hay anchura suficiente; la adaptación a pantallas estrechas depende de Quarto.

Ambas ediciones comparten la identidad tipográfica y cromática: Segoe UI, títulos de peso intermedio, subtítulos ligeros y notas grises de aproximadamente el 82 % del cuerpo. El índice conserva sus cajas monoespaciadas, descripciones en Georgia y separadores finos. En el PDF, los códigos disponibles saltan a sus apartados; los apartados no incluidos en esta maqueta aparecen sin enlace. La web sigue adaptándose a cada pantalla, mientras que el libro utiliza páginas A4: los saltos y las longitudes de línea no serán idénticos. En equipos sin Segoe UI, la web utiliza la fuente de sistema de reserva.

En el índice web, los códigos sin enlace indican material pendiente; al completar un apartado, su código debe actualizarse con el enlace correspondiente. Los nodos disponibles de C02 incorporan navegación anterior y siguiente solo en la web. El color de los enlaces se aclara en modo oscuro para mejorar su contraste.

La tipografía y los preliminares del PDF se definen en [assets/tex](./assets/tex/). El filtro `print-layout.lua` compone los subtítulos de capítulo sin el espaciado adicional del bloque estándar de Quarto. Las tablas envueltas en `.column-page-right` aprovechan también la columna marginal, con cuerpo de 9,5 puntos; en PDF se mantienen en el flujo del texto para evitar una página flotante casi vacía. La portada web se excluye del libro: el PDF tiene su propia portada y una tabla de contenidos con páginas.

Para generarla en Windows:

```powershell
quarto render --profile print --to pdf
```

También puedo ejecutar la tarea **Generar PDF de tesis** desde el menú de tareas de VS Code.

El libro se genera en `build/edicion-pdf/auditory-bodies.pdf`. Después, el renderizado HTML copia ese mismo archivo a `docs/downloads/auditory-bodies.pdf`, que sí se publica en GitHub Pages. El enlace **PDF** del menú superior, también accesible en la navegación móvil, abre el libro completo disponible en una nueva pestaña, no una exportación aislada de la página consultada.

Quarto genera la ruta del enlace del menú para cada página. El script de posrenderizado copia el PDF; el proceso falla con un mensaje explícito si falta el archivo o su cabecera no es válida, sin descargar ni generar un sustituto.

La salida PDF requiere una distribución LaTeX y las fuentes Segoe UI, Segoe UI Semibold, Segoe UI Light y Georgia instaladas en el sistema (disponibles en esta máquina Windows 11). No se incluyen ni se redistribuyen esos archivos tipográficos. En otro sistema habrá que disponer de las fuentes con su licencia correspondiente o elegir sustitutas en el perfil y la cabecera, y volver a revisar la composición. Si falta LaTeX, Quarto permite instalar TinyTeX con `quarto install tinytex`; comprueba después el entorno con `quarto check`.

**Esta salida es solo una maqueta parcial, no una versión de tesis para entregar.** El índice describe el recorrido previsto; el cuerpo del libro incluye la introducción, las hipótesis y objetivos, la metodología, el estado de la cuestión, el modelo de trabajo del marco teórico, el material disponible de C02 y las secciones finales de trabajo. C01 tiene archivos fuente vacíos y todavía no existen fuentes para C03–C05. Las marcas `[cite: ...]` que quedan en C02 no son citas Quarto ni se convertirán en referencias APA: primero hay que recuperar y verificar las fuentes originales. La paginación, los márgenes de encuadernación, las notas y el cumplimiento de las normas de la universidad deben revisarse sobre un PDF renderizado antes de ampliar o aprobar esta edición.

1. Abre el archivo `.qmd` del nodo que quieras modificar (por ejemplo, [c02/umb-01.qmd](/C:/Users/ubema/OneDrive/Documents/000000_PHD/CADENA-DE-TRANSDUCCION/c02/umb-01.qmd)).
2. Edita el texto en Markdown respetando el encabezado YAML (`title`, `subtitle`) y el bloque `::: {.ficha-nodo}`.
3. Para **añadir un nodo o capítulo nuevo**:
   - Crea el archivo `.qmd` dentro de la carpeta del capítulo (`c01/`, `c02/`, o una nueva `c03/`).
   - Registra el enlace en el menú de navegación dentro de [_quarto.yml](/C:/Users/ubema/OneDrive/Documents/000000_PHD/CADENA-DE-TRANSDUCCION/_quarto.yml), bajo `website > navbar > left`.
4. Las imágenes y audios de apoyo van en `assets/img/<capítulo>/` y `assets/audio/<capítulo>/`, y se referencian con rutas relativas desde el `.qmd` correspondiente.

---

## 🔄 Cómo actualizar y publicar nuevas versiones del sitio

El sitio se publica mediante **GitHub Pages sirviendo directamente la carpeta `docs/`** del branch principal (configurado en GitHub: *Settings → Pages → Deploy from branch → `main` / `docs`). Esto significa que **el renderizado debe hacerse en local y subirse (commit) junto con el código fuente**; no hay una acción automática de GitHub que lo haga por ti.

Flujo recomendado para cada actualización:

1. **Sincroniza tu copia local** con lo último del repositorio:
   ```powershell
   git pull
   ```
2. **Edita** los archivos `.qmd` por apartados y sigue los [pasos de previsualización](#previsualizacion-qmd), sin generar el PDF en cada cambio.
3. **Genera el libro, la maqueta del laboratorio y el sitio completo**, para que las descargas correspondan al contenido actualizado:
   ```powershell
   $env:QUARTO_PYTHON = (Resolve-Path .\.venv\Scripts\python.exe).Path
   Remove-Item Env:\TESIS_SOLO_HTML -ErrorAction SilentlyContinue
   quarto render --profile print --to pdf
   if ($LASTEXITCODE -ne 0) {
       throw "El PDF falló; no se publicará la web."
   }
   quarto render laboratorio-plataforma.qmd --profile laboratorio --to pdf
   if ($LASTEXITCODE -ne 0) {
       throw "El PDF del laboratorio falló; no se publicará la web."
   }
   quarto render --to html
   if ($LASTEXITCODE -ne 0) {
       throw "El renderizado falló; no se actualizó la fecha."
   }
   $readme = (Resolve-Path .\README.md).Path
   $contenido = [System.IO.File]::ReadAllText($readme)
   $patron = '(?m)^Fecha de preparación: [^\r\n]*'
   if (-not [regex]::IsMatch($contenido, $patron)) {
       throw "No se encontró la fecha de preparación en el README."
   }
   $fecha = Get-Date -Format 'yyyy-MM-dd'
   $contenido = [regex]::Replace($contenido, $patron, "Fecha de preparación: $fecha")
   [System.IO.File]::WriteAllText($readme, $contenido, [System.Text.UTF8Encoding]::new($false))
   ```
   Esto actualiza el HTML y las descargas de `docs/` según lo definido en `project: output-dir: docs` de [_quarto.yml](./_quarto.yml). La tarea **Generar ediciones completas** de VS Code ejecuta los tres renderizados en ese orden. Antes de publicar, comprueba que `TESIS_SOLO_HTML` no está activo.
   La fecha del README corresponde al día en que se prepara la publicación en este equipo; no se actualiza al consultar el documento ni confirma que el envío a GitHub haya terminado.
4. **Revisa los cambios generados** antes de subirlos:
   ```powershell
   git status
   git diff --stat
   ```
5. **Confirma (commit) tanto el código fuente como `docs/` regenerado**:
   ```powershell
   git add .
   git commit -m "Actualiza contenido de <capítulo/nodo>"
   ```
6. **Publica** los cambios:
   ```powershell
   git push
   ```
7. Espera uno o dos minutos y verifica el resultado en el sitio en vivo:
   https://rvx.github.io/CADENA-DE-TRANSDUCCION/

> ⚠️ GitHub Pages sirve los archivos ya generados de `docs/`, no los fuentes `.qmd`. Antes de subir cambios, regenera **PDF y HTML** y comprueba el enlace de descarga; generar solo el PDF no actualiza la copia publicada.

---

## 🔐 Buenas prácticas y seguridad

- **Nunca** incluyas credenciales, tokens de acceso, claves de API o datos personales sensibles en los archivos `.qmd`, en `_quarto.yml` o en el historial de commits.
- No agregues HTML o JavaScript embebido de fuentes no confiables dentro de los `.qmd`: el contenido se publica tal cual en un sitio público.
- Mantén `/.quarto/` y los archivos `*.quarto_ipynb` fuera del control de versiones (ya están excluidos en [.gitignore](/C:/Users/ubema/OneDrive/Documents/000000_PHD/CADENA-DE-TRANSDUCCION/.gitignore); son caché local de renderizado, no deben compartirse ni son necesarios para publicar).
- Usa solo extensiones y temas de Quarto de fuentes oficiales o de confianza si en el futuro agregas alguna en `_quarto.yml`.
- Antes de hacer `git push`, revisa que `docs/search.json` y `docs/sitemap.xml` (generados automáticamente) no expongan contenido que no deba ser público todavía.

---

## Referencias de diseño

[Tufte](https://quarto-dev.github.io/quarto-gallery/page-layout/tufte.html)

[quarto - html](https://quarto-dev.github.io/quarto-gallery/articles/html/html.html)

[quarto - posit python libraries to make all more visually apealing in web/pdf ](https://opensource.posit.co/about/python/)


---


## 📄 Licencia y uso

© 2026, **Víctor Mazón Gardoqui**.

Fecha de preparación: 2026-12-22

Todo el contenido de este repositorio (textos, imágenes, audio y demás materiales de la tesis "Cadena de Transducción" / proyecto *I N F R A*) se publica bajo licencia **Creative Commons Atribución-CompartirIgual 4.0 Internacional (CC BY-SA 4.0)**.

Eres libre de compartir y adaptar el material, incluso con fines comerciales, siempre que:

- **Atribución**: reconocer la autoría de Víctor Mazón Gardoqui, enlazar a la licencia e indicar si se hicieron cambios.
- **Compartir igual**: cualquier obra derivada debe distribuirse bajo esta misma licencia.

### Materiales y citas de terceros

La licencia CC BY-SA 4.0 solo cubre los derechos que el autor puede otorgar. **Quedan excluidos de ella** los materiales de terceros que la tesis reproduce o enlaza:

- **Citas textuales** de otros autores, reproducidas al amparo del derecho de cita con fines de investigación y análisis (art. 32 del texto refundido de la Ley de Propiedad Intelectual, Real Decreto Legislativo 1/1996).
- **Imágenes de obras ajenas**, como *With Hidden Noise* (1916) de Marcel Duchamp. La imagen se reproduce con fines de análisis académico; aunque WikiArt la presenta como de dominio público en EE. UU., la obra sigue protegida en la Unión Europea.
- **Grabaciones, vídeos, figuras y documentos** de otras personas o instituciones, que conservan su licencia original (por ejemplo, CC BY-SA 3.0 en los registros de radio aporee) o sus condiciones particulares.
- **El estilo [apa.csl](apa.csl)**, distribuido con su propia licencia CC BY-SA 3.0.

Cada uno de estos materiales indica junto a él su autoría, su fuente y, cuando la tiene, su licencia. Para reutilizarlos fuera de este repositorio deben respetarse sus condiciones originales, no las de la tesis.

Consulta el texto completo en [LICENSE](/C:/Users/ubema/OneDrive/Documents/000000_PHD/CADENA-DE-TRANSDUCCION/LICENSE) o el resumen legible en https://creativecommons.org/licenses/by-sa/4.0/deed.es
