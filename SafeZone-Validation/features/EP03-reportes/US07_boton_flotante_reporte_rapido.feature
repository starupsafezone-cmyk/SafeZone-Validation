# language: es
@EP03 @US07 @wireframes
Característica: US07 – Botón flotante de reporte rápido
  Como conductor de transporte urbano
  Quiero un botón flotante de un solo toque para reportar un incidente
  Para avisar sin distraerme del volante

  # Criterios (3.4): reporte en máximo 3 toques; botón visible sobre el mapa.
  # Wireframes: US07 · Pantalla 1 (Botón flotante), 2 (Elegir tipo), 3 (Confirmar y enviar), 4 (Reporte registrado).

  @AT-US07-01 @positivo
  Escenario: Reporte rápido en tres toques
    Dado que el conductor visualiza el mapa de riesgo con el botón flotante “Reportar”
    Cuando el conductor pulsa “Reportar”, elige el tipo de incidente y pulsa “Enviar reporte”
    Entonces el sistema registra el incidente con ubicación y hora automáticas en máximo 3 toques
    Y el sistema muestra la confirmación “Reporte enviado”

  @AT-US07-02 @alterno
  Escenario: Cancelación cierra sin enviar
    Dado que el conductor ha abierto la hoja “¿Qué ocurrió?” o “Confirmar reporte”
    Cuando el conductor pulsa “Cancelar”
    Entonces el sistema cierra la hoja sin registrar el reporte
    Y el sistema mantiene al conductor en el mapa

  @AT-US07-03 @excepcion
  Escenario: Sin conexión muestra aviso
    Dado que el dispositivo del conductor no tiene conexión a internet
    Cuando el conductor intenta enviar un reporte rápido
    Entonces el sistema muestra el mensaje “Sin conexión para enviar el reporte”
    Y el sistema conserva los datos seleccionados

  @AT-US07-04 @positivo @data-driven
  Esquema del escenario: Reporte por tipo de incidente
    Dado que el conductor ha pulsado “Reportar” (toque 1)
    Cuando el conductor elige el tipo "<tipo>" (toque 2) y pulsa “Enviar reporte” (toque 3)
    Entonces la pantalla “Confirmar reporte” muestra los siguientes datos:
      | campo     | valor                     |
      | Tipo      | <tipo>                    |
      | Ubicación | Ubicación actual (automática) |
      | Hora      | Ahora (automática)        |
    Y el sistema muestra la confirmación “Reporte enviado”

    Ejemplos:
      | tipo                  |
      | Robo                  |
      | Pérdida de mercadería |
      | Retraso               |
