# language: es
@EP05 @US16 @no-funcional @privacidad
Característica: US16 – Consentimiento y permisos de ubicación
  Como usuario
  Quiero decidir qué permisos de ubicación concedo
  Para controlar mi privacidad

  # Criterios (3.4): aviso de consentimiento antes de usar el GPS; modo limitado sin permiso;
  # cumple la Ley N.° 29733 de Protección de Datos Personales.

  @AT-US16-01 @positivo
  Escenario: Aviso de consentimiento antes del GPS
    Dado que el usuario abre la app por primera vez
    Cuando el usuario accede a una función que usa el GPS
    Entonces el sistema muestra el aviso de consentimiento de ubicación antes de activar el GPS

  @AT-US16-02 @alterno
  Escenario: Sin permiso activa el modo limitado
    Dado que el usuario ha rechazado el permiso de ubicación
    Cuando el usuario abre el mapa de riesgo
    Entonces el sistema muestra el mapa en modo limitado sin su ubicación actual

  @AT-US16-03 @excepcion
  Escenario: Permiso revocado detiene la recolección
    Dado que el usuario ha concedido el permiso de ubicación
    Cuando el usuario revoca el permiso desde los ajustes del dispositivo
    Entonces el sistema deja de recolectar su ubicación
    Y el sistema continúa en modo limitado

  @AT-US16-04 @data-driven
  Esquema del escenario: Comportamiento del mapa según el permiso de ubicación
    Dado que el estado del permiso de ubicación es "<permiso>"
    Cuando el usuario abre el mapa de riesgo
    Entonces el sistema muestra el mapa en modo "<modo>"
    Y el sistema "<ubicación>" la ubicación actual del usuario

    Ejemplos:
      | permiso   | modo     | ubicación    |
      | concedido | completo | utiliza      |
      | denegado  | limitado | no utiliza   |
      | revocado  | limitado | no utiliza   |
