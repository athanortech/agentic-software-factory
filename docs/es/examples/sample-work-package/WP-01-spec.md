# WP-01: Enmascarar datos personales antes de enviar texto a servicios externos

- **Depende de:** nada (la puerta de calidad ya está instalada)
- **Especificación que implementa:** `06_Rules.md`: R-010, R-011, R-012
- **Historias que cubre:** US-007

## Alcance
Agregar una función que reemplace direcciones de correo y números de teléfono de un texto por marcadores, para poder enviar el texto a un modelo o servicio externo sin exponer datos personales.

## Fuera del alcance
- Detectar nombres, direcciones postales o números de identificación nacional (paquetes de trabajo futuros).
- Distinguir un teléfono de otro número de 9 a 15 dígitos.
- Llamar a cualquier servicio externo.
- Logs, almacenamiento o configuración.

## Reglas
| ID | Regla |
|---|---|
| R-010 | Cada dirección de correo del texto se reemplaza por `[EMAIL]`. |
| R-011 | Cada número de teléfono del texto se reemplaza por `[PHONE]`. Un número de teléfono tiene de 9 a 15 dígitos, puede empezar con `+` y puede contener espacios o guiones. |
| R-012 | Un texto que no contiene correos ni teléfonos se devuelve sin cambios. |

## Criterios de aceptación
| ID | Criterio | Cómo se prueba |
|---|---|---|
| AC-010 | Dado un texto con una dirección de correo, cuando se enmascara, entonces la dirección se reemplaza por `[EMAIL]` y el resto del texto queda igual | `tests/acceptance/test_wp_01.py::test_R010_*` |
| AC-011 | Dado un texto con números de teléfono en distintos formatos, cuando se enmascara, entonces cada número se reemplaza por `[PHONE]` | `tests/acceptance/test_wp_01.py::test_R011_*` |
| AC-012 | Dado un texto sin datos personales, cuando se enmascara, entonces se devuelve sin cambios | `tests/acceptance/test_wp_01.py::test_R012_*` |

## Pruebas de aceptación
[`tests/acceptance/test_wp_01.py`](../../../../examples/sample-work-package/tests/acceptance/test_wp_01.py) (archivo compartido con el ejemplo en inglés), escrita por el Arquitecto IA / Revisor e incluida textualmente en el issue.

## Entregables
- `masking.py` con `mask_personal_data(text)`.
- Pruebas unitarias escritas por el Agente de código, además de la prueba de aceptación.
- CHANGELOG actualizado.
- Informe del PR: qué se hizo, qué quedó pendiente, preguntas.
