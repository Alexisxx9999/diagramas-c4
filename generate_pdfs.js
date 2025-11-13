// 📄 generate_pdfs.js (versión completa optimizada)
import fs from "fs";
import path from "path";
import { execSync } from "child_process";
import PDFDocument from "pdfkit";

// ⚙️ Configuración
const CONFIG = {
  systemsDir: "./sistemas_codigo",
  outputDir: "./sistemas_pdf",
  structurizrCli: 'java -cp "./lib/*" com.structurizr.cli.StructurizrCliApplication',
  plantUmlJar: "C:/Tools/plantuml/plantuml-1.2025.10.jar",
  dslPattern: /^c[123]([_-][1-4])?\.dsl$/i, // ✅ Acepta c3_1.dsl y c3-1.dsl
  cleanOldFiles: true, // Cambiar a false si solo quieres regenerar lo que falta
  fullCleanup: true // Cambiar a false para no eliminar carpetas out/ y PDFs existentes
};

// 📊 Estadísticas
const stats = {
  systemsProcessed: 0,
  diagramsGenerated: 0,
  pdfsCreated: 0,
  errors: []
};

// 🛠️ Utilidades
const log = {
  info: (msg) => console.log(`ℹ️  ${msg}`),
  success: (msg) => console.log(`✅ ${msg}`),
  warn: (msg) => console.warn(`⚠️  ${msg}`),
  error: (msg) => console.error(`❌ ${msg}`)
};

function ensureDir(dir) {
  if (!fs.existsSync(dir)) {
    fs.mkdirSync(dir, { recursive: true });
    log.info(`Directorio creado: ${dir}`);
  }
}

function cleanDirectory(dir, extensions = [".png", ".puml"]) {
  if (!fs.existsSync(dir)) return;

  const files = fs.readdirSync(dir);
  let cleaned = 0;

  for (const file of files) {
    if (extensions.some(ext => file.endsWith(ext))) {
      fs.rmSync(path.join(dir, file));
      cleaned++;
    }
  }

  if (cleaned > 0) {
    log.info(`Limpiados ${cleaned} archivos en ${dir}`);
  }
}

function cleanAllOutputs() {
  log.info("🧹 Limpiando todos los outputs anteriores...");

  // Limpiar carpetas out/ de cada sistema
  const systems = fs.readdirSync(CONFIG.systemsDir);
  let outDirsRemoved = 0;

  for (const system of systems) {
    const systemPath = path.join(CONFIG.systemsDir, system);
    if (!fs.statSync(systemPath).isDirectory()) continue;

    const outPath = path.join(systemPath, "out");
    if (fs.existsSync(outPath)) {
      fs.rmSync(outPath, { recursive: true, force: true });
      outDirsRemoved++;
    }
  }

  if (outDirsRemoved > 0) {
    log.info(`  Eliminadas ${outDirsRemoved} carpetas out/`);
  }

  // Limpiar PDFs generados
  if (fs.existsSync(CONFIG.outputDir)) {
    const pdfCount = fs.readdirSync(CONFIG.outputDir)
      .filter(f => f.endsWith('.pdf')).length;
    fs.rmSync(CONFIG.outputDir, { recursive: true, force: true });
    if (pdfCount > 0) {
      log.info(`  Eliminados ${pdfCount} PDFs anteriores`);
    }
  }

  log.success("Limpieza completa finalizada\n");
}

function sortDiagramFiles(files) {
  return files.sort((a, b) => {
    // Extraer nivel (c1, c2, c3) y subnivel (_1, -1, _2, -2, etc.)
    const parseFile = (name) => {
      const match = name.match(/c([123])(?:[_-](\d+))?/i);
      if (!match) return { level: 99, sublevel: 99 };
      return {
        level: parseInt(match[1]),
        sublevel: match[2] ? parseInt(match[2]) : 0
      };
    };

    const aData = parseFile(a);
    const bData = parseFile(b);

    if (aData.level !== bData.level) {
      return aData.level - bData.level;
    }
    return aData.sublevel - bData.sublevel;
  });
}

