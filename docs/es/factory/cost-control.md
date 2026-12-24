[English](../../../factory/cost-control.md) | **Español**

# Control de costos: reglas para el Arquitecto IA / Revisor

1. **No escribir el código del WP.** Solo pruebas de aceptación cortas, el encargo y los comentarios de revisión.
2. **No ejecutar pruebas en local:** las ejecuta la CI. Lee el resultado con `gh pr checks` y, si falla, solo las últimas líneas del log (`gh run view <id> --log-failed | tail -40`). Dos excepciones: comprobar que una prueba de aceptación nueva falla antes de enviar el encargo, y romper el código a propósito, en pruebas de aceptación nuevas y en cambios críticos.
3. **No leer diffs completos.** Empieza con `--name-only`; después lee solo los archivos críticos.
4. **No vigilar ni consultar en bucle.** Deja el issue y termina el turno; revisa cuando el Líder humano lo pida. Nada de revisiones programadas, que gastan aunque no haya pasado nada.
5. **Envía las lecturas largas a un subagente con un modelo barato** que devuelva solo la conclusión (por ejemplo "¿este diff deja algún stub?"), en vez de cargar el archivo en la conversación principal.
6. **Respuestas cortas al Líder humano:** el estado y la decisión que le toca tomar, sin repetir lo que GitHub ya dice.
7. **Diseña en sesiones cortas, separadas de la construcción,** para no arrastrar contextos largos.
8. **Mide:** al cerrar cada WP, anota en el Backlog cuántas vueltas de corrección tomó. Si un proyecto promedia más de tres vueltas por WP, revisa el tamaño de los WP o la calidad de las pruebas. Cada mes, anota los tres números de [`metrics.md`](metrics.md).
9. **Mantén las sesiones frescas.** Cuando una sesión se ha hecho larga o una ejecución falló a mitad de camino, empieza una sesión nueva con el issue y los archivos relevantes, en vez de seguir en un contexto degradado.
