[English](../../CONTRIBUTING.md) | **Español**

# Cómo contribuir

Gracias por ayudar a mejorar AT-ASF (Athanor Tech Agentic Software Factory). Este proyecto es documentación, plantillas y scripts pequeños, así que la mayoría de las contribuciones son cambios en Markdown y, cuando sirve, archivos de workflow o scripts.

## Qué buscamos

- **Implementaciones de referencia para otras herramientas.** Perfiles que muestren cómo se asignan los roles a Cursor, Codex, Aider, el agente de código de Copilot, Gemini CLI u otros, siguiendo la estructura de `implementations/`.
- **Guías para otras plataformas.** Merge requests, CODEOWNERS y ramas protegidas en GitLab; Bitbucket; forjas autoalojadas.
- **Plantillas de CI para la puerta de calidad.** Workflows de GitHub Actions para más lenguajes (Node.js, Go, Java), con los mismos controles que `examples/quality-gate/ci-python.yml` y pruebas reales de punta a punta.
- **Ejemplos en otros lenguajes.** Paquetes de trabajo de ejemplo con pruebas de aceptación protegidas en lenguajes distintos de Python.
- **Métricas de la fábrica.** Formas simples de seguir la tasa de aceptación al primer intento, las vueltas de revisión por paquete de trabajo y el costo por PR fusionado.
- **Mejoras del método basadas en experiencia.** Si una regla no te funcionó, o falta un modo de falla en `factory/lessons-learned.md`, cuéntanos qué pasó y qué barrera lo resolvió.

## Reglas básicas

1. **Mantén el núcleo agnóstico de herramientas.** Usa los roles genéricos (Líder humano, Arquitecto IA / Revisor, Agente de código) en `method/`, `templates/`, `standards/`, `checklists/` y `factory/`. Lo específico de una herramienta va en `implementations/<herramienta-o-configuración>/`.
2. **Mantén lo práctico.** Prefiere reglas que se puedan comprobar: una prueba, un paso de CI, una entrada de CODEOWNERS, una pregunta de checklist.
3. **Sin secretos ni datos privados.** No incluyas direcciones IP, nombres de host, credenciales, nombres de repositorios internos ni datos de clientes en los ejemplos. Usa marcadores como `owner/name` o `<bot-user>`.
4. **Escribe en lenguaje simple.** Frases cortas, redacción directa, sin lenguaje de marketing. Si cambias un documento en inglés, actualiza también su versión en español en `docs/es/` (o al revés), para que ambas versiones sigan iguales. La CI comprueba que las dos existan y tengan los mismos títulos.
5. **Un cambio por pull request.** Los PR pequeños se revisan más rápido.

## Cómo contribuir

1. Abre un issue describiendo el cambio, o elige uno con la etiqueta `good first issue` o `help wanted`. Espera un acuerdo rápido sobre el alcance antes de escribir un cambio grande.
2. Haz un fork del repositorio y crea una rama desde `main`: `docs/gitlab-guide`, `feat/go-sample`.
3. Haz el cambio. Si agrega o cambia un comando de una guía, ejecútalo antes. Comprueba que los enlaces relativos entre archivos sigan funcionando.
4. Si cambias `scripts/check-repo.sh`, ejecuta `bash -n scripts/check-repo.sh` y, si está disponible, `shellcheck scripts/check-repo.sh`.
5. Abre un pull request que diga qué cambió, por qué y qué issue cierra.

## Reportar un problema

Abre un issue con la ruta del archivo, qué no está claro o está mal, y qué esperabas. Para problemas de seguridad, no abras un issue público: sigue [`SECURITY.md`](../../SECURITY.md).

## Licencia

Al contribuir, aceptas que tus contribuciones se licencian bajo la [Licencia MIT](../../LICENSE).