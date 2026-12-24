# WP-<número>: <Nombre del paquete>

> Plantilla. Etapa 6. Un encargo para quien construye (Agente de código o desarrollador). Debe poder completarse sin preguntar nada que no esté aquí o en la especificación. Mantenlo pequeño: uno o dos días de trabajo y como máximo unas 400 líneas de diff. Divide los paquetes más grandes.

- **Depende de:** WP-<...>
- **Especificación que implementa:** <secciones y reglas por ID: 03_States..., R-004...>
- **Historias que cubre:** US-<...>

## Alcance
<Qué incluye.>

## Fuera del alcance
<Qué no incluye, para que quien construye no se adelante.>

## Criterios de aceptación
| ID | Criterio (Dado... cuando... entonces...) | Cómo se prueba |
|---|---|---|
| AC-<...> | <...> | <prueba automática / caso de la prueba funcional> |

## Pruebas de aceptación
<Ruta de la prueba de aceptación protegida, por ejemplo `tests/acceptance/test_wp_<n>.py`, y quién la escribe: el Arquitecto IA, o el Agente de código en un issue aparte de "solo pruebas".>

## Entregables
- Código con pruebas automáticas que pasan.
- Documentación actualizada (README, CHANGELOG).
- Informe corto: qué se hizo, qué quedó pendiente, qué decisiones faltan.
