# language: es
Característica: Botón flotante de reporte rápido
  Como conductor de transporte urbano
  Quiero un botón flotante de un solo toque para reportar un incidente
  Para avisar sin distraerme del volante

  Escenario: AT-US07-01 Reporte rápido en tres toques
    Dado que el conductor visualiza el mapa de riesgo con el botón flotante "Reportar"
    Cuando el conductor pulsa "Reportar", elige el tipo de incidente y pulsa "Enviar reporte"
    Entonces el sistema registra el incidente con ubicación y hora automáticas en máximo 3 toques
    Y muestra la confirmación "Reporte enviado"

  Escenario: AT-US07-02 Cancelación cierra sin enviar
    Dado que el conductor ha abierto la hoja "¿Qué ocurrió?" o "Confirmar reporte"
    Cuando el conductor pulsa "Cancelar"
    Entonces el sistema cierra la hoja sin registrar el reporte
    Y mantiene al conductor en el mapa

  Escenario: AT-US07-03 Sin conexión muestra aviso
    Dado que el dispositivo del conductor no tiene conexión a internet
    Cuando el conductor intenta enviar un reporte rápido
    Entonces el sistema muestra el mensaje "Sin conexión para enviar el reporte"
    Y conserva los datos seleccionados