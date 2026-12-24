[English](../../../../implementations/claude-code/best-practices.md) | **Español**

# Perfil de referencia: buenas prácticas al trabajar con Claude

1. **Un proyecto de claude.ai por sistema**, con los documentos principales cargados (DECISIONS, especificación).
2. **Empieza cada conversación pidiendo que lea** `DECISIONS.md` y, si es trabajo de desarrollo, el método de este repositorio.
3. **Pídele que no invente** y que marque lo que no sabe. Exige fuentes para los datos externos.
4. **Decisiones explícitas:** cuando algo queda decidido en la conversación, pídele que lo registre en `DECISIONS.md` en el mismo paso.
5. **Un cambio, todo alineado:** cuando algo cambia, pídele que actualice todos los documentos afectados, no solo uno.
6. **Revisión independiente para el trabajo importante:** pide a otra sesión (o a un subagente) que revise sin haber escrito el trabajo.
7. **Las conversaciones largas se resumen** y pierden detalle: lo importante debe vivir en archivos, no solo en el chat.
8. **Claude Code trabaja en el repositorio; claude.ai trabaja en el diseño.** No los mezcles.
