# language: es
@EP01 @US18
Característica: US18 – Predicción de riesgo para las próximas horas
  Como repartidor
  Quiero ver el riesgo estimado de las próximas horas
  Para decidir cuándo salir

  # Criterios (3.4): muestra el nivel de confianza de la predicción; se basa en el histórico de la zona.

  @AT-US18-01 @positivo
  Escenario: Predicción muestra nivel de confianza
    Dado que el repartidor ha seleccionado una zona con histórico de incidentes
    Cuando el repartidor consulta la predicción de las próximas horas
    Entonces el sistema muestra el nivel de riesgo estimado por franja horaria:
      | franja        | riesgo estimado | nivel de confianza |
      | 18:00 - 19:00 | medio           | alto               |
      | 19:00 - 20:00 | alto            | alto               |
      | 20:00 - 21:00 | alto            | medio              |
    Y el sistema muestra el nivel de confianza de la predicción

  @AT-US18-02 @alterno
  Escenario: Predicción cambia al elegir otra zona
    Dado que el sistema muestra la predicción del distrito de Surco
    Cuando el repartidor selecciona el distrito de Villa El Salvador
    Entonces el sistema muestra la predicción de Villa El Salvador basada en su histórico

  @AT-US18-03 @excepcion
  Escenario: Histórico insuficiente indica baja confianza
    Dado que la zona seleccionada tiene un histórico de incidentes insuficiente
    Cuando el repartidor consulta la predicción de esa zona
    Entonces el sistema muestra la predicción con nivel de confianza “bajo”
    Y el sistema muestra el aviso “Predicción basada en pocos datos”

  @AT-US18-04 @alterno @data-driven
  Esquema del escenario: Predicción por distrito
    Dado que el repartidor consulta la predicción de las próximas horas
    Cuando el repartidor selecciona el distrito "<distrito>" con histórico "<histórico>"
    Entonces el sistema muestra la predicción con nivel de confianza "<confianza>"

    Ejemplos:
      | distrito          | histórico    | confianza |
      | Surco             | amplio       | alto      |
      | Villa El Salvador | moderado     | medio     |
      | Barranco          | insuficiente | bajo      |
