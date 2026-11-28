# Innovación Tecnológica y Optimización Operativa — Comfenalco Tolima
### Convenio Universidad de Ibagué &bull; Programa Paz y Región 2026B
**Estudiante:** Edgar Felipe Reinoso Batanelo (Ingeniería Electrónica - Cód. 2420171034)  
**Entidad Receptora:** Caja de Compensación Familiar Comfenalco Tolima — Instituto Técnico Augusto E. Medina  
**Ubicación:** Sede Calle 14, Ibagué, Tolima  

---

## 📁 Estructura Integral de Entregables del Repositorio

El presente paquete consolida la totalidad de los desarrollos de software, hardware, firmware, diagramas de ingeniería, presentaciones editables (.pptx), informes oficiales en PDF e infografías institucionales generadas durante el semestre académico.

```text
comfenalco-innovacion-tecnologica/
│
├── 01_automatizacion_certificados/       # Eje 1: Emisión Automatizada de Certificados
│   ├── excel_vba/                       # Macros VBA (versiones .bas/.cls y copias en .txt)
│   │   ├── Modulo_Excel_Outlook_VBA.bas
│   │   ├── Modulo_Excel_Outlook_VBA.txt
│   │   ├── Hoja_CERTIALTURAS_Worksheet_Change.cls
│   │   └── Hoja_CERTIALTURAS_Worksheet_Change.txt
│   ├── google_apps_script/              # Script Cloud para Google Workspace (.gs y .txt)
│   │   ├── Certificados.gs
│   │   └── Certificados.txt
│   ├── docs/                            # Documentos de diagnóstico y manual de firmas
│   │   ├── Diagnostico_Planteamiento_Certificados_Alturas.pdf
│   │   └── Guia_Administracion_y_Firmas.md
│   ├── presentaciones/                  # Diapositivas editables en PowerPoint
│   │   └── Diagnostico_Planteamiento_Certificados_Alturas.pptx
│   ├── graficos_y_evidencias/           # Infografías comparativas antes vs. después
│   │   └── Comparativa_Antes_y_Despues_Certificados_Alturas_Final.png
│   └── README.md
│
├── 02_sistema_timbre_arduino/            # Eje 2: Timbre Automatizado y Sirena de Emergencia
│   ├── firmware/                        # Código C++ para Arduino (.ino y copia en .txt)
│   │   ├── sistema_timbre_alarma.ino
│   │   └── sistema_timbre_alarma.txt
│   ├── esquematicos/                    # Diagramas vectoriales y de conexionado
│   │   ├── diagrama_conexion_potencia_y_control.svg
│   │   └── diagrama_conexion_texto.md
│   ├── docs/                            # Plan de acción técnico, lista BOM y SAT
│   │   ├── Plan_de_Accion_Automatizacion_Timbre.pdf
│   │   ├── Lista_de_Materiales_BOM.md
│   │   └── Hoja_de_Ruta_RaspberryPi_SAT.md
│   ├── presentaciones/                  # Diapositivas editables en PowerPoint
│   │   └── Plan_de_Accion_Automatizacion_Timbre.pptx
│   └── README.md
│
├── 03_proyeccion_inalambrica/            # Eje 3: Conectividad y Proyección en Aulas
│   ├── docs/                            # Estudio técnico y optimización
│   │   └── Optimizacion_Proyeccion_Inalambrica.pdf
│   ├── infografias/                     # Infografía oficial para docentes (Miracast Win+K)
│   │   └── Infografia_Proyectores_Windows_K.pdf
│   ├── presentaciones/                  # Diapositivas editables en PowerPoint
│   │   └── Optimizacion_Proyeccion_Inalambrica.pptx
│   └── solicitudes_tecnicas/            # Cotización y cuadro de materiales requeridos
│       └── Solicitud_materiales_conectividad_inalambrica_videobeams.xlsx
│
└── 04_informes_ejecutivos_y_cierre/      # Eje Consolidado: Informes Ejecutivos y Entrega
    ├── Informe_Ejecutivo_Integral_Comfenalco.pdf   # Informe macro de 20 diapositivas (PDF)
    ├── Informe_Ejecutivo_Integral_Comfenalco.pptx  # Informe macro editable (PowerPoint)
    ├── Correo_Entrega_Final_Paz_y_Region.eml       # Mensaje de entrega institucional RFC 822
    └── Vista_Previa_Correo_Cierre.html             # Vista interactiva web del correo de cierre
```

---

## 🚀 Resumen de Impacto Técnico y Operativo

1. **Automatización de Certificados:**
   - Reducción del tiempo de emisión por certificado de **25-30 minutos manuales a solo 4 segundos**.
   - Integración nativa con Microsoft Excel, Outlook y Google Workspace sin costes de licenciamiento.
   - Eliminación de errores de digitación y garantía de trazabilidad mediante IDs únicos de verificación.

2. **Timbre Escolar Autónomo y Sistema de Emergencia:**
   - Cumplimiento estricto de la jornada académica mediante RTC DS3231 de alta precisión y control por optoacoplador.
   - Pulsador de emergencia prioritario con interrupción por hardware (`attachInterrupt`) para evacuación inmediata.
   - Hoja de ruta abierta para integración de audio IP (SAT) sobre Raspberry Pi.

3. **Proyección Inalámbrica en Aulas:**
   - Transición del cableado VGA/HDMI convencional a duplicación de pantalla inalámbrica mediante Wi-Fi Direct (Miracast).
   - Guía docente institucional en PDF simplificada a 3 pasos (`Win + K`).
