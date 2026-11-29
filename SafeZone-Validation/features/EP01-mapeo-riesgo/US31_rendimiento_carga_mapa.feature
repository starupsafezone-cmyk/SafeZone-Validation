# language: es
@EP01 @US31 @no-funcional @rendimiento
Característica: US31 – Rendimiento de carga del mapa
  Como usuario de la app
  Quiero que el mapa de riesgo cargue en menos de 3 segundos
  Para consultar el riesgo antes de salir sin demoras

  # Criterios (3.4): la carga del mapa y la actualización de filtros tardan menos de 3 s con conexión 4G.

  @AT-US31-01 @positivo
  Escenario: Mapa carga en menos de 3 segundos con 4G
    Dado que el usuario tiene conexión 4G
    Cuando el usuario abre la pantalla “Mapa de riesgo”
    Entonces el sistema carga el mapa completo en menos de 3 segundos

  @AT-US31-02 @alterno
  Escenario: Filtro actualiza el mapa en menos de 3 segundos
    Dado que el usuario visualiza el mapa de riesgo con conexión 4G
    Cuando el usuario cambia el filtro de periodo
    Entonces el sistema actualiza el mapa en menos de 3 segundos

  @AT-US31-03 @excepcion
  Escenario: Conexión lenta muestra indicador de carga
    Dado que el usuario tiene una conexión lenta
    Cuando el usuario abre la pantalla “Mapa de riesgo”
    Entonces el sistema muestra un indicador de carga mientras descarga los tramos
    Y el sistema mantiene la pantalla utilizable

  @AT-US31-04 @limite @data-driven
  Esquema del escenario: Umbral de 3 segundos en la carga del mapa
    Dado que el usuario tiene conexión 4G
    Cuando el mapa tarda "<tiempo>" segundos en cargar
    Entonces la prueba "<resultado>" el criterio de menos de 3 segundos

    Ejemplos:
      | tiempo | resultado |
      | 1.2    | cumple    |
      | 2.5    | cumple    |
      | 2.9    | cumple    |
      | 3.0    | no cumple |
      | 3.4    | no cumple |
