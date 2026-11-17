# Hoja de Ruta para Relevo Institucional: Sistema de Alerta Temprana (SAT)

## Convenio Paz y Región 2026B - Universidad de Ibagué / Comfenalco Tolima

Este documento establece los lineamientos técnicos y de gestión para que el próximo estudiante practicante de **Ingeniería Electrónica** dé continuidad al proyecto, escalando el timbre desde un prototipo con pulsador local hacia un **Sistema de Alerta Temprana (SAT) Inteligente en Red**.

---

## 1. Misión del Próximo Practicante

1. **Integración de Raspberry Pi (Modelo 3B+ / 4B):**
   * Configurar la Raspberry Pi como controlador maestro y servidor de red local en la sede.
   * Conectar la Raspberry Pi al Arduino mediante comunicación Serial UART (USB) o bus I2C, donde la Raspberry Pi envía comandos lógicos y el Arduino mantiene la conmutación física del relé.

2. **Descentralización de Activación (Pulsadores Virtuales):**
   * Desarrollar un backend ligero (Python Flask / FastAPI o Node.js) con interfaz web segura y responsive.
   * Habilitar botones virtuales de alerta accesibles desde las computadoras de coordinaciones, salas de profesores y laboratorios bajo autenticación de usuario.

3. **Automatización Predictiva (Enlace con Red Sismológica):**
   * Configurar un demonio (servicio en segundo plano) que consuma endpoints de APIs de alertas sísmicas (Servicio Geológico Colombiano - SGC, USGS o acelerómetros IoT locales).
   * Disparo automático desatendido ante movimientos telúricos de magnitud superior al umbral configurado.

---

## 2. Arquitectura de Alta Disponibilidad (*Fail-Safe*)

El sistema debe operar bajo una arquitectura en **dos capas obligatorias**:
* **Capa 1 (Digital / Red - Raspberry Pi):** Manejo de interfaz web, horarios escolares automáticos y conexiones en la nube.
* **Capa 2 (Física / Respaldo Autónomo - Arduino + Seta 22 mm):** Permanece cableada directamente como circuito electromecánico independiente. **Si la red institucional se cae, la Raspberry Pi se congela o no hay internet, el botón tipo hongo de la portería SIEMPRE accionará el timbre mecánicamente sin depender del software.**

---

## 3. Requerimiento Impostergable para el Área de TI

> [!CRITICAL]
> **Lección Aprendida del Diagnóstico de Videobeams:**
> En los videobeams se comprobó que la red WiFi corporativa (Sophos Central) rota contraseñas semanalmente y exige autenticación por portal cautivo. Un dispositivo embebido desatendido (como una Raspberry Pi) pierde conexión automáticamente cuando las credenciales expiran, resultando inadmisible para un sistema de seguridad y vida humana.

### Solicitud Formal a la Dirección de TI de Comfenalco Tolima:
* **Opción A (Recomendada): Punto Cableado Ethernet (RJ45):**
  Instalar una toma directa de red cableada hasta el gabinete del sistema de alarma. Brinda estabilidad 100%, inmunidad a caídas de WiFi y latencia cero.
* **Opción B: Excepción de Autenticación / Whitelist en Sophos:**
  En caso de conectividad inalámbrica, autorizar una IP estática y excepción de filtrado por dirección MAC sin caducidad de contraseña.
