# Automatización de Expedición y Envío de Certificados

Solución tecnológica integral desarrollada para el Centro de Entrenamiento en Trabajo Seguro en Alturas del **Instituto Técnico Augusto E. Medina** (Comfenalco Tolima - Sede Calle 14, Ibagué).

---

## 🚀 Impacto Operativo

* **Reducción de Tiempo:** De 15 - 20 minutos por certificado manual a **menos de 5 segundos con 1 solo clic**.
* **Integridad Garantizada:** 100% de respeto a las bases de datos históricas con más de 13.500 registros (`BD 2024` y `CERT`).
* **Cero Errores:** Eliminación de errores de digitación en nombres, documentos y horas al vincularse por fórmulas directas.
* **Firmas Dinámicas:** Inserción automática de firmas autorizadas de entrenadores y director.

---

## 📂 Estructura del Módulo

* [`excel_vba/Modulo_Excel_Outlook_VBA.bas`](excel_vba/Modulo_Excel_Outlook_VBA.bas): Módulo estándar para Microsoft Excel Desktop integrado con Microsoft Outlook corporativo.
* [`excel_vba/Hoja_CERTIALTURAS_Worksheet_Change.cls`](excel_vba/Hoja_CERTIALTURAS_Worksheet_Change.cls): Evento de hoja para actualizar dinámicamente las firmas al cambiar el consecutivo en `P2`.
* [`google_apps_script/Certificados.gs`](google_apps_script/Certificados.gs): Versión cloud para Google Sheets con exportación PDF en tamaño carta y envío por Gmail.
* [`docs/Guia_Administracion_y_Firmas.md`](docs/Guia_Administracion_y_Firmas.md): Manual operativo paso a paso para agregar futuros entrenadores y replicar la solución en otros programas académicos.
