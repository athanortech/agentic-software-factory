[English](../../../method/project-layout.md) | **Español**

# Cómo se organiza un proyecto

Cada proyecto vive en **dos lugares**.

## 1. Carpeta de diseño

Guarda los documentos de diseño. Puede estar junto a tus otros documentos de proyecto, fuera del repositorio de código.

```
<PROYECTO>/
├── README.md               qué es el proyecto y dónde está cada cosa
├── DECISIONS.md            lo decidido, con fechas, y las reglas de trabajo
├── 01_Vision.md
├── 02_Requirements.md
├── 04_Specification/       roles, datos, estados, flujos, pantallas, reglas, integraciones
├── 05_Architecture/        componentes, tecnologías, despliegue y ADR/
├── 06_Plan.md              paquetes de trabajo y su orden
├── Backlog.md              pendientes, con ID, estado y prioridad
├── Functional_Tests/       casos simulados (se reutilizan como pruebas de aceptación)
├── Prototypes/             preguntas respondidas con prototipos (etapa 3b)
├── Knowledge/              contenido de dominio que usa el producto (investigación, normas, guías)
├── Business/               brochure, precios y material de venta
└── (carpetas de integraciones con otros sistemas)
```

## 2. Repositorio de código (GitHub)

```
<proyecto>/
├── README.md               cómo instalar, ejecutar y probar
├── AGENTS.md               instrucciones para agentes de código (ver plantilla 07); CLAUDE.md para Claude Code
├── CHANGELOG.md            cambios por versión
├── docs/                   copia o enlace a la especificación aprobada y a DECISIONS.md
│   └── plan/               un archivo por paquete de trabajo (WP-<n>.md)
├── src/                    código
├── tests/                  pruebas unitarias y de integración escritas por quien construye
│   └── acceptance/         pruebas de aceptación protegidas (CODEOWNERS)
├── scripts/                scripts de verificación (CODEOWNERS)
└── .github/
    ├── workflows/          integración continua
    └── CODEOWNERS          protege las pruebas de aceptación, la CI y los scripts de verificación
```

**Qué manda:** la carpeta de diseño manda sobre el diseño; el repositorio manda sobre el código. Si el código y la especificación no coinciden, se corrige uno de los dos mediante una decisión. La diferencia nunca se deja tal cual.

## Reglas de orden

- Los números de carpeta (`01_`, `02_`...) son los números de las etapas del método. La etapa 3 no tiene documento numerado: sus casos van en `Functional_Tests/`. Las demás carpetas no llevan número.
- Los nombres de carpetas y archivos no llevan espacios (usa `_`), para poder citarlos en los archivos de instrucciones de agentes y en scripts.
- Lo pendiente va en `Backlog.md`, no en secciones "Futuro" o "Pendiente" repartidas por los documentos.
- Los documentos de diseño aprobados que los agentes necesitan durante la construcción se copian a `docs/` en el repositorio. El Agente de código normalmente no puede ver la carpeta de diseño, así que todo lo que necesita debe estar en el repositorio o en el issue.