[English](../../../method/stages.md) | **Español**

# Las 9 etapas de un proyecto

> Un ciclo de vida del desarrollo de software (SDLC) para trabajo hecho con agentes de IA. Cada etapa tiene un **entregable** y una **puerta**: no se pasa a la etapa siguiente hasta cumplirla. Las plantillas están en [`../templates/`](../templates/01-vision.md), y los textos para pegar en tu asistente de IA en cada etapa de diseño, en [`../guides/design-prompts.md`](../guides/design-prompts.md).

| # | Etapa                        | Pregunta                               | Entregable                                                                                                                    | Puerta para avanzar                                                                                                    | Quién                                                                                      |
|---|------------------------------|----------------------------------------|-------------------------------------------------------------------------------------------------------------------------------|------------------------------------------------------------------------------------------------------------------------|--------------------------------------------------------------------------------------------|
| 1 | **Visión**                   | ¿Qué es, para quién y por qué?         | `01_Vision.md`                                                                                                                | El Líder humano la aprueba                                                                                             | El Líder humano decide; el Arquitecto IA escribe                                           |
| 2 | **Requisitos**               | ¿Qué necesita cada persona que lo usa? | `02_Requirements.md` (actores, roles e historias de usuario)                                                                  | Cada rol tiene sus historias; el Líder humano las aprueba                                                              | El Arquitecto IA propone; el Líder humano decide                                           |
| 3 | **Validación**               | ¿El diseño resiste un caso real?       | Una prueba funcional simulada de punta a punta                                                                                | Las brechas encontradas se corrigen o se registran                                                                     | El Arquitecto IA simula; el Líder humano revisa                                            |
| 3b | **Prototipo exploratorio** (opcional) | ¿Qué hay que ver funcionando para poder decidir? | `Prototypes/<nombre>.md` con la respuesta | La pregunta quedó respondida y la decisión está en `DECISIONS.md` | El Arquitecto IA propone; el Líder humano decide si se hace |
| 4 | **Especificación funcional** | ¿Qué hace exactamente?                 | `04_Specification/` (roles, datos, estados, flujos, pantallas, reglas, integraciones), cada regla con criterios de aceptación | Nada ambiguo, sin contradicciones; checklist [Listo para construir](../checklists/ready-to-build.md) (parte de diseño) | El Arquitecto IA escribe; el Líder humano aprueba                                          |
| 5 | **Arquitectura técnica**     | ¿Con qué y cómo se construye?          | `05_Architecture/` (componentes, tecnologías, despliegue, seguridad) y ADR                                                    | Cada decisión técnica tiene un ADR aprobado                                                                            | El Arquitecto IA propone; el Líder humano decide                                           |
| 6 | **Plan de construcción**     | ¿En qué orden?                         | `06_Plan.md` con paquetes de trabajo ordenados por dependencias                                                               | Cada paquete tiene alcance, criterios de aceptación y pruebas                                                          | El Arquitecto IA escribe; el Líder humano aprueba                                          |
| 7 | **Construcción**             | ¿Se construye como se especificó? | Código en el repositorio, con pruebas, paquete por paquete                                                                    | [Definición de terminado](../checklists/definition-of-done.md) para cada paquete                                       | El Agente de código construye; el Arquitecto IA revisa; el Líder humano aprueba los merges |
| 8 | **Aceptación**               | ¿Funciona como se diseñó?              | La prueba funcional de la etapa 3, ahora ejecutada sobre el sistema real                                                      | Da los resultados esperados                                                                                            | El Agente de código o el Arquitecto IA la ejecuta; el Líder humano aprueba                 |
| 9 | **Lanzamiento y operación**  | ¿Está listo para usarse?               | Versión publicada, notas de la versión, monitoreo y respaldos                                                                 | Checklist [Antes de lanzar](../checklists/before-release.md)                                                           | Agente de código y Líder humano                                                            |

## Reglas

- **Primero se diseña, y se construye en orden de dependencias.** El orden de construcción sigue las dependencias: lo que todo lo demás usa va primero. El producto se especifica completo antes de empezar la construcción, para no rehacer paquetes después porque una parte faltante nunca se diseñó.
- **Un cambio vuelve al diseño.** Si aparece algo nuevo durante la construcción, se decide (`DECISIONS.md`), se actualiza la especificación y recién ahí se construye.
- **Una regla, un lugar.** Cada regla se escribe una sola vez, en la especificación, y los demás documentos la citan por su ID. Así se evitan contradicciones.
- **La prueba funcional es la prueba de aceptación oficial.** El caso simulado de la etapa 3 (archivos, datos y resultados esperados) se reutiliza como prueba de aceptación en la etapa 8.
- **Diseño y construcción en sesiones separadas.** Las etapas 1 a 6 ocurren en sesiones de diseño con el Arquitecto IA; las etapas 7 a 9, en el repositorio de código. Mantenerlas separadas deja cada contexto corto y enfocado.
- **No se inventa nada que no esté especificado.** Si algo no está especificado, el agente se detiene y le pregunta al Líder humano.
- **No se salta ninguna etapa.** Si falta un entregable de una etapa anterior, se dice antes de seguir.
- **Si el método no sirve para un caso, se propone el cambio** y se registra como lección. No se improvisa en silencio.
- **Decisiones técnicas en lote.** Las fáciles de revertir se juntan y se aprueban una vez por semana. Las difíciles de revertir (base de datos, proveedor, seguridad, contratos entre sistemas) se deciden una por una antes de construir.

## Prototipo exploratorio (etapa 3b, opcional)

Plantilla: [`../templates/11-prototype.md`](../templates/11-prototype.md). El método supone que puedes especificar el producto antes de construirlo. A veces una pregunta solo se responde viendo algo funcionar.

**Cuándo se usa**
- **Sirve** si la duda es de uso ("¿entenderán esta pantalla?") o técnica ("¿esta integración responde a tiempo?"), y equivocarse obligaría a rehacer la especificación.
- **No sirve** para requisitos legales, de seguridad o de arquitectura ya conocidos. Eso se especifica directamente.

**Reglas**
1. Responde **una** pregunta, escrita antes de empezar, junto con el resultado que haría cambiar el diseño.
2. Dura **5 días hábiles como máximo**. Si no alcanza, el Líder humano decide si se extiende o se abandona.
3. Usa **solo datos sintéticos**, sin secretos ni conexión con sistemas reales de clientes.
4. Vive en un repositorio aparte llamado `proto-<proyecto>-<tema>`. Nunca se publica como producto.
5. **Su código no pasa al producto.** Pasa lo aprendido. El repositorio se archiva al terminar.
6. Lo puede escribir el Agente de código, o el Arquitecto IA en una sesión de código. No pasa por la fábrica.
7. No necesita cumplir los [estándares](../standards/00-index.md), salvo los secretos y los datos sintéticos.

Un prototipo no es un producto mínimo viable: no se entrega ni se mejora. Responde una pregunta y se descarta.

## Referencias

- Requisitos: ISO/IEC/IEEE 29148 (ingeniería de requisitos), usada como guía, no como certificación.
- Historias de usuario y criterios de aceptación: "Como... quiero... para..." y "Dado... cuando... entonces..." (Gherkin).
- Arquitectura: el modelo C4 para diagramas y los registros de decisiones de arquitectura (ADR).
- Seguridad a lo largo del ciclo de vida: NIST SSDF (ver [`../standards/04-security.md`](../standards/04-security.md)).