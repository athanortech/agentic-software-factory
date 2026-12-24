# WP-01: Enmascarar datos personales antes de enviar texto a servicios externos

> Cuerpo del issue de GitHub, con la etiqueta que usa la fábrica para tomar encargos. La prueba de aceptación va en inglés, igual que el archivo compartido [`test_wp_01.py`](../../../../examples/sample-work-package/tests/acceptance/test_wp_01.py).

```
## Paquete
WP-01: Enmascarar datos personales antes de enviar texto a servicios externos. Lee AGENTS.md antes de empezar.

## Qué hay que lograr
Agrega una función mask_personal_data(text) en masking.py que reemplace las
direcciones de correo por [EMAIL] y los números de teléfono por [PHONE], dejando
todo lo demás sin cambios. El detalle está en docs/plan/WP-01.md.

## Reglas que implementa
- R-010: Cada dirección de correo del texto se reemplaza por [EMAIL].
- R-011: Cada número de teléfono del texto se reemplaza por [PHONE]. Un número
  de teléfono tiene de 9 a 15 dígitos, puede empezar con + y puede contener
  espacios o guiones.
- R-012: Un texto que no contiene correos ni teléfonos se devuelve sin cambios.

## Prueba de aceptación
Crea tests/acceptance/test_wp_01.py con **exactamente** este contenido.
Hoy falla; el encargo termina cuando pasa sin modificarla y la CI queda en
verde. Si crees que está mal, dilo en el PR; no la cambies.

"""Protected acceptance tests for WP-01 (rules R-010, R-011, R-012).

These tests call the real function and check its real output.
Do not modify this file. If you think a test is wrong, say so in the PR.
All data below is synthetic.
"""

from masking import mask_personal_data


def test_R010_email_is_replaced():
    text = "Contact jane.doe@example.com for details."
    assert mask_personal_data(text) == "Contact [EMAIL] for details."


def test_R010_several_emails_are_replaced():
    text = "Send it to a.b@example.org and c_d@example.net today."
    assert mask_personal_data(text) == "Send it to [EMAIL] and [EMAIL] today."


def test_R011_phone_numbers_in_different_formats_are_replaced():
    assert mask_personal_data("Call +56 9 1234 5678 now") == "Call [PHONE] now"
    assert mask_personal_data("Call 912345678 now") == "Call [PHONE] now"
    assert mask_personal_data("Call 555-123-4567 now") == "Call [PHONE] now"


def test_R011_email_and_phone_together():
    text = "Write to jane.doe@example.com or call +1 555 123 4567."
    assert mask_personal_data(text) == "Write to [EMAIL] or call [PHONE]."


def test_R012_text_without_personal_data_is_unchanged():
    text = "The meeting is on Tuesday at 10 in room 204."
    assert mask_personal_data(text) == text


def test_R012_empty_text_is_unchanged():
    assert mask_personal_data("") == ""


def test_R012_dates_and_long_numbers_are_unchanged():
    text = "Order 12345678901234567890 was shipped on 2026-12-23 as planned."
    assert mask_personal_data(text) == text

## Archivos que puedes tocar
- masking.py (nuevo)
- tests/unit/ (pruebas unitarias nuevas)
- tests/acceptance/test_wp_01.py (solo crear, exactamente como se indica arriba)
- README.md y CHANGELOG.md

## Fuera del alcance (no tocar)
- Detección de nombres, direcciones o números de identificación nacional
- Distinguir un teléfono de otro número de 9 a 15 dígitos
- Cualquier cliente de servicios externos
- Pruebas de aceptación existentes, configuración de las pruebas (conftest.py, pytest.ini), .github/, scripts/

## Prohibido
- Dejar funciones vacías, stubs o TODO en lo que pide este WP.
- Hacer que una prueba pase inyectando el resultado o simulando con mocks el código bajo prueba.
- Saltar, desactivar o borrar pruebas.
- Decidir algo que no esté especificado: si falta algo, escríbelo como pregunta en el PR.
- Escribir datos personales o secretos (ver AGENTS.md).

## Entrega
Un PR con: qué hiciste, la salida de `python -m pytest -q`, qué quedó pendiente
y las preguntas que tengas.
```
