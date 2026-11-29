# language: es
@EP02 @US04
Característica: US04 – Alertas de voz preventivas en ruta
  Como conductor de transporte urbano
  Quiero recibir notificaciones de voz y vibración en segundo plano al aproximarme a un punto de riesgo
  Para reaccionar sin distraerme del volante

  # Criterios (3.4): alerta con nivel de gravedad; consumo de batería de seguimiento menor al 5 % por hora.

  @AT-US04-01 @positivo
  Escenario: Alerta de voz antes de un punto de riesgo
    Dado que el conductor tiene una ruta en curso con el seguimiento activo
    Cuando el vehículo se aproxima a un punto de riesgo
    Entonces el sistema emite una alerta de voz y una vibración
    Y el sistema indica el nivel de gravedad del punto de riesgo

  @AT-US04-02 @alterno
  Escenario: Alerta funciona en segundo plano
    Dado que la app del conductor se ejecuta en segundo plano con el seguimiento activo
    Cuando el vehículo se aproxima a un punto de riesgo
    Entonces el sistema emite la alerta sin abrir la pantalla de la app

  @AT-US04-03 @excepcion
  Escenario: Voz silenciada emite solo vibración
    Dado que el conductor ha silenciado las alertas de voz
    Cuando el vehículo se aproxima a un punto de riesgo
    Entonces el sistema emite únicamente la vibración

  @AT-US04-04 @limite
  Escenario: Seguimiento consume poca batería
    Dado que el seguimiento en segundo plano ha permanecido activo durante una hora
    Cuando se cumple esa hora de seguimiento
    Entonces el consumo de batería atribuido a la app es menor al 5 %

  @AT-US04-05 @data-driven
  Esquema del escenario: Gravedad indicada en la alerta
    Dado que el conductor tiene una ruta en curso con el seguimiento activo
    Cuando el vehículo se aproxima a un punto de riesgo de gravedad "<gravedad>"
    Entonces la alerta de voz indica que el riesgo es "<gravedad>"

    Ejemplos:
      | gravedad |
      | baja     |
      | media    |
      | alta     |

  @AT-US04-06 @limite @data-driven
  Esquema del escenario: Umbral de consumo de batería por hora
    Dado que el seguimiento en segundo plano ha permanecido activo durante una hora
    Cuando el consumo de batería medido es de "<consumo>" %
    Entonces la prueba "<resultado>" el criterio de menos de 5 %

    Ejemplos:
      | consumo | resultado |
      | 3       | cumple    |
      | 4.9     | cumple    |
      | 5       | no cumple |
      | 6       | no cumple |
