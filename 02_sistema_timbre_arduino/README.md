# Sistema de Timbre y Alarma Automatizado con Paro de Emergencia

Módulo de hardware y firmware para la señalización acústica automatizada y mitigación de riesgo humano en emergencias en el Instituto Técnico Augusto E. Medina (Comfenalco Tolima - Sede Calle 14, Ibagué).

---

## 🎯 Objetivo y Justificación en SST

Actualmente, ante un sismo o contingencia de evacuación, la persona en portería debe permanecer presionando el timbre manual para avisar a toda la sede, arriesgando su vida ante caída de mampostería o colapso estructural al perder su propia ventana de evacuación. 

Este desarrollo resuelve este problema:
1. **Un solo golpe a la seta de 22 mm activa y enclava la alarma.**
2. **El microcontrolador asume la cadencia sonora indefinida (1 s sonido / 1 s pausa).**
3. **El funcionario queda libre de inmediato para evacuar a zona segura.**

---

## 📂 Contenido del Directorio

* [`firmware/sistema_timbre_alarma.ino`](firmware/sistema_timbre_alarma.ino): Código fuente en C++ para Arduino con arquitectura no bloqueante `millis()`, lectura con `INPUT_PULLUP` y filtro antirrebote.
* [`esquematicos/diagrama_conexion_texto.md`](esquematicos/diagrama_conexion_texto.md): Esquema eléctrico ASCII, mapeo pin a pin y consideraciones de seguridad en alta tensión.
* [`esquematicos/diagrama_conexion_potencia_y_control.svg`](esquematicos/diagrama_conexion_potencia_y_control.svg): Diagrama vectorial a color del cableado completo.
* [`docs/Lista_de_Materiales_BOM.md`](docs/Lista_de_Materiales_BOM.md): Especificaciones de los componentes recomendados.
* [`docs/Hoja_de_Ruta_RaspberryPi_SAT.md`](docs/Hoja_de_Ruta_RaspberryPi_SAT.md): Especificación técnica para que el próximo practicante integre Raspberry Pi y la solicitud de conexión Ethernet para TI.