// 🔍 Verificar archivos DSL disponibles
function listAllDSLFiles() {
  log.info("📋 Verificando archivos DSL en todos los sistemas...\n");

  const systems = fs.readdirSync(CONFIG.systemsDir)
    .filter(item => {
      const itemPath = path.join(CONFIG.systemsDir, item);
      return fs.statSync(itemPath).isDirectory();
    });

  let totalDSL = 0;
  let withDash = 0;
  let withUnderscore = 0;

  for (const system of systems) {
    const systemPath = path.join(CONFIG.systemsDir, system);
    const dslFiles = fs.readdirSync(systemPath)
      .filter(f => f.endsWith(".dsl"))
      .sort();

    if (dslFiles.length > 0) {
      console.log(`📁 ${system}:`);
      dslFiles.forEach(f => {
        totalDSL++;
        const hasUnderscore = f.match(/c[123]_\d/);
        const hasDash = f.match(/c[123]-\d/);

        if (hasUnderscore) {
          withUnderscore++;
          console.log(`   ✅ ${f} (guión bajo)`);
        } else if (hasDash) {
          withDash++;
          console.log(`   ✅ ${f} (guión medio)`);
        } else {
          console.log(`   ✅ ${f}`);
        }
      });
      console.log("");
    }
  }

  log.info(`Total: ${totalDSL} archivos DSL encontrados`);
  if (withDash > 0) log.info(`  → ${withDash} con guión medio (-)`);
  if (withUnderscore > 0) log.info(`  → ${withUnderscore} con guión bajo (_)`);
  console.log("");
}

// 🎨 Generar diagramas para un sistema
async function generateDiagramsForSystem(systemPath, systemName) {
  const outPath = path.join(systemPath, "out");
  ensureDir(outPath);

  // Limpiar archivos antiguos si está habilitado
  if (CONFIG.cleanOldFiles) {
    cleanDirectory(outPath);
  }

  // Buscar archivos DSL válidos (acepta _ y -)
  const dslFiles = fs.readdirSync(systemPath)
    .filter(f => CONFIG.dslPattern.test(f));

  if (dslFiles.length === 0) {
    log.warn(`No se encontraron archivos DSL válidos en ${systemName}`);
    return [];
  }

  log.info(`Procesando ${dslFiles.length} archivos DSL en ${systemName}`);

  // Exportar cada DSL a PlantUML
  const sortedDSL = sortDiagramFiles(dslFiles);

  for (const dsl of sortedDSL) {
    const dslPath = path.join(systemPath, dsl);
    log.info(`  📄 Exportando ${dsl}...`);

    try {
      execSync(
        `${CONFIG.structurizrCli} export -workspace "${dslPath}" -format plantuml -output "${outPath}"`,
        { stdio: "pipe", encoding: "utf-8" }
      );
      stats.diagramsGenerated++;
    } catch (error) {
      log.error(`Error exportando ${dsl}: ${error.message}`);
      stats.errors.push(`${systemName}/${dsl}: Export failed`);
      continue;
    }
  }

  // Generar PNGs desde PlantUML (excluyendo archivos *-key.puml)
  const pumlFiles = fs.readdirSync(outPath)
    .filter(f => f.endsWith(".puml") && !f.includes("-key"));

  log.info(`Generando ${pumlFiles.length} imágenes PNG...`);

  for (const puml of pumlFiles) {
    const pumlPath = path.join(outPath, puml);

    try {
      execSync(
        `java -jar "${CONFIG.plantUmlJar}" "${pumlPath}"`,
        { stdio: "pipe", encoding: "utf-8" }
      );
    } catch (error) {
      log.error(`Error generando PNG para ${puml}: ${error.message}`);
      stats.errors.push(`${systemName}/${puml}: PNG generation failed`);
    }
  }

  // Retornar solo los PNGs generados (sin archivos *-key.png)
  return fs.readdirSync(outPath)
    .filter(f => f.endsWith(".png") && !f.includes("-key"))
    .map(f => path.join(outPath, f));
}

