# language: es
@EP01 @US03
Característica: US03 – Riesgo en las rutas de mi flota
  Como gestor de flota
  Quiero ver el riesgo en las rutas planificadas de mis unidades en un mapa de calor centralizado
  Para monitorear su paso por zonas críticas

  # Criterios (3.4): se carga la ruta de una unidad; los tramos de riesgo alto se marcan.

  @AT-US03-01 @positivo
  Escenario: Panel muestra mapa de calor de la flota
    Dado que el gestor de flota tiene tres unidades con rutas planificadas para hoy:
      | unidad | ruta planificada          |
      | U-01   | Callao – San Miguel       |
      | U-02   | Ate – Surco               |
      | U-03   | Villa El Salvador – Lima  |
    Cuando el gestor abre el panel de monitoreo
    Entonces el sistema muestra en un mapa de calor centralizado las rutas planificadas de las tres unidades

  @AT-US03-02 @alterno
  Escenario: Ruta de una unidad marca tramos críticos
    Dado que el panel de monitoreo muestra las unidades de la flota
    Cuando el gestor selecciona una unidad
    Entonces el sistema carga la ruta de esa unidad
    Y el sistema marca los tramos de riesgo alto de la ruta

  @AT-US03-03 @excepcion
  Escenario: Flota sin rutas muestra aviso
    Dado que el gestor de flota no tiene unidades con ruta planificada
    Cuando el gestor abre el panel de monitoreo
    Entonces el sistema muestra el mensaje “No hay rutas planificadas para monitorear”

  @AT-US03-04 @alterno @data-driven
  Esquema del escenario: Marcado de tramos según su nivel de riesgo
    Dado que el gestor ha seleccionado la unidad "U-01"
    Cuando la ruta incluye un tramo de nivel de riesgo "<nivel>"
    Entonces el sistema "<marcado>" el tramo como crítico

    Ejemplos:
      | nivel | marcado       |
      | bajo  | no marca   |
      | medio | no marca   |
      | alto  | marca      |
