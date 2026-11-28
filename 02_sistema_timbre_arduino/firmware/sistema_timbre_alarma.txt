/*
 * =========================================================================================
 * PROYECTO: Sistema de Timbre Automatizado con Paro de Emergencia
 * ENTIDAD: Instituto Técnico Augusto E. Medina - Comfenalco Tolima (Sede Calle 14, Ibagué)
 * CONVENIO: Programa Paz y Región 2026B - Universidad de Ibagué
 * AUTOR: Edgar Felipe Reinoso Batanelo (Ingeniería Electrónica)
 * 
 * DESCRIPCIÓN:
 * Controla un timbre/sirena industrial de 110V/220V CA mediante un módulo relé optoacoplado
 * y un pulsador tipo seta de emergencia industrial (22 mm con retención mecánica y contacto NO).
 * 
 * CARACTERÍSTICAS TÉCNICAS:
 * 1. Temporización no bloqueante basada en millis() (sin pausas delay).
 * 2. Cadencia acústica periódica estandarizada: 1 segundo activo / 1 segundo pausa.
 * 3. Enclavamiento y liberación inmediata: Al pulsar la seta, el sistema queda activo de forma
 *    indefinida permitiendo la evacuación instantánea del funcionario de portería en sismos.
 * 4. Rutina antirrebote (debounce) por software para inmunidad a ruidos eléctricos.
 * =========================================================================================
 */

// Asignación de pines
const int PIN_BOTON = 2; // Entrada digital con resistencia interna pull-up (INPUT_PULLUP)
const int PIN_RELE  = 7; // Salida digital hacia la entrada de control del módulo relé

// Configuración lógica del relé (la mayoría de módulos optoacoplados conmutan en nivel LOW)
const int RELE_ON  = LOW;  // Cierra el contacto normalmente abierto (NO) -> Timbre suena
const int RELE_OFF = HIGH; // Abre el contacto normalmente abierto (NO) -> Timbre en silencio

// Parámetros de cadencia sonora en milisegundos
const unsigned long TIEMPO_ON  = 1000; // 1000 ms (1 segundo activo)
const unsigned long TIEMPO_OFF = 1000; // 1000 ms (1 segundo de pausa)
const unsigned long TIEMPO_ANTIRREBOTE = 50; // 50 ms para filtrado de transitorios

// Variables de estado interno
bool emergenciaActiva = false;
bool estadoTimbre     = false;
unsigned long ultimoCambioTimbre = 0;
unsigned long ultimoReboteBoton  = 0;
int estadoBotonAnterior          = HIGH;

void setup() {
  // Configuración del pin del pulsador con resistencia interna pull-up
  pinMode(PIN_BOTON, INPUT_PULLUP);

  // Configuración del pin de salida hacia el relé
  pinMode(PIN_RELE, OUTPUT);

  // Estado inicial seguro: Relé apagado
  digitalWrite(PIN_RELE, RELE_OFF);

  // Puerto serial para monitoreo y depuración técnica (9600 baudios)
  Serial.begin(9600);
  Serial.println(F("======================================================"));
  Serial.println(F(" Sistema de Alarma y Timbre Automatizado Iniciado     "));
  Serial.println(F(" Instituto Tecnico Comfenalco Tolima - Paz y Region   "));
  Serial.println(F("======================================================"));
}

void loop() {
  // -------------------------------------------------------------------------
  // 1. LECTURA DEL PULSADOR DE EMERGENCIA (TIPO HONGO CON RETENCIÓN)
  // -------------------------------------------------------------------------
  int lecturaActual = digitalRead(PIN_BOTON);

  // Detección de flanco de bajada (transición de HIGH a LOW)
  if (lecturaActual == LOW && estadoBotonAnterior == HIGH) {
    if (millis() - ultimoReboteBoton > TIEMPO_ANTIRREBOTE) {
      ultimoReboteBoton = millis();
      emergenciaActiva = !emergenciaActiva;

      if (emergenciaActiva) {
        Serial.println(F("[ALERTA] Paro de Emergencia Activado -> Iniciando cadencia sonora."));
        estadoTimbre = true;
        digitalWrite(PIN_RELE, RELE_ON);
        ultimoCambioTimbre = millis();
      } else {
        Serial.println(F("[NORMAL] Sistema Restablecido -> Timbre apagado."));
        estadoTimbre = false;
        digitalWrite(PIN_RELE, RELE_OFF);
      }
    }
  }
  estadoBotonAnterior = lecturaActual;

  // -------------------------------------------------------------------------
  // 2. CONTROL PERIÓDICO NO BLOQUEANTE MEDIANTE millis()
  // -------------------------------------------------------------------------
  if (emergenciaActiva) {
    unsigned long tiempoActual = millis();
    unsigned long duracionCiclo = estadoTimbre ? TIEMPO_ON : TIEMPO_OFF;

    if (tiempoActual - ultimoCambioTimbre >= duracionCiclo) {
      ultimoCambioTimbre = tiempoActual;
      estadoTimbre = !estadoTimbre;
      digitalWrite(PIN_RELE, estadoTimbre ? RELE_ON : RELE_OFF);

      // Reporte técnico por telemetría serial
      if (estadoTimbre) {
        Serial.println(F("-> Ciclo: Timbre SONANDO (1s)"));
      } else {
        Serial.println(F("-> Ciclo: Timbre PAUSA (1s)"));
      }
    }
  } else {
    // Si la emergencia no está activa, asegurar que el relé permanezca desconectado
    digitalWrite(PIN_RELE, RELE_OFF);
  }
}