// 📚 Crear PDF para un sistema
function createSystemPDF(systemName, imagePaths) {
  if (imagePaths.length === 0) {
    log.warn(`No hay imágenes para generar PDF de ${systemName}`);
    return false;
  }

  const pdfPath = path.join(CONFIG.outputDir, `${systemName}.pdf`);
  const doc = new PDFDocument({
    autoFirstPage: false,
    size: "A4",
    margin: 50
  });

  doc.pipe(fs.createWriteStream(pdfPath));

  // Ordenar imágenes
  const sortedImages = sortDiagramFiles(imagePaths);

  for (const imagePath of sortedImages) {
    const fileName = path.basename(imagePath, ".png");
    const match = fileName.match(/c([123])(?:[_-](\d+))?/i);

    let diagramTitle = "Diagrama";
    if (match) {
      const level = match[1];
      const sublevel = match[2];
      diagramTitle = `Diagrama C${level}${sublevel ? `.${sublevel}` : ""}`;
    }

    doc.addPage();

    // Título del sistema (solo en primera página)
    if (imagePath === sortedImages[0]) {
      doc.fontSize(24)
        .fillColor("#2c3e50")
        .text(systemName, { align: "center" });
      doc.moveDown(0.3);
      doc.fontSize(12)
        .fillColor("#7f8c8d")
        .text("Arquitectura de Software - Modelo C4", { align: "center" });
      doc.moveDown(1);
    }

    // Título del diagrama
    doc.fontSize(16)
      .fillColor("#34495e")
      .text(diagramTitle, { align: "center" });
    doc.moveDown(0.5);

    // Insertar imagen (ajustada al tamaño de página)
    try {
      doc.image(imagePath, {
        fit: [doc.page.width - 100, doc.page.height - 200],
        align: "center",
        valign: "center"
      });
    } catch (error) {
      log.error(`Error insertando imagen ${imagePath}: ${error.message}`);
      doc.fontSize(12).fillColor("red").text(`Error al cargar imagen: ${fileName}`);
    }

    // Pie de página
    doc.fontSize(8)
      .fillColor("#95a5a6")
      .text(
        `${path.basename(imagePath)}`,
        50,
        doc.page.height - 30,
        { align: "center" }
      );
  }

  doc.end();
  log.success(`PDF generado: ${pdfPath} (${sortedImages.length} diagramas)`);
  stats.pdfsCreated++;
  return true;
}

// 🚀 Proceso principal
async function main() {
  log.info("🚀 Iniciando generación de PDFs de diagramas C4...\n");

  // Limpieza completa si está habilitada
  if (CONFIG.fullCleanup) {
    cleanAllOutputs();
  }

  // Verificar archivos DSL disponibles
  listAllDSLFiles();

  ensureDir(CONFIG.outputDir);

  const systems = fs.readdirSync(CONFIG.systemsDir)
    .filter(item => {
      const itemPath = path.join(CONFIG.systemsDir, item);
      return fs.statSync(itemPath).isDirectory();
    });

  log.info(`📦 Encontrados ${systems.length} sistemas para procesar\n`);

  for (const system of systems) {
    log.info(`\n${"=".repeat(60)}`);
    log.info(`📦 Procesando sistema: ${system}`);
    log.info("=".repeat(60));

    const systemPath = path.join(CONFIG.systemsDir, system);

    try {
      const imagePaths = await generateDiagramsForSystem(systemPath, system);
      createSystemPDF(system, imagePaths);
      stats.systemsProcessed++;
    } catch (error) {
      log.error(`Error procesando ${system}: ${error.message}`);
      stats.errors.push(`${system}: ${error.message}`);
    }
  }

  // 📊 Resumen final
  console.log("\n" + "=".repeat(60));
  log.success("🎉 Proceso completado!");
  console.log("=".repeat(60));
  console.log(`📊 Estadísticas:`);
  console.log(`   • Sistemas procesados: ${stats.systemsProcessed}/${systems.length}`);
  console.log(`   • Diagramas generados: ${stats.diagramsGenerated}`);
  console.log(`   • PDFs creados: ${stats.pdfsCreated}`);

  if (stats.errors.length > 0) {
    console.log(`\n❌ Errores encontrados (${stats.errors.length}):`);
    stats.errors.forEach(err => console.log(`   • ${err}`));
  } else {
    log.success("\n✨ ¡Todo se generó correctamente sin errores!");
  }
}

// Ejecutar
main().catch(error => {
  log.error(`Error fatal: ${error.message}`);
  process.exit(1);
});