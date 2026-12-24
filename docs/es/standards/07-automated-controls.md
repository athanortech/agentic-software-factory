[English](../../../standards/07-automated-controls.md) | **Español**

# Controles automáticos

Lo que no bloquea el merge es solo una recomendación. Estos controles corren en cada PR.

| Control | Qué detecta | ¿Bloquea? | Herramienta sugerida | Regla que hace cumplir |
|---|---|---|---|---|
| **Pruebas** (Tests) | Código que no hace lo especificado | Sí | La del lenguaje | [`03-testing.md`](03-testing.md), 1 a 3 |
| **Pruebas saltadas** (Skipped tests) | `skip`, `xfail` o pruebas desactivadas nuevas | Sí | Una búsqueda en el diff | [`03-testing.md`](03-testing.md), 10 |
| **Secretos** (Secrets) | Claves, tokens y contraseñas | Sí | gitleaks | [`04-security.md`](04-security.md), 3 |
| **Dependencias** (Dependencies) | Vulnerabilidades conocidas | Sí, si son altas o críticas y tienen corrección | osv-scanner o la auditoría del lenguaje | [`04-security.md`](04-security.md), 4 |
| **Análisis** (Analysis) | Fallas de seguridad en el código (SAST) | Sí, si son altas | Semgrep o equivalente | [`04-security.md`](04-security.md), 5 |
| **Estilo** (Style) | Errores comunes, tipos y formato | Sí | La del lenguaje (ruff, tsc, eslint) | |
| **Título del PR** (PR title) | Que siga Conventional Commits | Sí | Una expresión regular | [`02-commits-and-versions.md`](02-commits-and-versions.md) |
| **Tamaño del PR** (PR size) | Más de 400 líneas cambiadas, sin contar archivos generados | No, avisa | Un conteo del diff | [`01-repository-and-branches.md`](01-repository-and-branches.md), 5 |

Hay una versión lista para copiar, para Python, en [`../../../examples/quality-gate/ci-python.yml`](../../../examples/quality-gate/ci-python.yml). Cubre los siete que bloquean.

## Reglas
1. **El nombre del trabajo empieza con el nombre del control** (`Secrets (gitleaks)`), para poder comprobar que está. [`scripts/check-repo.sh`](../../../scripts/check-repo.sh) busca los nombres en inglés; usa `--controls` si los tuyos son otros.
2. **Se exige en la protección de `main`.** Un control que corre pero no se exige no protege.
3. **Las excepciones quedan escritas** en un archivo del repositorio, con motivo y fecha de vencimiento. Ese archivo está en `CODEOWNERS`.
4. **Versiones fijas** de las herramientas y de las Actions.
5. **En un proyecto que ya existe**, un control nuevo primero solo informa. Cuando se corrige lo que encontró, pasa a bloquear.

**Qué sigue revisando una persona:** si la especificación es correcta, si las pruebas miden lo que importa, y si los accesos y el manejo de datos tienen sentido.

> Confirma la licencia y el costo de cada herramienta en repositorios privados antes de instalarla.
