# Diagrama de Conexiones Eléctricas y Lógicas

## 1. Esquema ASCII de Cableado Completo

```
========================================================================================
                          CIRCUITO DE POTENCIA (RED 110V/220V CA)
========================================================================================

   [Línea / Fase CA 110V] ----------------------------> [COM  - Bornera Relé]
                                                         [NO   - Bornera Relé]
                                                                |
                                                                v
                                                        [Línea 1 - Timbre / Sirena]
                                                        
   [Neutro CA] -----------------------------------------> [Línea 2 - Timbre / Sirena]


========================================================================================
                          CIRCUITO DE CONTROL Y DISPARO (5V DC)
========================================================================================

        +-----------------------+                    +-------------------------+
        |      ARDUINO          |                    |    MÓDULO RELÉ (1 CH)   |
        |   (Uno / Nano)        |                    |   (Optoacoplado 5V)     |
        |                       |                    |                         |
        |       [5V Pin]  ------+--------------------> [VCC]                   |
        |       [GND Pin] ------+---+----------------> [GND]                   |
        |       [D7 Pin]  ---------------------------> [IN]                    |
        |                       |   |                +-------------------------+
        |                       |   |
        |       [D2 Pin]  ------+---|----------------> [Terminal 13 (NO) - Seta]
        |                       |   |
        |                       |   +----------------> [Terminal 14 (NO) - Seta]
        +-----------------------+                    +-------------------------+
                                                     |  PULSADOR DE EMERGENCIA |
                                                     | (Seta 22 mm con Retenc.)|
                                                     +-------------------------+
```

---

## 2. Mapeo Pin a Pin de Componentes

| Dispositivo Origen | Pin / Terminal Origen | Dispositivo Destino | Pin / Terminal Destino | Función Eléctrica |
| :--- | :--- | :--- | :--- | :--- |
| **Arduino** | `5V` | **Módulo Relé** | `VCC` | Alimentación de bobina y lógica del optoacoplador. |
| **Arduino** | `GND` | **Módulo Relé** | `GND` | Referencia común de masa digital (0V). |
| **Arduino** | `Pin D7` | **Módulo Relé** | `IN` | Señal lógica de activación (LOW = Conduce / HIGH = Bloquea). |
| **Arduino** | `Pin D2` | **Pulsador Seta** | Terminal `13` (NO) | Lectura digital con resistencia interna pull-up (`INPUT_PULLUP`). |
| **Arduino** | `GND` | **Pulsador Seta** | Terminal `14` (NO) | Cierra el circuito a tierra al pulsar la seta mecánica. |
| **Red 110V CA** | Fase (L) | **Módulo Relé** | Bornera `COM` | Entrada de alta tensión de red. |
| **Módulo Relé** | Bornera `NO` | **Timbre / Sirena** | Fase de Timbre | Conmutación segura de carga solo cuando se activa la alarma. |
| **Red 110V CA** | Neutro (N) | **Timbre / Sirena** | Neutro de Timbre | Retorno directo del circuito de potencia. |

---

## 3. Consideraciones Críticas de Seguridad Eléctrica

1. **Aislamiento Galvánico:** El optoacoplador integrado en el módulo de relé aísla físicamente los 5V del microcontrolador de la red eléctrica de 110V/220V CA mediante fototransistores, protegiendo al operador de cualquier choque eléctrico.
2. **Gabinete Protector:** Todo el conjunto (Arduino, relé y borneras de 110V CA) debe alojarse dentro de una caja plástica estanca con certificación IP65 o superior, con prensaestopas para la entrada de cables.
3. **Calibre de Cable:** Utilizar cable de cobre calibre 16 o 18 AWG para el circuito de potencia (110V CA) y cable flexible tipo Dupont calibre 24 o 26 AWG para las señales de control de 5V.
