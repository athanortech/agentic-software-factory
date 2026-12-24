[English](../../../factory/review-checklist.md) | **Español**

# Checklist del revisor

> Objetivo: decidir "cambios pedidos" o "listo para aprobar" leyendo lo menos posible. Síguelo en orden y detente en el primer "no".

**0. ¿Qué nivel es?** Ver [niveles de revisión](../standards/01-repository-and-branches.md#niveles-de-revisión). En un cambio rutinario bastan las preguntas 1 a 4. En uno crítico, la pregunta 6 incluye leer todo el diff crítico, probar un error a propósito y probar un caso oculto ([regla de pruebas 15](../standards/03-testing.md)).

| # | Pregunta | Cómo se revisa | Si es "no" |
|---|---|---|---|
| 1 | ¿La CI está en verde, incluidas las pruebas de punta a punta? | `gh pr checks`; un trabajo saltado o cancelado no es verde. Excepción: en un PR de "solo pruebas", las pruebas nuevas deben fallar, y solo ellas | Devolver sin leer más |
| 2 | ¿La prueba de aceptación es la del encargo, sin cambios? | Compárala con el issue; ningún otro archivo de `tests/acceptance/` cambió (salvo que el issue sea para cambiar esa prueba), y no se agregó ni cambió ningún archivo de configuración de pruebas (`conftest.py`, `pytest.ini`...) que el encargo no pida | Rechazar |
| 3 | ¿Tocó solo lo permitido? | Lista de archivos contra "Archivos que puedes tocar" | Pedir que saque lo demás |
| 4 | ¿No hay pruebas saltadas o desactivadas? | Buscar en el diff `skip`, `xfail`, `pytest.mark`, `.skip(`, `xit(` nuevos | Devolver |
| 5 | ¿No hay stubs ni TODO en lo pedido? | Buscar en el diff `pass`, `TODO`, `NotImplemented`, `...` nuevos | Devolver |
| 6 | ¿Las partes críticas están bien? | Leer solo el diff de los archivos que tocan reglas **fijas** (las que el `AGENTS.md` del proyecto marca como críticas) | Devolver citando la regla |
| 7 | ¿Cada prueba de aceptación nueva es estable y detecta una falla? | Correrla dos veces con el mismo código; después romper la función a propósito en una copia que no se sube; la prueba debe fallar | Devolver: primero se corrige la prueba |
| 8 | ¿El informe del PR viene sin preguntas ni decisiones pendientes? | Cuerpo del PR | Llevarlas al Líder humano antes de aprobar |

Si todo es "sí", el revisor recomienda al Líder humano aprobar el PR. También aplica la versión corta de [`../checklists/definition-of-done.md`](../checklists/definition-of-done.md).
