import { join } from "stdlib/path";

const outputs = Deno.env.get("QUARTO_PROJECT_OUTPUT_FILES");
if (outputs === undefined) {
  throw new Error("Este script debe ejecutarse como post-render de Quarto.");
}
const htmlFiles = outputs.split(/\r?\n/).filter((file) => file.endsWith(".html"));
const htmlOnly = Deno.env.get("TESIS_SOLO_HTML") === "1";
if (htmlFiles.length > 0 && htmlOnly) {
  console.log("Modo de redacción: solo HTML; las descargas PDF no se han actualizado. No publicar esta vista como edición completa.");
}
if (htmlFiles.length > 0 && !htmlOnly) {
  const outputDir = Deno.env.get("QUARTO_PROJECT_OUTPUT_DIR");
  if (!outputDir) {
    throw new Error("Quarto no ha indicado el directorio de salida.");
  }
  const editions = [
    {
      source: join("build", "edicion-pdf", "auditory-bodies.pdf"),
      name: "auditory-bodies.pdf",
      command: "quarto render --profile print --to pdf",
    },
    {
      source: join("build", "laboratorio-pdf", "laboratorio-plataforma.pdf"),
      name: "laboratorio-plataforma.pdf",
      command: "quarto render laboratorio-plataforma.qmd --profile laboratorio --to pdf",
    },
  ];
  const destination = join(outputDir, "downloads");
  Deno.mkdirSync(destination, { recursive: true });
  for (const edition of editions) {
    let bytes: Uint8Array;
    try {
      bytes = Deno.readFileSync(edition.source);
    } catch (error) {
      if (error instanceof Deno.errors.NotFound) {
        throw new Error(
          `Falta ${edition.name}. Ejecuta primero: ${edition.command}`,
          { cause: error },
        );
      }
      throw error;
    }
    if (new TextDecoder().decode(bytes.subarray(0, 5)) !== "%PDF-") {
      throw new Error(`El archivo ${edition.source} no tiene una cabecera PDF válida.`);
    }
    Deno.writeFileSync(join(destination, edition.name), bytes);
    console.log(`PDF publicado en la salida web: downloads/${edition.name}`);
  }
}
