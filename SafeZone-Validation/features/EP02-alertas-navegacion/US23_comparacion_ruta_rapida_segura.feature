# language: es
@EP02 @US23
Característica: US23 – Comparación entre ruta rápida y ruta segura
  Como conductor
  Quiero comparar la ruta rápida con la segura
  Para decidir cuánto tiempo extra acepto

  # Criterios (3.4): muestra minutos adicionales y riesgo evitado.

  @AT-US23-01 @positivo
  Escenario: Comparación muestra el riesgo evitado
    Dado que el sistema ha calculado la ruta rápida y la ruta segura para un mismo destino:
      | ruta   | duración (min) | nivel de riesgo |
      | rápida | 18             | alto            |
      | segura | 24             | bajo            |
    Cuando el conductor abre la comparación de rutas
    Entonces el sistema muestra los minutos adicionales de la ruta segura
    Y el sistema muestra el riesgo evitado frente a la ruta rápida

  @AT-US23-02 @alterno
  Escenario: Conductor elige la ruta segura
    Dado que el sistema muestra la comparación de rutas
    Cuando el conductor selecciona la ruta segura
    Entonces el sistema inicia la navegación por la ruta segura

  @AT-US23-03 @excepcion
  Escenario: Rutas coincidentes muestran aviso
    Dado que la ruta rápida y la ruta segura coinciden
    Cuando el conductor abre la comparación de rutas
    Entonces el sistema muestra el mensaje “La ruta más rápida también es la más segura”

  @AT-US23-04 @data-driven
  Esquema del escenario: Minutos adicionales de la ruta segura
    Dado que la ruta rápida dura "<rápida>" minutos y la ruta segura dura "<segura>" minutos
    Cuando el conductor abre la comparación de rutas
    Entonces el sistema muestra "<adicionales>" minutos adicionales para la ruta segura

    Ejemplos:
      | rápida | segura | adicionales |
      | 18     | 24     | 6           |
      | 30     | 35     | 5           |
      | 25     | 40     | 15          |
