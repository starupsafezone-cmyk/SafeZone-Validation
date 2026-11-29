# SafeZone – Validation (archivos .feature en Gherkin)

Escenarios de aceptación de SafeZone escritos en Gherkin (español, `# language: es`).
Cada archivo corresponde a una historia de usuario del informe (sección 4.1).

## Estructura
```
features/
  EP01-mapeo-riesgo/            US01, US02, US03, US17, US18, US28, US29, US31
  EP02-alertas-navegacion/      US04, US05, US06, US20, US21, US22, US23
  EP03-reportes/                US07
  EP05-seguridad-privacidad/    US16, US30
```

## Convenciones
- `@AT-USxx-nn`: ID del escenario, igual al del informe (AT-US01-01 a 03, etc.).
- `@positivo`, `@alterno`, `@limite`, `@excepcion`: tipo de prueba.
- `@data-driven`: escenarios con `Esquema del escenario` + `Ejemplos` (data table de datos de prueba).
- Las tablas dentro de un paso (`Dado ...:` seguido de filas `|`) son data tables de datos de entrada.
- Los valores de las tablas (IRR, minutos, distritos, etc.) son datos de prueba de ejemplo.

## Validar / ejecutar
Con Behave (Python): `pip install behave` y luego `behave features/ --dry-run`
Con Cucumber: `npx cucumber-js --dry-run` (los pasos aún no tienen implementación).
