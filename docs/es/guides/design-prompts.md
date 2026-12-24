[English](../../../guides/design-prompts.md) | **Español**

# Textos para diseñar: etapas 1 a 6

Textos listos para pegar en tu asistente de IA. Sirven con cualquier modelo capaz. Reemplaza lo que está entre `<` y `>`.

## Cómo usarlos

1. **Una etapa a la vez.** No pegues la siguiente hasta aprobar el documento anterior.
2. **Dale los archivos.** El asistente debe poder leer `DECISIONS.md`, los documentos de las etapas anteriores y la plantilla de la etapa.
3. **Empieza una conversación nueva en cada etapa.** Lo importante está en los archivos, no en el chat.
4. **Lee el resultado.** Si no entiendes una frase, pídela en palabras más simples. No puedes aprobar lo que no entiendes.

Pega esto primero en cada conversación:

```
Eres el Arquitecto IA de este proyecto. Yo soy el Líder humano: yo decido.
Lee DECISIONS.md y los documentos que te doy antes de responder.
- No inventes. Si te falta un dato, pregúntame o márcalo "por confirmar".
- Hazme como máximo cinco preguntas a la vez, en lenguaje simple y con tu recomendación.
- Si dos documentos se contradicen, muéstrame las dos frases. No elijas por mí.
- Cuando yo decida algo, dame la línea exacta para agregar a DECISIONS.md.
- No escribas código.
```

## Etapa 1: Visión

**Plantilla:** [`01-vision.md`](../templates/01-vision.md) · **Obtienes:** `01_Vision.md`

```
Etapa 1, Visión. Mi idea es: <descríbela con tus palabras>.
Entrevístame para completar la plantilla de visión. Empieza por quién tiene el problema y cómo
lo resuelve hoy. Después escribe 01_Vision.md, en dos páginas como máximo.
Al final, enumera lo que dije que es un supuesto y no un hecho.
```

**Antes de aprobar, comprueba:** ¿dice lo que el producto **no** hace? ¿Se pueden medir los indicadores de éxito?

## Etapa 2: Requisitos

**Plantilla:** [`03-requirements.md`](../templates/03-requirements.md) · **Obtienes:** `02_Requirements.md`

```
Etapa 2, Requisitos. A partir de la visión aprobada, propón los actores y roles, incluidos
quienes administran, dan soporte o auditan el sistema. Espera mi respuesta.
Después escribe las historias de usuario de cada rol, con criterios de aceptación en la forma
"Dado... cuando... entonces...", y los requisitos no funcionales con valores medibles.
Marca cada historia con prioridad Alta, Media o Baja y explica las Altas en una línea.
```

**Antes de aprobar, comprueba:** ¿cada rol tiene al menos una historia? ¿Podría comprobar cada criterio alguien que no conoce el proyecto?

## Etapa 3: Validación

**Plantilla:** [`08-functional-test.md`](../templates/08-functional-test.md) · **Obtienes:** un caso en `Functional_Tests/`

```
Etapa 3, Validación. Inventa un cliente ficticio, con personas, fechas y datos claramente
sintéticos. Recorre el diseño de principio a fin como si el sistema existiera, un paso a la
vez: quién hace qué, con qué datos y qué resultado espera.
Incluye al menos un error de un usuario, una excepción y un dato feo.
No arregles las brechas mientras avanzas. Enuméralas al final, con ID, prioridad y propuesta.
```

**Antes de aprobar, comprueba:** ¿encontró brechas? Si no encontró ninguna, el caso fue demasiado fácil: pide uno más difícil.

> Si necesitas ver algo funcionando antes de decidir, considera un [prototipo exploratorio](../method/stages.md#prototipo-exploratorio-etapa-3b-opcional).

## Etapa 4: Especificación funcional

**Plantilla:** [`04-functional-specification.md`](../templates/04-functional-specification.md) · **Obtienes:** `04_Specification/`

```
Etapa 4, Especificación funcional. Escribe las secciones de la plantilla que aplican, y dime
cuáles no aplican y por qué.
- Escribe cada regla una sola vez, en 06_Rules.md, con un ID (R-001...). En lo demás, cita el ID.
- Cada regla necesita criterios de aceptación que se puedan responder con sí o no.
- Para cada sistema externo, di qué pasa cuando no responde.
- No uses palabras como "rápido", "fácil", "adecuado" o "etc.".
Después actúa como alguien que programa y quiere entenderla mal: muéstrame cada frase que se
pueda leer de dos maneras.
```

**Antes de aprobar, comprueba:** abre una **conversación nueva**, dale solo la especificación y pídele que busque contradicciones. Quien escribe no ve sus propios errores.

## Etapa 5: Arquitectura técnica

**Plantilla:** [`05-adr.md`](../templates/05-adr.md) · **Obtienes:** `05_Architecture/` y sus ADR

```
Etapa 5, Arquitectura técnica. Propón la arquitectura más simple que cumpla la especificación,
con un diagrama C4 de contexto y uno de contenedores en Mermaid.
Para cada decisión difícil de revertir (base de datos, proveedor, seguridad, contratos con
otros sistemas), escribe un ADR con al menos dos opciones, costo, riesgo y tu recomendación.
Explícame cada una como si yo no programara. Comprueba versiones y precios vigentes en fuentes
oficiales y cítalas; si no puedes, márcalos "por confirmar".
```

**Antes de aprobar, comprueba:** ¿sabes cuánto cuesta cada opción y cómo saldrías de ella?

## Etapa 6: Plan de construcción

**Plantilla:** [`06-work-package.md`](../templates/06-work-package.md) · **Obtienes:** `06_Plan.md` y un archivo por paquete de trabajo

```
Etapa 6, Plan de construcción. Divide la especificación en paquetes ordenados por dependencias.
- El primero instala la puerta de calidad, salvo que ya exista.
- Cada paquete toma uno o dos días, con un diff de unas 400 líneas como máximo.
- Cada uno dice qué incluye, qué no, sus reglas por ID y sus criterios de aceptación.
Al final, dame una tabla de reglas contra paquetes. Ninguna regla puede quedar sin paquete.
```

**Antes de aprobar, comprueba:** ¿hay alguna regla sin paquete? ¿Hay algún paquete que no podrías explicar?

## Antes de cada paquete de trabajo: prueba y encargo

```
Prepara el encargo de WP-<n>. Lee docs/plan/WP-<n>.md y las reglas que cita.
1. Escribe la prueba de aceptación. Debe llamar al sistema real y comparar su resultado real.
   No debe usar mocks del código que se prueba. Cita el ID de la regla en cada nombre de prueba.
2. Dime, en lenguaje simple, qué comprueba cada prueba y qué errores no detectaría.
3. Escribe el issue con la plantilla factory/issue-template.md, con la prueba completa.
4. Guarda un caso extra de las mismas reglas para la revisión, y no lo pongas en el issue.
No escribas la solución.
```

**Antes de enviarlo, comprueba:** la prueba falla hoy, porque el código todavía no existe.

## Después de cada paquete de trabajo: revisión

```
Revisa el PR <n> con factory/review-checklist.md, en orden. Detente en el primer "no".
No confíes en el informe del agente que lo escribió: compruébalo.
Dime el nivel de revisión, qué comprobaste y cómo, qué no se pudo comprobar y si recomiendas
aprobar. Explica cualquier riesgo en lenguaje simple. No fusiones.
```
