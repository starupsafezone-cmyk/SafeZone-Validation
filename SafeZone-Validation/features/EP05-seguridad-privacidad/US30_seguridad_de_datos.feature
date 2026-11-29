# language: es
@EP05 @US30 @no-funcional @seguridad
Característica: US30 – Seguridad de datos
  Como usuario
  Quiero que mis datos estén protegidos
  Para confiar en la app

  # Criterios (3.4): conexión HTTPS/TLS; contraseñas con hash; reportes anónimos para otros usuarios.

  @AT-US30-01 @positivo
  Escenario: Datos viajan por conexión cifrada
    Dado que el usuario ha abierto la pantalla de inicio de sesión
    Cuando la app envía las credenciales al servidor
    Entonces el sistema transmite los datos mediante HTTPS/TLS

  @AT-US30-02 @positivo
  Escenario: Contraseña se guarda con hash
    Dado que el usuario ha completado el registro de una cuenta nueva
    Cuando el sistema guarda la contraseña
    Entonces la base de datos almacena únicamente el hash de la contraseña

  @AT-US30-03 @alterno
  Escenario: Reporte se muestra de forma anónima
    Dado que el usuario ha enviado un reporte de incidente
    Cuando otro usuario consulta ese reporte
    Entonces el sistema muestra el tipo, la ubicación y la hora del incidente
    Y el sistema no muestra datos personales del autor

  @AT-US30-04 @excepcion
  Escenario: Conexión sin cifrar es rechazada
    Dado que un cliente intenta comunicarse con el servidor por HTTP
    Cuando el cliente envía una solicitud sin cifrado
    Entonces el sistema rechaza la solicitud

  @AT-US30-05 @data-driven
  Esquema del escenario: Datos del reporte visibles para otros usuarios
    Dado que el usuario ha enviado un reporte de incidente
    Cuando otro usuario consulta ese reporte
    Entonces el dato "<dato>" "<visibilidad>"

    Ejemplos:
      | dato              | visibilidad       |
      | tipo de incidente | se muestra        |
      | ubicación         | se muestra        |
      | hora              | se muestra        |
      | nombre del autor  | no se muestra     |
      | correo del autor  | no se muestra     |
      | teléfono del autor| no se muestra     |

  @AT-US30-06 @data-driven
  Esquema del escenario: Aceptación de solicitudes según el protocolo
    Dado que un cliente se comunica con el servidor mediante "<protocolo>"
    Cuando el cliente envía una solicitud
    Entonces el sistema "<resultado>" la solicitud

    Ejemplos:
      | protocolo | resultado |
      | HTTPS/TLS | acepta    |
      | HTTP      | rechaza   |
