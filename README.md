# CADENA DE TRANSDUCCIÓN

Sitio web de tesis doctoral construido con **[Quarto](https://quarto.org/)**, que documenta el proyecto *I N F R A — Variaciones para Cuerpo, Espacio y Sistema de amplificación* a través de capítulos temáticos sobre percepción sonora, infrasonido, conducción ósea y mediación comunitaria.

🔗 **Sitio publicado:** https://rvx.github.io/CADENA-DE-TRANSDUCCION/
📦 **Repositorio:** https://github.com/RVX/CADENA-DE-TRANSDUCCION

---

## 📖 Sobre el proyecto

Este repositorio contiene el código fuente (archivos `.qmd`) y la configuración de Quarto necesarios para generar un sitio web estático de tipo *website* con navegación por capítulos. Cada capítulo se organiza en "nodos" (Umbral, Prótesis, Deriva, Resonancia, Inducción) que corresponden a apartados de la tesis.

El HTML publicado (carpeta `docs/`) **se genera automáticamente** a partir de los archivos fuente `.qmd`; no debe editarse a mano.

---

## 🗂️ Estructura del repositorio

```
_quarto.yml          # Configuración del sitio: navegación, tema, carpeta de salida
index.qmd            # Página de inicio del sitio
indice.qmd           # Índice general del proyecto
c01/                  # Capítulo 1 — Infrasonidos
  umb-01.qmd …        #   Umbral, Prótesis, Deriva, Resonancia, Inducción
c02/                  # Capítulo 2 — Conducción ósea y táctil (lo somático)
  index.qmd, umb-01.qmd …
assets/
  css/tesis.css       # Hoja de estilos del sitio
  img/                # Imágenes de apoyo por capítulo (ej. c02/)
  audio/               # Archivos de audio de apoyo por capítulo (ej. c02/)
docs/                 # Sitio HTML ya renderizado — NO editar a mano, se publica con GitHub Pages
```

> `docs/` es un artefacto de compilación: cada vez que se vuelve a renderizar el sitio, su contenido se sobrescribe por completo.

---

## ✅ Requisitos

- **[Quarto CLI](https://quarto.org/docs/get-started/)** (última versión estable recomendada).
- **Git** para control de versiones.
- (Opcional) **VS Code** con la extensión oficial *Quarto* para previsualización integrada.

No se requieren paquetes adicionales de Python, R ni Node: el sitio es HTML/CSS estático generado directamente desde Markdown/Quarto.

Verifica la instalación con:

```powershell
quarto check
```

---

## 🚀 Previsualizar el sitio en local

Desde la raíz del repositorio:

```powershell
quarto preview
```

Esto levanta un servidor local con recarga en vivo: cada cambio guardado en un `.qmd` se refleja automáticamente en el navegador. Ciérralo con `Ctrl+C`.

---

## ✍️ Cómo editar contenido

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
   ```
   Esto actualiza todo el contenido de `docs/` según lo definido en `project: output-dir: docs` de [_quarto.yml](/C:/Users/ubema/OneDrive/Documents/000000_PHD/CADENA-DE-TRANSDUCCION/_quarto.yml).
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

Este repositorio corresponde a un trabajo de tesis doctoral en curso. Todos los derechos están reservados por su autor/a salvo que se indique explícitamente lo contrario. Si deseas definir una licencia específica de reutilización (por ejemplo Creative Commons), añade un archivo `LICENSE` en la raíz del repositorio.
