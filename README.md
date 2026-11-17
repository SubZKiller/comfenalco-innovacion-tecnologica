# Soluciones Tecnológicas e Innovación Operativa — Comfenalco Tolima

Repositorio oficial con los desarrollos de software, automatización de procesos y diseño electrónico implementados durante el **Convenio de Práctica Paz y Región 2026B** entre la **Universidad de Ibagué** y la **Caja de Compensación Familiar Comfenalco Tolima** (Instituto Técnico Augusto E. Medina — Sede Calle 14, Ibagué).

**Autor:** Edgar Felipe Reinoso Batanelo  
**Programa Académico:** Ingeniería Electrónica (Cód. 2420171034) — Universidad de Ibagué  
**Supervisores:** Mayte García Barrios (Interlocutora) | Oscar Andrés Romero Martínez (Asesor Regional)  

---

## 📁 Estructura del Repositorio

El repositorio se divide en dos módulos tecnológicos principales:

### 1. [`01_automatizacion_certificados/`](01_automatizacion_certificados/)
* **Descripción:** Sistema automatizado para la consulta, inserción dinámica de firmas transparentes, exportación a PDF (A1:N46 en formato carta horizontal) y envío masivo por correo electrónico de certificados oficiales de Trabajo Seguro en Alturas (Resolución 4272 de 2021).
* **Tecnologías:** VBA (Visual Basic for Applications) para Excel Desktop + Microsoft Outlook, y Google Apps Script (JavaScript) para Google Workspace.
* **Impacto:** Reduce el tiempo de trámite de 15 minutos a menos de 5 segundos con 1 clic, resguardando intactas las bases de datos históricas de más de 13.500 registros.

### 2. [`02_sistema_timbre_arduino/`](02_sistema_timbre_arduino/)
* **Descripción:** Sistema electrónico automatizado de timbre institucional y alarma de emergencia con pulsador industrial tipo hongo (seta de 22 mm con enclavamiento mecánico) y relé optoacoplado para cargas de 110V/220V CA.
* **Tecnologías:** Microcontrolador Arduino (C++ no bloqueante con `millis()`), aislamiento galvánico de alta potencia y diagramas esquemáticos en formato vectorial SVG y texto.
* **Impacto en SST:** Elimina el riesgo de atrapamiento del funcionario de portería durante sismos, permitiéndole accionar la alarma con un solo golpe y evacuar de inmediato hacia un punto seguro. Incluye la hoja de ruta para escalarlo a un Sistema de Alerta Temprana (SAT) con Raspberry Pi.

---

## 🛠️ Requisitos de Instalación y Uso

### Módulo de Certificados (Excel / Outlook)
1. Abrir el archivo de la base de datos en Microsoft Excel Desktop.
2. Presionar `Alt + F11` para abrir el editor de Visual Basic.
3. Ir a `Archivo` > `Importar archivo...` y seleccionar `Modulo_Excel_Outlook_VBA.bas`.
4. En el objeto de la hoja del certificado (`CERTIALTURAS`), pegar el código de `Hoja_CERTIALTURAS_Worksheet_Change.cls`.
5. Guardar como libro habilitado para macros (`.xlsm`).

### Módulo de Timbre y Alarma (Arduino)
1. Abrir `sistema_timbre_alarma.ino` en el [Arduino IDE](https://www.arduino.cc/en/software).
2. Seleccionar la placa (Arduino Uno o Nano) y el puerto COM correspondiente.
3. Conectar el módulo relé y el pulsador según el [Diagrama de Conexiones](02_sistema_timbre_arduino/esquematicos/diagrama_conexion_texto.md).
4. Compilar y cargar el firmware a la placa.

---

## 📄 Licencia

Este proyecto está bajo la Licencia MIT. Consulte el archivo [`LICENSE`](LICENSE) para más detalles.
