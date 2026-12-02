# CADENA DE TRANSDUCCIÓN

Sitio web que documenta el proyecto de investigación y la tesis doctoral de Víctor Mazón Gardoqui a través de capítulos temáticos sobre percepción sonora, infrasonido, conducción ósea y mediación comunitaria.


**Sitio publicado:** https://rvx.github.io/CADENA-DE-TRANSDUCCION/


**Repositorio:** https://github.com/RVX/CADENA-DE-TRANSDUCCION


Construido con **[Quarto](https://quarto.org/)**.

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
introduccion.qmd         # Planteamiento y estructura de la investigación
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
  img/c02/               # Imágenes del capítulo 2
  audio/c02/             # Audio del capítulo 2
docs/                    # Sitio generado por Quarto
  c01/, c02/             # Páginas de los capítulos
  assets/, site_libs/    # Recursos del sitio generado
  search.json            # Índice de búsqueda
  sitemap.xml            # Mapa del sitio
  robots.txt             # Indicaciones para rastreadores
```

> `docs/` es un artefacto de compilación: cada vez que se vuelve a renderizar el sitio, su contenido se sobrescribe por completo.

El orden de lectura de *Auditory Bodies / Cuerpos Auditivos* es: portada, índice, introducción, capítulos C01–C05, conclusiones, referencias, bibliografía complementaria, figuras y otros materiales, y glosario. La edición actual sigue siendo un sitio Quarto de tipo `website`, no una edición `book` con numeración global.

---

## ✅ Requisitos

- **[Quarto CLI](https://quarto.org/docs/get-started/)** (última versión estable recomendada).
- **Git** para control de versiones.
- (Opcional) **VS Code** con la extensión oficial *Quarto* para previsualización integrada.

No se requieren paquetes adicionales de Python, R ni Node: el sitio es HTML/CSS estático generado directamente desde Markdown/Quarto.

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

## 🚀 Previsualizar el sitio en local

Desde la raíz del repositorio:

```powershell
quarto preview
```

Esto levanta un servidor local con recarga en vivo: cada cambio guardado en un `.qmd` se refleja automáticamente en el navegador. Ciérralo con `Ctrl+C`.

---

## ✍️ Cómo editar contenido

Para las citas, referencias, figuras y materiales de investigación sigo los [criterios editoriales](criterios-editoriales.qmd). El [glosario](glosario.qmd) recoge definiciones de trabajo; la bibliografía APA 7 todavía requiere fuentes verificadas y configuración de CSL.

La impresión del sitio dispone de estilos específicos de consulta en A4. No constituye una edición doctoral unificada: los criterios editoriales recogen lo pendiente sobre notas al pie, paginación continua, índices y formato de entrega.

### Maqueta PDF de trabajo

La web sigue siendo la edición de consulta y se configura en `_quarto.yml`. El perfil [_quarto-print.yml](/C:/Users/ubema/OneDrive/Documents/000000_PHD/CADENA-DE-TRANSDUCCION/_quarto-print.yml) configura por separado una maqueta de libro en PDF, inspirada en la composición Tufte: tipografía serif, márgenes amplios y notas, citas y pies de figuras en el margen.

Para generarla en Windows:

```powershell
quarto render --profile print --to pdf
```

El archivo de salida previsto es `build/edicion-pdf/auditory-bodies.pdf`; no se publica en GitHub Pages ni modifica `docs/`. La salida PDF requiere una distribución LaTeX. Si no está instalada, Quarto permite instalar TinyTeX con `quarto install tinytex`; comprueba después el entorno con `quarto check`.

**Esta salida es solo una maqueta parcial, no una versión de tesis para entregar.** C01 tiene archivos fuente vacíos y todavía no existen fuentes para C03–C05, así que el perfil incluye únicamente la introducción, el material disponible de C02 y las secciones finales de trabajo. La tabla de contenido se genera desde los capítulos incluidos. Quarto genera una página de título con los metadatos del libro y el perfil incluye también la portada actual (`index.qmd`); el primer render debe comprobar si se duplica la portada y resolverlo antes de aprobar la edición. Las marcas `[cite: ...]` que quedan en C02 no son citas Quarto ni se convertirán en referencias APA: primero hay que recuperar y verificar las fuentes originales. La paginación, los márgenes de encuadernación, las notas y el cumplimiento de las normas de la universidad deben revisarse sobre un PDF renderizado antes de ampliar o aprobar esta edición.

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
2. **Edita** el o los archivos `.qmd` necesarios y revísalos con `quarto preview`.
3. **Renderiza el sitio completo** para regenerar `docs/` a partir de los fuentes:
   ```powershell
   quarto render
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
   Esto actualiza todo el contenido de `docs/` según lo definido en `project: output-dir: docs` de [_quarto.yml](/C:/Users/ubema/OneDrive/Documents/000000_PHD/CADENA-DE-TRANSDUCCION/_quarto.yml).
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

> ⚠️ Si solo editas los `.qmd` y haces `git push` sin ejecutar antes `quarto render`, el sitio publicado **no cambiará**, porque GitHub Pages sirve el HTML ya compilado en `docs/`, no los fuentes `.qmd`.

---

## 🔐 Buenas prácticas y seguridad

- **Nunca** incluyas credenciales, tokens de acceso, claves de API o datos personales sensibles en los archivos `.qmd`, en `_quarto.yml` o en el historial de commits.
- No agregues HTML o JavaScript embebido de fuentes no confiables dentro de los `.qmd`: el contenido se publica tal cual en un sitio público.
- Mantén `/.quarto/` y los archivos `*.quarto_ipynb` fuera del control de versiones (ya están excluidos en [.gitignore](/C:/Users/ubema/OneDrive/Documents/000000_PHD/CADENA-DE-TRANSDUCCION/.gitignore); son caché local de renderizado, no deben compartirse ni son necesarios para publicar).
- Usa solo extensiones y temas de Quarto de fuentes oficiales o de confianza si en el futuro agregas alguna en `_quarto.yml`.
- Antes de hacer `git push`, revisa que `docs/search.json` y `docs/sitemap.xml` (generados automáticamente) no expongan contenido que no deba ser público todavía.

---

## 📄 Licencia y uso

© 2026, **Víctor Mazón Gardoqui**.

Fecha de preparación: pendiente de registrar.

Todo el contenido de este repositorio (textos, imágenes, audio y demás materiales de la tesis "Cadena de Transducción" / proyecto *I N F R A*) se publica bajo licencia **Creative Commons Atribución-CompartirIgual 4.0 Internacional (CC BY-SA 4.0)**.

Eres libre de compartir y adaptar el material, incluso con fines comerciales, siempre que:

- **Atribución**: reconocer la autoría de Víctor Mazón Gardoqui, enlazar a la licencia e indicar si se hicieron cambios.
- **Compartir igual**: cualquier obra derivada debe distribuirse bajo esta misma licencia.

Consulta el texto completo en [LICENSE](/C:/Users/ubema/OneDrive/Documents/000000_PHD/CADENA-DE-TRANSDUCCION/LICENSE) o el resumen legible en https://creativecommons.org/licenses/by-sa/4.0/deed.es
