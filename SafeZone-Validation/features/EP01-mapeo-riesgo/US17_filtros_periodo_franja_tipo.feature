# language: es
@EP01 @US17
Característica: US17 – Filtros por periodo, franja horaria y tipo de incidente
  Como conductor o peatón
  Quiero filtrar el mapa por periodo, franja horaria y tipo de incidente
  Para ver solo el riesgo que me importa

  # Criterios (3.4): periodos diario, semanal y mensual; tipos robo, pérdida de mercadería y retraso;
  # actualización en menos de 3 s.

  @AT-US17-01 @positivo
  Escenario: Filtro por periodo actualiza el mapa
    Dado que el usuario visualiza el mapa de riesgo con el periodo “Diario”
    Cuando el usuario selecciona el periodo “Semanal”
    Entonces el sistema actualiza el mapa con los incidentes de la última semana
    Y el sistema completa la actualización en menos de 3 segundos

  @AT-US17-02 @alterno
  Escenario: Filtro por tipo muestra solo ese incidente
    Dado que el usuario visualiza el mapa de riesgo
    Cuando el usuario selecciona el tipo de incidente “Robo”
    Entonces el sistema muestra únicamente el riesgo asociado a incidentes de robo

  @AT-US17-03 @excepcion
  Escenario: Filtros sin resultados muestran aviso
    Dado que no existen incidentes de tipo “Retraso” en el periodo “Mensual” para la zona visualizada
    Cuando el usuario aplica esa combinación de filtros
    Entonces el sistema muestra el mensaje “No hay incidentes para los filtros seleccionados”
    Y el sistema ofrece la opción “Restablecer filtros”

  @AT-US17-04 @alterno @data-driven
  Esquema del escenario: Combinaciones de periodo y tipo de incidente
    Dado que el usuario visualiza el mapa de riesgo de la zona "Surco"
    Cuando el usuario aplica el periodo "<periodo>" y el tipo de incidente "<tipo>"
    Entonces el sistema muestra los incidentes de tipo "<tipo>" de "<alcance>"
    Y el sistema completa la actualización en menos de 3 segundos

    Ejemplos:
      | periodo | tipo                  | alcance            |
      | Diario  | Robo                  | las últimas 24 horas |
      | Semanal | Pérdida de mercadería | la última semana   |
      | Mensual | Retraso               | el último mes      |
