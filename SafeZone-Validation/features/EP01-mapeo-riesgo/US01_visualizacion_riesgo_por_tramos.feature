# language: es
@EP01 @US01
Característica: US01 – Visualización de riesgo por tramos
  Como conductor de transporte urbano
  Quiero visualizar en el mapa los tramos y zonas con mayor índice de riesgo (IRR) marcados por colores antes de salir
  Para planificar una ruta que evite asaltos

  # Criterios (3.4): el mapa carga en menos de 3 s; riesgo en niveles bajo, medio y alto.
  # Wireframes: US01 · Pantalla 1 (Cargando mapa de riesgo) y Pantalla 2 (Mapa de calor de riesgo).

  @AT-US01-01 @positivo
  Escenario: Mapa muestra tramos por nivel de riesgo
    Dado que el conductor de transporte urbano tiene la app abierta con conexión a internet
    Y el sistema tiene los siguientes tramos de prueba:
      | tramo                     | IRR | nivel de riesgo |
      | Av. Principal · Cuadra 4  | 8.7 | alto            |
      | Av. Central · Cuadra 2    | 5.1 | medio           |
      | Jr. Los Olivos · Cuadra 1 | 1.9 | bajo            |
    Cuando el conductor abre la pantalla “Mapa de riesgo”
    Entonces el sistema muestra el mapa con los tramos coloreados según su nivel de riesgo (bajo, medio o alto)
    Y el sistema carga el mapa en menos de 3 segundos

  @AT-US01-02 @alterno
  Escenario: Tramo muestra su detalle de riesgo
    Dado que el sistema muestra el mapa con los tramos coloreados
    Cuando el conductor toca un tramo marcado en rojo
    Entonces el sistema muestra el IRR del tramo
    Y el sistema muestra el nivel de riesgo “alto” del tramo

  @AT-US01-03 @excepcion
  Escenario: Zona sin incidentes muestra aviso
    Dado que la zona consultada no tiene incidentes registrados
    Cuando el conductor abre el mapa en esa zona
    Entonces el sistema muestra el mensaje “Sin datos de riesgo para esta zona”

  @AT-US01-04 @alterno @data-driven
  Esquema del escenario: Color del tramo según su nivel de riesgo
    Dado que el sistema muestra el mapa con los tramos coloreados
    Cuando el conductor visualiza un tramo con nivel de riesgo "<nivel>"
    Entonces el sistema pinta el tramo de color "<color>"
    Y la leyenda indica el nivel "<nivel>"

    Ejemplos:
      | nivel | color |
      | bajo  | verde |
      | medio | ámbar |
      | alto  | rojo  |
