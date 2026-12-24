[English](../../../guides/README.md) | **Español**

# Guías: cómo usar AT-ASF

Estas guías te llevan de la mano. El resto del repositorio es la referencia a la que apuntan.

## Encuentra tu punto de partida

| Eres | Empieza por | Después |
|---|---|---|
| **Alguien nuevo en esto**, con una idea y un asistente de IA | [Tu primer proyecto](first-project.md) | [Preguntas frecuentes](faq.md) |
| **Alguien que programa** y ya usa agentes de código | [Instala la puerta de calidad](quality-gate-setup.md) | [El flujo del líder](../factory/lead-workflow.md) |
| **Un equipo con un producto en uso** | [Adóptalo en un repositorio existente](existing-repository.md) | [Los estándares](../standards/00-index.md) |
| **Alguien que va a operar varios agentes** | [La fábrica](../factory/README.md) | [Diseña la automatización](../factory/automation-design.md) |
| **Quien dirige** y quiere saber qué se controla y cómo | [El método en una página](../METHOD.md) | [Métricas](../factory/metrics.md) y [lecciones aprendidas](../factory/lessons-learned.md) |

## Los cuatro niveles de adopción

No necesitas todo el primer día. Cada nivel sirve por sí solo.

| Nivel | Qué agregas | Qué necesitas | Pasa al siguiente cuando |
|---|---|---|---|
| **1. Método** | Visión, requisitos, especificación y plan por escrito, con [`DECISIONS.md`](../templates/02-decisions.md) | Un asistente de IA y una carpeta | Otra persona puede leer el plan y decir qué se va a construir |
| **2. Puerta de calidad** | Pruebas antes del código, CI real y `main` protegida | Un repositorio de GitHub y una segunda cuenta para el agente | Viste a la puerta rechazar un cambio malo |
| **3. Un agente, lanzado a mano** | Un agente de código construye un paquete de trabajo por issue | Un agente de código, con el modelo que elijas | Varios paquetes seguidos se aceptan con pocas correcciones |
| **4. Fábrica** | La automatización toma issues de varios repositorios | Un servidor o runner, y [la automatización que construyas](../factory/automation-design.md) | Las [métricas](../factory/metrics.md) dicen que vale la pena |

La mayor parte de la protección viene del nivel 2. El nivel 4 te ahorra lanzar cada ejecución a mano; por sí solo no mejora el código.

## Todas las guías

| Guía | Qué vas a poder hacer |
|---|---|
| [Tu primer proyecto](first-project.md) | Ir de una idea a un primer cambio aprobado y fusionado, con un ejemplo real |
| [Textos para diseñar](design-prompts.md) | Recorrer las etapas 1 a 6 con textos listos para pegar en tu asistente de IA |
| [Instala la puerta de calidad](quality-gate-setup.md) | Copiar la CI, proteger `main` y demostrar que bloquea los cambios malos |
| [Adóptalo en un repositorio existente](existing-repository.md) | Llevar el método a un producto que ya tiene código y usuarios |
| [Preguntas frecuentes](faq.md) | Decidir si esto es para ti, y con qué herramientas |
| [Solución de problemas](troubleshooting.md) | Salir de los problemas más comunes |

Si no conoces una palabra, probablemente está en el [glosario](../GLOSSARY.md).
