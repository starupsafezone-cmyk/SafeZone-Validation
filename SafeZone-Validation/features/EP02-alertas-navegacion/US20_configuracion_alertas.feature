# language: es
@EP02 @US20
Característica: US20 – Configuración de alertas
  Como usuario
  Quiero configurar mis alertas
  Para recibir solo las que me sirven

  # Criterios (3.4): elegir tipo, horario y zonas; activar y desactivar.

  @AT-US20-01 @positivo
  Escenario: Configuración de alertas se guarda
    Dado que el usuario ha abierto la pantalla “Configuración de alertas”
    Cuando el usuario guarda la siguiente configuración:
      | tipo | hora de inicio | hora de fin | zona       |
      | Robo | 18:00          | 23:00       | Miraflores |
    Entonces el sistema guarda la configuración
    Y el sistema envía solo las alertas que cumplen esa configuración

  @AT-US20-02 @alterno
  Escenario: Alertas se desactivan
    Dado que el usuario tiene alertas configuradas y activas
    Cuando el usuario desactiva las alertas
    Entonces el sistema deja de enviar notificaciones de alerta

  @AT-US20-03 @excepcion
  Escenario: Horario inválido bloquea el guardado
    Dado que el usuario configura un horario de alertas
    Cuando el usuario ingresa una hora de fin anterior a la hora de inicio
    Entonces el sistema muestra el mensaje “La hora de fin debe ser posterior a la de inicio”
    Y el sistema no guarda la configuración

  @AT-US20-04 @data-driven
  Esquema del escenario: Validación del horario de alertas
    Dado que el usuario configura un horario de alertas
    Cuando el usuario ingresa la hora de inicio "<inicio>" y la hora de fin "<fin>"
    Entonces el sistema "<resultado>"

    Ejemplos:
      | inicio | fin   | resultado                                                                   |
      | 18:00  | 23:00 | guarda la configuración                                                     |
      | 06:00  | 22:00 | guarda la configuración                                                     |
      | 23:00  | 18:00 | muestra “La hora de fin debe ser posterior a la de inicio” y no guarda      |
      | 20:00  | 19:59 | muestra “La hora de fin debe ser posterior a la de inicio” y no guarda      |
