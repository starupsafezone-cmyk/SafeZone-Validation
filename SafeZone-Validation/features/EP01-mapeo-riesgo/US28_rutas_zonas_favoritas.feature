# language: es
@EP01 @US28
Característica: US28 – Rutas y zonas favoritas
  Como usuario frecuente
  Quiero guardar rutas y zonas favoritas
  Para consultarlas rápido

  # Criterios (3.4): guardar, renombrar y borrar; acceso desde el mapa.

  @AT-US28-01 @positivo
  Escenario: Ruta se guarda como favorita
    Dado que el usuario visualiza una ruta en el mapa
    Cuando el usuario toca “Guardar como favorita” e ingresa el nombre “Casa a trabajo”
    Entonces el sistema guarda la ruta en la lista de favoritas
    Y el sistema permite acceder a ella desde el mapa

  @AT-US28-02 @alterno
  Escenario: Favorita se renombra
    Dado que el usuario tiene una ruta favorita llamada “Casa a trabajo”
    Cuando el usuario cambia el nombre a “Ruta de reparto” y guarda
    Entonces el sistema actualiza el nombre en la lista de favoritas

  @AT-US28-03 @alterno
  Escenario: Favorita se elimina
    Dado que el usuario tiene una ruta favorita guardada
    Cuando el usuario elimina la favorita y confirma la acción
    Entonces el sistema quita la ruta de la lista de favoritas

  @AT-US28-04 @excepcion
  Escenario: Nombre vacío bloquea el guardado
    Dado que el usuario edita el nombre de una ruta favorita
    Cuando el usuario deja el nombre vacío y toca “Guardar”
    Entonces el sistema muestra el mensaje “Ingresa un nombre para la favorita”
    Y el sistema mantiene el nombre anterior

  @AT-US28-05 @data-driven
  Esquema del escenario: Validación del nombre de la favorita
    Dado que el usuario edita el nombre de una ruta favorita llamada “Casa a trabajo”
    Cuando el usuario ingresa el nombre "<nombre>" y toca “Guardar”
    Entonces el sistema "<resultado>"

    Ejemplos:
      | nombre           | resultado                                                              |
      | Ruta de reparto  | guarda el nuevo nombre                                                 |
      | Casa             | guarda el nuevo nombre                                                 |
      |                  | muestra el mensaje “Ingresa un nombre para la favorita” y conserva el nombre anterior |
