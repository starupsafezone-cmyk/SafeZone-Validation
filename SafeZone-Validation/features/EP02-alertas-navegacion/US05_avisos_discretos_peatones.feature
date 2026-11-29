# language: es
@EP02 @US05
Característica: US05 – Avisos discretos para peatones
  Como peatón
  Quiero recibir avisos breves y discretos al acercarme a tramos desolados o peligrosos
  Para desviarme con anticipación durante mi recorrido

  # Criterios (3.4): aviso breve con vibración o notificación silenciosa.

  @AT-US05-01 @positivo
  Escenario: Aviso breve al acercarse a tramo peligroso
    Dado que el peatón tiene un recorrido en curso
    Cuando el peatón se acerca a un tramo desolado o peligroso
    Entonces el sistema muestra un aviso breve
    Y el sistema emite una vibración corta

  @AT-US05-02 @alterno
  Escenario: Aviso sin sonido en modo silencio
    Dado que el teléfono del peatón está en modo silencio
    Cuando el peatón se acerca a un tramo peligroso
    Entonces el sistema muestra una notificación silenciosa sin sonido

  @AT-US05-03 @excepcion
  Escenario: Sin permiso de ubicación no hay avisos
    Dado que el peatón ha denegado el permiso de ubicación
    Cuando el peatón inicia un recorrido
    Entonces el sistema no emite avisos de proximidad
    Y el sistema solicita habilitar el permiso de ubicación

  @AT-US05-04 @data-driven
  Esquema del escenario: Tipo de aviso según el modo del teléfono
    Dado que el peatón tiene un recorrido en curso
    Y el teléfono del peatón está en modo "<modo>"
    Cuando el peatón se acerca a un tramo desolado o peligroso
    Entonces el sistema emite "<aviso>"

    Ejemplos:
      | modo      | aviso                                         |
      | normal    | un aviso breve y una vibración corta          |
      | vibración | un aviso breve y una vibración corta          |
      | silencio  | una notificación silenciosa sin sonido        |
