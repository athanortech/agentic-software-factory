[English](../../../../implementations/claude-code/work-orders.md) | **Español**

# Perfil de referencia: cómo darle un encargo a Claude Code

## Un buen encargo tiene
1. **Qué paquete de trabajo es** (WP-x) y el archivo con su detalle.
2. **Qué especificación implementa**, por ID (reglas, estados, pantallas).
3. **Criterios de aceptación** que se puedan probar.
4. **Qué no tocar** (fuera del alcance).
5. **Qué entregar:** un PR con pruebas que pasan, CHANGELOG actualizado y un informe corto.

## Texto base para pegar
```
Lee CLAUDE.md, docs/DECISIONS.md y docs/specification/.
Trabaja en el paquete WP-<n> descrito en docs/plan/WP-<n>.md.
- Implementa solo lo que está en su alcance.
- Si algo no está especificado o se contradice, detente y pregúntame; no lo inventes.
- Las pruebas de aceptación están en tests/acceptance/ o en el paquete de trabajo. No las cambies.
- Si un criterio de aceptación no tiene prueba, escribe primero solo esa prueba y espera mi
  aprobación antes de escribir el código.
- Escribe también tus propias pruebas unitarias.
- Trabaja en una rama nueva y abre un PR con: qué hiciste, cómo se probó, qué quedó pendiente y qué decisiones faltan.
```

## Cuando recibes el resultado
- Revisa con [`../../checklists/definition-of-done.md`](../../checklists/definition-of-done.md).
- Las preguntas que planteó Claude Code vuelven a la sesión de diseño, se deciden y se escriben en `DECISIONS.md` y en la especificación.

## Señales de alerta
- Claude Code "resolvió" algo que no estaba especificado: revísalo y decide formalmente.
- El PR toca mucho más de lo pedido: divídelo.
- Pruebas desactivadas o saltadas: no aprobar.
- Pruebas que simulan con mocks el código bajo prueba o verifican valores inyectados: no aprobar.
