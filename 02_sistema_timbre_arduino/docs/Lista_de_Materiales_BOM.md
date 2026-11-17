# Lista de Materiales (Bill of Materials - BOM)

## Proyecto: Sistema de Timbre y Alarma Automatizado con Paro de Emergencia

| Ítem | Componente | Cantidad | Especificaciones Técnicas Recomendadas | Función en el Sistema |
| :---: | :--- | :---: | :--- | :--- |
| **1** | **Microcontrolador** | 1 | Arduino Uno R3, Nano V3 o compatible (ATmega328P, 16 MHz, 5V) | Control de temporización no bloqueante, lectura de pulsadores y activación del relé. |
| **2** | **Pulsador de Emergencia** | 1 | Seta industrial de 22 mm con retención mecánica y giro para desenclavar (bloque de contacto normalmente abierto - NO). | Disparador físico manual de alta velocidad. Con 1 golpe enclava la alarma permanentemente. |
| **3** | **Módulo Relé** | 1 | 1 Canal, bobina 5V DC con optoacoplador integrado (capacidad de conmutación 10A 250VAC / 10A 30VDC). | Conmuta la fase de la red de 110V CA aislando eléctricamente el circuito digital de 5V. |
| **4** | **Emisor Acústico** | 1 | Timbre electromecánico industrial o campana tipo campana escolar (110V CA). | Genera la señal acústica audible en toda la infraestructura de la sede. |
| **5** | **Fuente de Alimentación** | 1 | Adaptador AC/DC 9V o 12V 1A (conector Jack) o cargador USB 5V 1A. | Alimenta la placa Arduino y la bobina del relé de forma continua 24/7. |
| **6** | **Gabinete Protector** | 1 | Caja plástica estanca para electrónica con protección IP65 (aprox. 150x110x70 mm) con prensaestopas. | Aísla los empalmes de alta tensión (110V CA), protegiendo al personal y evitando humedad. |
| **7** | **Cableado de Potencia** | 3 m | Cable duplex o monopolar de cobre estañado calibre 16 o 18 AWG. | Conducción segura de corriente de red hacia el relé y el timbre. |
| **8** | **Cableado de Control** | 5 unid. | Cables jumpers tipo Dupont (macho-macho y hembra-macho) calibre 24 AWG. | Conexión de señales de 5V, GND, pin D7 y pin D2. |
