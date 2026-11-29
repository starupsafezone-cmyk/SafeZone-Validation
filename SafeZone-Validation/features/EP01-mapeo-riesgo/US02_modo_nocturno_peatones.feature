# language: es
@EP01 @US02
Característica: US02 – Modo nocturno para peatones
  Como peatón
  Quiero activar un modo nocturno que muestre el riesgo de las calles por franja nocturna
  Para elegir caminos seguros al retornar a casa o desplazarme de noche

  # Criterios (3.4): franja nocturna predefinida (22:00 a 05:00); reutiliza los filtros de US17.

  @AT-US02-01 @positivo
  Escenario: Modo nocturno muestra riesgo de la franja nocturna
    Dado que el peatón visualiza el mapa de riesgo en modo diurno
    Cuando el peatón activa el modo nocturno
    Entonces el sistema muestra el riesgo de las calles en la franja nocturna predefinida (22:00 a 05:00)
    Y el sistema aplica una interfaz oscura de alto contraste

  @AT-US02-02 @alterno
  Escenario: Modo nocturno se activa automáticamente
    Dado que el peatón ha habilitado la activación automática del modo nocturno
    Cuando la hora del dispositivo llega a las 22:00
    Entonces el sistema activa el modo nocturno

  @AT-US02-03 @excepcion
  Escenario: Franja nocturna sin incidentes muestra aviso
    Dado que la zona consultada no tiene incidentes registrados en la franja nocturna
    Cuando el peatón activa el modo nocturno en esa zona
    Entonces el sistema muestra el mensaje “Sin incidentes nocturnos registrados en esta zona”

  @AT-US02-04 @limite @data-driven
  Esquema del escenario: Activación automática según la hora del dispositivo
    Dado que el peatón ha habilitado la activación automática del modo nocturno
    Cuando la hora del dispositivo es "<hora>"
    Entonces el modo nocturno queda "<estado>"

    Ejemplos:
      | hora  | estado       |
      | 21:59 | desactivado  |
      | 22:00 | activado     |
      | 00:00 | activado     |
      | 04:59 | activado     |
