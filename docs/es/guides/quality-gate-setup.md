[English](../../../guides/quality-gate-setup.md) | **Español**

# Instala la puerta de calidad

La puerta de calidad decide qué puede entrar en `main`. Tiene tres partes, y solo funcionan juntas:

| Parte | Pregunta que responde | Dónde vive |
|---|---|---|
| **CI real** | ¿El cambio funciona? | `.github/workflows/ci.yml` |
| **Rutas con dueño** | ¿Alguien cambió las reglas del examen? | `.github/CODEOWNERS` |
| **`main` protegida** | ¿Alguien puede saltarse las dos anteriores? | Configuración del repositorio en GitHub |

Si partes de cero, sigue [Tu primer proyecto](first-project.md), que incluye estos pasos. Si ya tienes un producto en uso, lee antes [Adóptalo en un repositorio existente](existing-repository.md).

## Qué necesitas

- Una copia de AT-ASF: `git clone https://github.com/athanortech/agentic-software-factory.git`. Ejecuta los comandos desde esa carpeta. `<repo>` es tu repositorio, como `owner/name`.
- Permiso de administrador en el repositorio.
- Un plan de GitHub que incluya ramas protegidas: cualquiera para repositorios públicos, uno de pago para los privados. Ver la [documentación de GitHub](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-protected-branches/about-protected-branches).
- Dos cuentas: la tuya y la del agente. La del agente tiene permiso Write, nunca Admin.

## 1. Copia la CI

[`ci-python.yml`](../../../examples/quality-gate/ci-python.yml) ejecuta los siete controles bloqueantes del [estándar](../standards/07-automated-controls.md) en un proyecto de Python. Cópialo como `.github/workflows/ci.yml`. Solo instala y audita `requirements.txt`. Si tu proyecto declara sus dependencias en otro lugar (`pyproject.toml`, Poetry, uv), cambia los comandos de instalación y auditoría; si no, "Dependencies" pasa sin revisar nada.

Para otro lenguaje, conserva la estructura y los nombres, y cambia los comandos:

| Control | Python | Node.js | Go | Java |
|---|---|---|---|---|
| Pruebas (Tests) | `pytest` | `npm test` | `go test ./...` | `mvn verify` |
| Pruebas saltadas (Skipped tests) | `skip`, `xfail` | `.skip(`, `.todo(`, `xit(` | `t.Skip(` | `@Disabled` |
| Secretos (Secrets) | gitleaks | gitleaks | gitleaks | gitleaks |
| Dependencias (Dependencies) | pip-audit | `npm audit --audit-level=high` | govulncheck | OWASP Dependency-Check |
| Análisis (Analysis) | bandit | Semgrep | gosec | SpotBugs con FindSecBugs |
| Estilo (Style) | ruff | eslint, tsc | `go vet`, gofmt | Checkstyle |
| Título del PR (PR title) | la misma comprobación | la misma comprobación | la misma comprobación | la misma comprobación |

Tres reglas al adaptarla:

1. **Empieza el nombre de cada trabajo con el nombre de su control en inglés**, por ejemplo `Tests (vitest)`. Así lo encuentra `check-repo.sh`.
2. **No pongas condiciones `if:` en los trabajos obligatorios.** GitHub informa un trabajo saltado como exitoso.
3. **Prueba el sistema real.** Si el producto usa una base de datos, levántala en la CI. El archivo trae un ejemplo comentado.

## 2. Asigna los dueños

Copia el [`CODEOWNERS`](../../../examples/sample-work-package/CODEOWNERS) del ejemplo en `.github/CODEOWNERS` y reemplaza `@human-lead` por tu usuario. Agrega tus propias rutas críticas, por ejemplo:

```
/migrations/         @human-lead
/src/payments/       @human-lead
```

Recuerda que **manda la última línea que coincide**, y que la cuenta del agente no debe aparecer.

## 3. Protege `main`

Antes, `ci.yml` y `CODEOWNERS` ya deben estar en `main`: GitHub lee los dueños desde la rama de destino.

[`branch-protection.json`](../../../examples/quality-gate/branch-protection.json) exige un PR, los siete controles y una aprobación del dueño, que se anula cuando llegan commits nuevos. Si cambiaste los nombres de los trabajos, cámbialos también en su lista: deben ser idénticos.

```bash
gh api -X PUT repos/<repo>/branches/main/protection --input examples/quality-gate/branch-protection.json
```

Esto reemplaza la protección actual de `main`. Si ya hay una, guárdala antes:

```bash
gh api repos/<repo>/branches/main/protection > protection-before.json
```

También se aplica a quienes administran, incluido tú. Es a propósito: una puerta que el dueño puede saltarse se salta el primer día con apuro. Tú apruebas los PR del agente; si necesitas cambiar algo tú mismo, deja que la cuenta del agente abra el PR, o agrega a una segunda persona como dueña en `CODEOWNERS`. No basta la aprobación de alguien que no es dueño.

## 4. Comprueba las piezas

```bash
bash scripts/check-repo.sh --repo <repo> --bot-user <bot-user>
```

`MISSING` significa que falta una pieza. `NOTICE` significa que hay algo que mirar a mano.

## 5. Demuestra que bloquea

Una puerta que nunca se probó es solo una promesa. Abre estos PR de prueba con la cuenta del agente y confirma que GitHub detiene cada uno. Ciérralos sin fusionar.

| Intenta | Qué debe pasar |
|---|---|
| Romper una función a propósito | "Tests" queda en rojo |
| Agregar `@pytest.mark.skip` a una prueba | "Skipped tests" queda en rojo |
| Subir una clave inventada: `API_KEY = "..."`, con 40 letras y números al azar | "Secrets" queda en rojo |
| Titular un PR "changes" | "PR title" queda en rojo |
| Cambiar un archivo de `tests/acceptance/` | Pide la revisión del dueño |
| Fusionar con la cuenta del agente, sin aprobación | GitHub se niega: `gh pr merge <n>` devuelve un error |
| Obtener una aprobación y después subir otro commit | La aprobación desaparece |

**Listo cuando:** los siete intentos fallaron.

## Qué no hace la puerta

- No encuentra todos los secretos. gitleaks reconoce formatos conocidos y textos que parecen al azar, así que puede pasar por alto una clave con muchos caracteres repetidos o una contraseña simple.
- No sabe si la especificación es correcta. Eso se decide en las etapas 1 a 4.
- No detecta una mala prueba. Por eso el revisor [rompe el código a propósito](../standards/03-testing.md).
- No reemplaza la revisión de seguridad [antes de lanzar](../checklists/before-release.md).
