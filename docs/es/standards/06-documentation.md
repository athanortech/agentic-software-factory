[English](../../../standards/06-documentation.md) | **Español**

# Documentación técnica

- **Diagramas de arquitectura con el modelo C4**, en cuatro niveles de zoom: contexto (el sistema y quién lo usa), contenedores (aplicaciones, bases de datos, servicios), componentes (partes dentro de cada contenedor) y código (solo si hace falta).
- **Decisiones técnicas como ADR** ([`../templates/05-adr.md`](../templates/05-adr.md)): una por decisión, numeradas, conservando las reemplazadas.
- **Un README del repositorio** que permita a alguien nuevo instalar, ejecutar y probar el sistema sin preguntar.
- **API documentada** con OpenAPI cuando el sistema expone una API.
- **Diagramas guardados como texto** (Mermaid o similar) dentro del repositorio, para que cambien junto con el código.
- **Instrucciones para agentes** (`AGENTS.md` o `CLAUDE.md`) cortas y al día; ver [`../templates/07-agents-md-template.md`](../templates/07-agents-md-template.md).
