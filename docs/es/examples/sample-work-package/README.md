[English](../../../../examples/sample-work-package/README.md) | **Español**

# Paquete de trabajo de ejemplo: filtro de enmascaramiento de datos personales

Un ejemplo pequeño y autocontenido de cómo un paquete de trabajo pasa por la puerta de calidad.

| Archivo | Qué muestra |
|---|---|
| [`WP-01-spec.md`](WP-01-spec.md) | El paquete de trabajo: alcance, fuera del alcance, reglas por ID y criterios de aceptación |
| [`tests/acceptance/test_wp_01.py`](../../../../examples/sample-work-package/tests/acceptance/test_wp_01.py) (compartido, en inglés) | La prueba de aceptación protegida, escrita antes del código por el Arquitecto IA / Revisor |
| [`CODEOWNERS`](../../../../examples/sample-work-package/CODEOWNERS) (compartido) | Cómo se protegen las pruebas de aceptación, la CI y los scripts |
| [`issue.md`](issue.md) | El issue que recibe el Agente de código, con la prueba incluida textualmente |

> El código ejecutable no se duplica: la prueba de aceptación y el `CODEOWNERS` son los mismos archivos del ejemplo en inglés, [`examples/sample-work-package/`](../../../../examples/sample-work-package/README.md).

## Cómo encajan las piezas

1. El Arquitecto IA / Revisor escribe `WP-01-spec.md` a partir del plan aprobado y escribe la prueba de aceptación.
2. El revisor ejecuta la prueba contra el código actual y confirma que **falla** (la funcionalidad todavía no existe).
3. El revisor abre el issue de `issue.md`. El Agente de código implementa el filtro, crea el archivo de prueba exactamente como se entregó y abre un PR.
4. La CI ejecuta la prueba de aceptación contra el módulo real. Un stub, un mock del código bajo prueba o un resultado inyectado la hacen fallar.
5. El revisor aplica el [checklist de revisión](../../factory/review-checklist.md) y rompe la función a propósito en una copia, para confirmar que la prueba falla. Si el PR cambió `tests/acceptance/`, `CODEOWNERS` exige de todos modos la revisión del Líder humano.
6. El Líder humano aprueba y fusiona.

## Pruébalo

La prueba de aceptación espera un módulo `masking` con una función `mask_personal_data(text) -> str`. En un proyecto vacío falla, como corresponde. Una implementación mínima que pasa se ve así (no la pongas en el issue; el agente tiene que escribirla):

```python
import re

_EMAIL = re.compile(r"[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}")
_PHONE = re.compile(r"(?<!\d)\+?\d(?:[\s-]?\d){8,14}(?!\d)")  # 9 to 15 digits

def mask_personal_data(text: str) -> str:
    text = _EMAIL.sub("[EMAIL]", text)
    return _PHONE.sub("[PHONE]", text)
```

Y un stub que un pipeline débil aceptaría, pero que esta prueba rechaza:

```python
def mask_personal_data(text: str) -> str:
    return text  # TODO
```
