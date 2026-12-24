[English](../../../factory/metrics.md) | **Español**

# Métricas de la fábrica

Tres números, una fila por mes y proyecto. Si cambia un modelo a mitad de mes, se abre otra fila.

| Número | Cómo se calcula | De dónde sale |
|---|---|---|
| **Aceptados a la primera** | PR fusionados sin pedir correcciones ÷ PR terminados (fusionados o cerrados) | GitHub |
| **Cortes por encargo** | Ejecuciones del agente que se detuvieron sin PR ÷ encargos. Los fallos provocados a propósito no cuentan | Entorno del agente o gateway de modelos; etiqueta de fallo en GitHub |
| **Costo por PR** | (Código + clasificación + revisión automática) ÷ PR terminados | Gateway de modelos, por ejecución |

## Tabla para copiar

| Mes | Proyecto | Modelos de código / revisión | PR | Aceptados a la primera | Cortes por encargo | Costo por PR |
|---|---|---|---|---|---|---|
| <AAAA-MM> | <...> | <...> | <n> | <n de n> | <n> | <...> |

## Cómo leerlas
- **Con menos de 10 PR no se saca ninguna conclusión**: se anota la fila y se espera.
- Se busca la causa si los aceptados a la primera bajan de 70 %, si hay más de un corte cada cinco encargos o si el costo por PR sube 50 % respecto al mes anterior.
- Se cambia **una sola cosa a la vez** y se compara con la fila anterior.
- Estos límites son un punto de partida. Se ajustan después de tres meses de datos.
- El costo por PR cubre solo la fábrica. Lo que gasta el Arquitecto IA / Revisor se sigue por separado.

El Líder humano pide la fila a fin de mes. No hay revisiones programadas.
