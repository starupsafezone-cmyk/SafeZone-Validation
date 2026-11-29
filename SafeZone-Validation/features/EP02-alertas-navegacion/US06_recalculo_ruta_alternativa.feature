# language: es
@EP02 @US06
Característica: US06 – Recálculo automático de ruta alternativa
  Como conductor de transporte urbano
  Quiero que el sistema recalcule automáticamente una ruta alternativa segura ante un peligro inminente
  Para retomar el trayecto con tranquilidad

  # Criterios (3.4): nueva ruta propuesta si aparece un incidente en el trayecto.

  @AT-US06-01 @positivo
  Escenario: Incidente propone ruta alternativa
    Dado que el conductor tiene una ruta en curso
    Cuando el sistema detecta un incidente de riesgo alto en el trayecto
    Entonces el sistema propone una ruta alternativa más segura
    Y el sistema muestra un aviso en pantalla para confirmar el desvío

  @AT-US06-02 @alterno
  Escenario: Conductor acepta la ruta alternativa
    Dado que el sistema muestra una ruta alternativa propuesta
    Cuando el conductor acepta el desvío
    Entonces el sistema reemplaza la ruta actual por la alternativa
    Y el sistema continúa la navegación

  @AT-US06-03 @excepcion
  Escenario: Sin alternativa mantiene la ruta
    Dado que no existe una ruta alternativa disponible
    Cuando el sistema detecta un incidente de riesgo alto en el trayecto
    Entonces el sistema mantiene la ruta actual
    Y el sistema muestra el aviso “No hay ruta alternativa disponible”

  @AT-US06-04 @data-driven
  Esquema del escenario: Respuesta del sistema según la disponibilidad de ruta alternativa
    Dado que el conductor tiene una ruta en curso
    Y "<disponibilidad>" una ruta alternativa
    Cuando el sistema detecta un incidente de riesgo alto en el trayecto
    Entonces el sistema "<respuesta>"

    Ejemplos:
      | disponibilidad | respuesta                                                                  |
      | existe         | propone la ruta alternativa y pide confirmar el desvío                     |
      | no existe      | mantiene la ruta actual y muestra “No hay ruta alternativa disponible”     |
