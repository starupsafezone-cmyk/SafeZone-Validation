# language: es
@EP02 @US22
Característica: US22 – Ruta segura según modo de traslado
  Como conductor o peatón
  Quiero ingresar origen y destino y elegir mi modo de traslado (a pie, moto, auto, camión)
  Para recibir la ruta de menor riesgo

  # Criterios (3.4): ruta en menos de 5 s; muestra el nivel de riesgo del trayecto.

  @AT-US22-01 @positivo
  Escenario: Ruta segura se calcula en 5 segundos
    Dado que el usuario ha ingresado “Plaza San Miguel” como origen y “Parque Kennedy” como destino
    Y el usuario ha elegido el modo de traslado “Auto”
    Cuando el usuario toca “Buscar ruta segura”
    Entonces el sistema muestra la ruta de menor riesgo en menos de 5 segundos
    Y el sistema muestra el nivel de riesgo del trayecto

  @AT-US22-02 @alterno
  Escenario: Cambio de modo recalcula la ruta
    Dado que el sistema muestra la ruta segura para el modo “Auto”
    Cuando el usuario cambia el modo de traslado a “A pie”
    Entonces el sistema recalcula y muestra la ruta de menor riesgo para ese modo

  @AT-US22-03 @excepcion
  Escenario: Destino vacío bloquea la búsqueda
    Dado que el usuario ha ingresado solo el origen
    Cuando el usuario toca “Buscar ruta segura”
    Entonces el sistema muestra el mensaje “Ingresa un destino”
    Y el sistema no calcula la ruta

  @AT-US22-04 @data-driven
  Esquema del escenario: Ruta segura para cada modo de traslado
    Dado que el usuario ha ingresado "<origen>" como origen y "<destino>" como destino
    Y el usuario ha elegido el modo de traslado "<modo>"
    Cuando el usuario toca “Buscar ruta segura”
    Entonces el sistema muestra la ruta de menor riesgo para el modo "<modo>" en menos de 5 segundos
    Y el sistema muestra el nivel de riesgo del trayecto

    Ejemplos:
      | origen          | destino        | modo   |
      | Plaza San Miguel | Parque Kennedy | A pie  |
      | Plaza San Miguel | Parque Kennedy | Moto   |
      | Plaza San Miguel | Parque Kennedy | Auto   |
      | Plaza San Miguel | Parque Kennedy | Camión |
