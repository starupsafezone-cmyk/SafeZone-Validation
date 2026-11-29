# language: es
@EP02 @US21
Característica: US21 – Alertas en tiempo real para usuarios premium
  Como usuario premium
  Quiero alertas en tiempo real
  Para reaccionar a incidentes recientes

  # Criterios (3.4): retraso máximo de 5 s; disponible solo en premium.

  @AT-US21-01 @positivo
  Escenario: Alerta en tiempo real llega en 5 segundos
    Dado que el usuario premium tiene las alertas en tiempo real activadas
    Cuando otro usuario registra un incidente cerca de su zona
    Entonces el sistema envía la alerta al usuario premium con un retraso máximo de 5 segundos

  @AT-US21-02 @alterno
  Escenario: Alerta indica el detalle del incidente
    Dado que el usuario premium ha recibido una alerta en tiempo real
    Cuando el usuario abre la alerta
    Entonces el sistema muestra el tipo, la ubicación y la hora del incidente

  @AT-US21-03 @excepcion
  Escenario: Plan gratuito no accede a la función
    Dado que el usuario tiene el plan gratuito
    Cuando el usuario intenta activar las alertas en tiempo real
    Entonces el sistema muestra la pantalla comparativa de planes
    Y el sistema no activa la función

  @AT-US21-04 @limite @data-driven
  Esquema del escenario: Umbral de retraso de la alerta
    Dado que el usuario premium tiene las alertas en tiempo real activadas
    Cuando la alerta llega con un retraso de "<retraso>" segundos
    Entonces la prueba "<resultado>" el criterio de retraso máximo de 5 segundos

    Ejemplos:
      | retraso | resultado |
      | 1       | cumple    |
      | 5       | cumple    |
      | 6       | no cumple |
      | 10      | no cumple |

  @AT-US21-05 @data-driven
  Esquema del escenario: Acceso a alertas en tiempo real según el plan
    Dado que el usuario tiene el plan "<plan>"
    Cuando el usuario intenta activar las alertas en tiempo real
    Entonces el sistema "<resultado>"

    Ejemplos:
      | plan     | resultado                                                  |
      | premium  | activa las alertas en tiempo real                          |
      | gratuito | muestra la pantalla comparativa de planes y no las activa  |
