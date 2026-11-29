# language: es
@EP01 @US29 @no-funcional
Característica: US29 – Mapa en caché para conexión intermitente
  Como repartidor con mala señal de conexión
  Quiero ver el último mapa descargado
  Para no quedarme sin información

  # Criterios (3.4): muestra el mapa en caché con la fecha de su última actualización.

  @AT-US29-01 @positivo
  Escenario: Mapa en caché se muestra sin conexión
    Dado que el repartidor ha descargado el mapa de riesgo con conexión previa
    Cuando el repartidor abre la app sin conexión a internet
    Entonces el sistema muestra el último mapa almacenado en caché
    Y el sistema muestra la fecha de su última actualización

  @AT-US29-02 @alterno
  Escenario: Mapa se actualiza al recuperar conexión
    Dado que el sistema muestra el mapa en caché sin conexión
    Cuando el dispositivo recupera la conexión a internet
    Entonces el sistema actualiza el mapa con los datos más recientes
    Y el sistema actualiza la fecha de última actualización

  @AT-US29-03 @excepcion
  Escenario: Sin caché disponible muestra aviso
    Dado que el repartidor no tiene ningún mapa almacenado en caché
    Cuando el repartidor abre la app sin conexión a internet
    Entonces el sistema muestra el mensaje “Sin conexión y sin mapa descargado”

  @AT-US29-04 @data-driven
  Esquema del escenario: Contenido mostrado según conexión y caché
    Dado que el dispositivo tiene "<conexión>" y "<caché>"
    Cuando el repartidor abre la app
    Entonces el sistema muestra "<resultado>"

    Ejemplos:
      | conexión     | caché                  | resultado                                              |
      | conexión     | caché disponible       | el mapa actualizado con su fecha de última actualización |
      | sin conexión | caché disponible       | el mapa en caché con su fecha de última actualización  |
      | sin conexión | sin caché              | el mensaje “Sin conexión y sin mapa descargado”        |
