# language: es
Característica: Visualización de riesgo por tramos
  Como conductor de transporte urbano
  Quiero visualizar en el mapa los tramos y zonas con mayor índice de riesgo (IRR) marcados por colores antes de salir
  Para planificar una ruta que evite asaltos

  Escenario: AT-US01-01 Mapa muestra tramos por nivel de riesgo
    Dado que el conductor de transporte urbano tiene la app abierta con conexión a internet
    Cuando el conductor abre la pantalla "Mapa de riesgo"
    Entonces el sistema muestra el mapa con los tramos coloreados según su nivel de riesgo (bajo, medio o alto)
    Y el sistema carga el mapa en menos de 3 segundos

  Escenario: AT-US01-02 Tramo muestra su detalle de riesgo
    Dado que el sistema muestra el mapa con los tramos coloreados
    Cuando el conductor toca un tramo marcado en rojo
    Entonces el sistema muestra el IRR del tramo
    Y el sistema muestra el nivel de riesgo "alto" del tramo

  Escenario: AT-US01-03 Zona sin incidentes muestra aviso
    Dado que la zona consultada no tiene incidentes registrados
    Cuando el conductor abre el mapa en esa zona
    Entonces el sistema muestra el mensaje "Sin datos de riesgo para esta zona"