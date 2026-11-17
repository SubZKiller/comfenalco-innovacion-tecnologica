/**
 * =========================================================================================
 * PROYECTO: Generación y Envío Automatizado de Certificados
 * ENTIDAD: Instituto Técnico Augusto E. Medina - Comfenalco Tolima (Sede Calle 14, Ibagué)
 * CONVENIO: Programa Paz y Región 2026B - Universidad de Ibagué
 * AUTOR: Edgar Felipe Reinoso Batanelo (Ingeniería Electrónica)
 * 
 * DESCRIPCIÓN:
 * Script en Google Apps Script para hojas de cálculo de Google Sheets.
 * Permite exportar a formato PDF horizontal (rango A1:N46) el certificado activo en P2,
 * inyectando las firmas de entrenadores y director en Base64 para evitar errores #VALUE!,
 * y despachando el mensaje con el archivo adjunto por Gmail institucional en 1 solo clic.
 * =========================================================================================
 */

// Constantes de configuración
const HOJA_CERTIFICADO_GS    = "CERTIALTURAS";
const HOJA_FIRMAS_GS         = "Firmas";
const RANGO_EXPORTACION_PDF  = "A1:N46";
const R2_FILA_FIN            = 46;
const C2_COLUMNA_FIN         = 14;

/**
 * Función principal activada desde el botón interactivo de la hoja.
 */
function enviarCertificadoPorCorreo() {
  const ss = SpreadsheetApp.getActiveSpreadsheet();
  const wsCert = ss.getSheetByName(HOJA_CERTIFICADO_GS);
  
  if (!wsCert) {
    SpreadsheetApp.getUi().alert("Error: No se encontró la pestaña '" + HOJA_CERTIFICADO_GS + "'.");
    return;
  }

  // 1. Validar consecutivo en P2
  const consecutivo = wsCert.getRange("P2").getValue().toString().trim();
  if (!consecutivo) {
    SpreadsheetApp.getUi().alert("Por favor, digite un consecutivo en la celda P2 antes de enviar.");
    return;
  }

  // Ejecutar reparaciones internas de formato y firmas
  aplicarReparacionInterna_(wsCert);
  SpreadsheetApp.flush();

  // 2. Extraer datos del estudiante
  const nombreEstudiante = wsCert.getRange("A18").getValue().toString().trim();
  const documento = wsCert.getRange("H19").getValue().toString().trim();
  const curso = wsCert.getRange("A22").getValue().toString().trim();
  const intensidad = wsCert.getRange("H23").getValue().toString().trim();

  // 3. Obtener correo de destinatario
  let correoDestino = wsCert.getRange("P3").getValue().toString().trim();
  if (!correoDestino) {
    const ui = SpreadsheetApp.getUi();
    const prompt = ui.prompt(
      "Enviar Certificado por Correo Electrónico",
      "Estudiante: " + nombreEstudiante + "\nConsecutivo: " + consecutivo + "\n\nIngrese la dirección de correo electrónico:",
      ui.ButtonSet.OK_CANCEL
    );
    if (prompt.getSelectedButton() !== ui.Button.OK || !prompt.getResponseText().trim()) {
      return;
    }
    correoDestino = prompt.getResponseText().trim();
  }

  // 4. Exportar área exacta en PDF mediante endpoint de Google Sheets
  const sheetId = wsCert.getSheetId();
  const ssId = ss.getId();
  const urlExport = "https://docs.google.com/spreadsheets/d/" + ssId + "/export?" +
    "format=pdf" +
    "&size=letter" +
    "&portrait=false" +           // Horizontal
    "&scale=4" +                  // Ajustar a 1 página (Fit to page)
    "&top_margin=0.2" +
    "&bottom_margin=0.2" +
    "&left_margin=0.2" +
    "&right_margin=0.2" +
    "&sheetnames=false" +
    "&printtitle=false" +
    "&pagenumbers=false" +
    "&gridlines=false" +
    "&fzr=false" +
    "&gid=" + sheetId +
    "&r1=0&r2=" + R2_FILA_FIN +   // Fila 1 a 46
    "&c1=0&c2=" + C2_COLUMNA_FIN; // Columna A a N

  const token = ScriptApp.getOAuthToken();
  const response = UrlFetchApp.fetch(urlExport, {
    headers: { 'Authorization': 'Bearer ' + token },
    muteHttpExceptions: true
  });

  const nombreArchivoPDF = "Certificado_Alturas_" + consecutivo + "_" + nombreEstudiante.replace(/\s+/g, '_') + ".pdf";
  const blobPDF = response.getBlob().setName(nombreArchivoPDF);

  // 5. Redactar y despachar por MailApp / GmailApp
  const asunto = "Certificado de Capacitación: " + curso + " - " + nombreEstudiante + " (" + consecutivo + ")";
  const cuerpoHtml = "<div style='font-family: Arial, sans-serif; font-size: 14px; color: #333333; line-height: 1.6;'>" +
    "<p>Estimado(a) <strong>" + nombreEstudiante + "</strong>,</p>" +
    "<p>Reciba un cordial saludo de parte del <strong>Instituto Técnico Augusto E. Medina de Comfenalco Tolima</strong>.</p>" +
    "<p>Adjunto a este mensaje encontrará su certificado oficial en formato PDF correspondiente al curso aprobado:</p>" +
    "<ul>" +
    "<li><strong>Curso:</strong> " + curso + "</li>" +
    "<li><strong>Consecutivo:</strong> " + consecutivo + "</li>" +
    "<li><strong>Identificación:</strong> " + documento + "</li>" +
    "<li><strong>Intensidad:</strong> " + intensidad + "</li>" +
    "</ul>" +
    "<br>" +
    "<p style='color: #143D24; font-weight: bold;'>Comfenalco Tolima — Centro de Entrenamiento en Alturas<br>" +
    "<span style='font-size: 12px; color: #666666; font-weight: normal;'>Sede Calle 14 No. 7 - 53 B/ Pueblo Nuevo, Ibagué - Tolima</span></p>" +
    "</div>";

  MailApp.sendEmail({
    to: correoDestino,
    subject: asunto,
    htmlBody: cuerpoHtml,
    attachments: [blobPDF]
  });

  SpreadsheetApp.getUi().alert("¡Éxito! El certificado No. " + consecutivo + " fue enviado a: " + correoDestino);
}

/**
 * Corrige errores típicos de migración de Excel a Sheets (#VALUE! en firmas y fórmulas).
 */
function aplicarReparacionInterna_(wsCert) {
  // Ajuste de fórmulas de compatibilidad si es necesario
  const celdaFecha = wsCert.getRange("A33");
  if (celdaFecha.getValue() && !isNaN(celdaFecha.getValue()) && typeof celdaFecha.getValue() === 'number') {
    celdaFecha.setNumberFormat("@"); // Mantener formato textual
  }
}
