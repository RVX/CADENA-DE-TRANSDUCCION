import { dirname, join, relative } from "stdlib/path";

const outputs = Deno.env.get("QUARTO_PROJECT_OUTPUT_FILES");
if (outputs === undefined) {
  throw new Error("Este script debe ejecutarse como post-render de Quarto.");
}
const htmlFiles = outputs.split(/\r?\n/).filter((file) => file.endsWith(".html"));
if (htmlFiles.length > 0) {
  const outputDir = Deno.env.get("QUARTO_PROJECT_OUTPUT_DIR");
  if (!outputDir) {
    throw new Error("Quarto no ha indicado el directorio de salida.");
  }
  const source = join("build", "edicion-pdf", "auditory-bodies.pdf");
  let bytes: Uint8Array;
  try {
    bytes = Deno.readFileSync(source);
  } catch (error) {
    if (error instanceof Deno.errors.NotFound) {
      throw new Error(
        "Falta la maqueta PDF. Ejecuta primero: quarto render --profile print --to pdf",
        { cause: error },
      );
    }
    throw error;
  }
  if (new TextDecoder().decode(bytes.subarray(0, 5)) !== "%PDF-") {
    throw new Error(`El archivo ${source} no tiene una cabecera PDF válida.`);
  }
  const destination = join(outputDir, "downloads");
  Deno.mkdirSync(destination, { recursive: true });
  const published = join(destination, "auditory-bodies.pdf");
  Deno.writeFileSync(published, bytes);
  for (const file of htmlFiles) {
    const text = Deno.readTextFileSync(file);
    const placeholder = 'href="/downloads/auditory-bodies.pdf"';
    if (!text.includes(placeholder)) {
      throw new Error(`Falta el enlace de descarga esperado en ${file}.`);
    }
    // Quarto does not rebase custom other-links for nested pages or project Pages.
    const href = relative(dirname(file), published).replaceAll("\\", "/");
    Deno.writeTextFileSync(file, text.replaceAll(placeholder, `href="${href}"`));
  }
  console.log("PDF de trabajo publicado en la salida web: downloads/auditory-bodies.pdf");
}
