[English](../../../standards/02-commits-and-versions.md) | **Español**

# Commits, versiones y registro de cambios

## Mensajes de commit: Conventional Commits 1.0.0
Formato: `tipo(alcance opcional): descripción corta`

| Tipo | Cuándo | Efecto en la versión |
|---|---|---|
| `feat` | Funcionalidad nueva | Sube MINOR |
| `fix` | Corrección de error | Sube PATCH |
| `docs` | Solo documentación | Ninguno |
| `test` | Solo pruebas | Ninguno |
| `refactor` | Cambio de código sin cambio de comportamiento | Ninguno |
| `chore`, `ci`, `build` | Mantenimiento, integración continua, compilación | Ninguno |
| `!` después del tipo, o `BREAKING CHANGE:` al pie | Cambio incompatible | Sube MAJOR |

Ejemplos: `feat(importer): read .csv export files` · `fix(status): do not mark green without evidence` · `feat(api)!: change findings format`

## Números de versión: Semantic Versioning 2.0.0
`MAJOR.MINOR.PATCH` (por ejemplo `1.4.2`):
- **MAJOR**: cambios incompatibles (por ejemplo, una API que deja de aceptar lo que aceptaba antes).
- **MINOR**: funcionalidades nuevas compatibles hacia atrás.
- **PATCH**: correcciones compatibles hacia atrás.
- La primera versión usada por clientes reales es la **1.0.0**.
- Versiones previas: `1.0.0-rc.1` (candidata a versión).

## Registro de cambios: Keep a Changelog
`CHANGELOG.md` en la raíz del repositorio, con secciones por versión: Agregado, Cambiado, Obsoleto, Eliminado, Corregido, Seguridad. La sección `[Unreleased]` acumula lo que viene. Plantilla en [`../templates/10-readme-and-changelog.md`](../templates/10-readme-and-changelog.md).

> Nota: los documentos de **diseño** no llevan historia de versiones (una regla de `DECISIONS.md`). La historia vive en Git y en el registro de cambios del código.
