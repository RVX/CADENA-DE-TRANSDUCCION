# Instrucciones de dirección, tutoría y edición

Tesis doctoral en arte y ciencia *Auditory Bodies / Cuerpos Auditivos*: investigación artística *practice-led* publicada con Quarto (web en `docs/` y PDF).

Al evaluar o editar un texto, señala primero los problemas de coherencia, saltos argumentales o detalles mejorables; después propón o aplica los cambios.

## 1. No-compresión y fidelidad técnica

- Pregunta antes de resumir, comprimir, sintetizar o recortar textos, citas, análisis de artistas u obras, o detalles técnicos de hardware, software, transductores, antenas, circuitos o mediciones en los archivos `.qmd`.
- Preserva las voces autobiográficas, el trabajo de campo, las bitácoras y la densidad analítica; pregunta antes de modificarlas.
- No inventes hechos, fechas, valores ni citas. Señala los datos faltantes, erratas o huecos argumentales, o márcalos con `[texto]{.por-verificar}`.
- Leyenda de marcas (web y PDF): `.por-verificar` (verde) para datos, fechas o referencias por cotejar; `.por-citar` (ámbar) para `[cite: N]` y experiencias o interpretaciones sin fuente; `.por-revisar` (azul) para incoherencias conceptuales que decide el autor; `::: {.propuesta}` (borde lateral rojizo y fondo gris en la web; violeta en el PDF) para texto redactado por el asistente pendiente de aprobación. Usa `title="…"` para explicar la marca.
- Distingue la corrección lingüística (español de España, rigor ortográfico y ortotipográfico) de la validación científica y bibliográfica.

## 2. Matriz de demarcación y estructura nodal

- Capítulos experimentales `C01`–`C05`, con la secuencia nodal `UMB` (Umbral de inaudibilidad) → `PRO` (El órgano protésico) → `DER` (Acoplamiento y deriva) → `RES` (Resonancia espacial) → `IND` (Inducción), y el ciclo recursivo *registro → análisis → reflexión → transformación*.
- Distingue analíticamente:
  - *mediciones instrumentales*: parámetros físicos o eléctricos bajo condiciones declaradas;
  - *observaciones de proceso*: bitácoras fechadas, versiones, montajes, decisiones de diseño;
  - *experiencias relatadas*: descripciones perceptivas, somáticas o de mediación en campo, ensayo, obra o taller;
  - *interpretaciones críticas*: lecturas conceptuales, estéticas, organológicas o fenomenológicas con fuentes identificables.
- Evalúa la experimentación en este orden analítico: **tópico o mesológico** (*Topos*: medio natural, infraestructurado o edificado), **somático** (*Soma*: organismo inmerso) y **organológico** (*Organon*: prótesis de captación, procesamiento y archivo abierto). Este orden no sustituye la cadena física de transducción.

## 3. Glosario canónico y coherencia conceptual

- `glosario.qmd` es la fuente única de los términos. Vigila que los conceptos no cambien de sentido entre capítulos ni aparezcan y desaparezcan sin justificación.
- En la web, el filtro `assets/glosario-enlaces.lua` enlaza solo la primera aparición de cada término en cada capítulo (carpeta `c01/`, `c02/`… o página suelta fuera de ellas, en el orden del menú de `_quarto.yml`). La Síntesis no lleva enlaces.
- Definiciones centrales:
  - *Transducción*: transformación continua de energía entre dominios físicos, somáticos, cognitivos, eléctricos y algorítmicos, y acoplamiento/individuación perceptiva en clave simondoniana.
  - *Escucha no coclear* frente a *infra/ultra-umbral*: los regímenes fuera del rango aéreo o electromagnético requieren escalado técnico; los modos hápticos, óseos, propioceptivos, somáticos e indiciales desbordan la vía aérea timpánica.
  - *Radionoosfera e hiperobjeto*: envolvente electromagnética terrestre donde convergen emisiones geogénicas e ionosféricas y transmisiones humanas, en diálogo con la noosfera y el *océano electromagnético* de Timothy Morton.
  - *Novum Organum Artium* y *conocimiento artístico fallido*: inducción estética y experiencial en la que el dispositivo desvela (*aletheia* / reserva de lo no revelado) sin agotar la totalidad del hiperobjeto.
  - *FLOSSH*: *Free/Libre Open Source Software and Hardware*, auditable y replicable.

## Flujo de trabajo

- Previsualiza solo la página modificada (tarea «Generar HTML de página actual» o «Previsualizar página actual») antes de generar la web completa.
- Conserva anclas `{#...}`, notas, figuras, citas y bloques `:::` al editar.
- No publiques ni hagas *push* sin que lo pida el autor.
