[English](../../../standards/05-environments-and-deployment.md) | **Español**

# Ambientes, configuración, despliegue y operación

## Tres ambientes
| Ambiente | Para qué | Datos |
|---|---|---|
| **Desarrollo** (local) | Construir y probar mientras se programa | Sintéticos |
| **Staging** | Copia fiel de producción para la prueba de aceptación | Sintéticos |
| **Producción** | Lo que usan los clientes | Reales |

Nada llega a producción sin pasar por staging.

## Configuración: The Twelve-Factor App
- El mismo código corre en los tres ambientes; lo que cambia es la **configuración**, que vive en variables de entorno.
- Las dependencias se declaran explícitamente (un archivo de dependencias con versiones fijadas).
- Los servicios externos (base de datos, otros servicios internos, correo) se conectan por configuración y se pueden reemplazar.
- Los logs se escriben como un flujo de eventos y se envían a un sistema central.

## Integración y despliegue continuos (CI/CD)
- **CI:** las pruebas y las verificaciones de seguridad corren automáticamente en cada PR.
- **CD:** integrar en `main` despliega a staging automáticamente; desplegar a producción requiere la aprobación del Líder humano.
- Se usan infraestructura como código y contenedores cuando corresponde, para que los ambientes sean reproducibles (una decisión técnica de cada proyecto, registrada en un ADR).

## Lanzamiento
1. El checklist [Antes de lanzar](../checklists/before-release.md) está completo.
2. La versión queda etiquetada (`vX.Y.Z`) y el CHANGELOG actualizado.
3. Hay un plan para volver atrás si algo falla.
4. Se avisa a los usuarios si hay cambios visibles.

## Operación
- **Respaldos automáticos**, con pruebas periódicas de restauración (un respaldo que nunca se restauró no está probado).
- **Monitoreo** de disponibilidad, errores y uso, con alertas.
- **Actualizaciones de seguridad** de dependencias y servidores dentro de un plazo definido.
