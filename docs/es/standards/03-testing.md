[English](../../../standards/03-testing.md) | **Español**

# Pruebas

## Tipos de prueba (pirámide de pruebas)
| Tipo | Qué prueba | Cuántas |
|---|---|---|
| **Unitaria** | Una función o regla aislada (por ejemplo, el cálculo de un puntaje de riesgo) | Muchas, rápidas |
| **De integración** | Dos piezas funcionando juntas (por ejemplo, el sistema y su base de datos, o una llamada a otro servicio) | Varias |
| **De punta a punta** | Un flujo completo como lo ejecutaría un usuario | Pocas, las importantes |
| **De aceptación** | Que el sistema cumple los criterios de aceptación de la especificación | Una por criterio; incluye la prueba funcional oficial |

## Reglas
1. **Cada regla de negocio con ID tiene al menos una prueba automática** que la verifica. La prueba cita el ID (por ejemplo, `test_R004_confidentiality_floor`).
2. **Cada error corregido deja una prueba** que lo habría detectado.
3. **Las pruebas corren solas en cada PR** (integración continua, por ejemplo GitHub Actions). Si fallan, no se integra nada.
4. **Los datos de prueba son sintéticos** y están marcados como tales. Nunca datos reales de clientes.
5. **La prueba funcional del diseño (etapa 3) se automatiza** y se convierte en la prueba de aceptación oficial (etapa 8).
6. La cobertura es una señal, no una meta: lo que importa es que las reglas estén probadas.

## Reglas para pruebas escritas por agentes
7. **Las pruebas de aceptación se escriben antes del código**, por el Arquitecto IA / Revisor, o por el Agente de código en un issue aparte de "solo pruebas" cuyo PR se revisa y aprueba primero, pero no se fusiona: las pruebas aprobadas se copian en el issue del código, porque solas dejarían la CI en rojo.
8. **Una prueba de aceptación mide el resultado real de punta a punta.** Debe fallar con el código anterior al cambio y pasar después. Una prueba que pasa porque se inyectó el valor esperado, o porque se simuló con un mock el código bajo prueba, no cuenta.
9. **Las pruebas de aceptación existentes están protegidas** por `CODEOWNERS`. Si cambia la especificación, la prueba se cambia en su propio issue, después de actualizar la decisión y la especificación, y la aprueba el Líder humano. En cualquier otro PR, una prueba de aceptación modificada se rechaza.
10. **Las pruebas saltadas no cuentan como verde.** Las marcas nuevas `skip`, `xfail` o equivalentes en un PR se tratan como falla, salvo que el Líder humano las haya aprobado.
11. **La configuración de las pruebas se protege igual que las pruebas.** Archivos como `conftest.py`, `pytest.ini`, `jest.config.*` o la sección de pruebas de `pyproject.toml` pueden saltar o reemplazar todas las pruebas sin tocar ninguna. Están en `CODEOWNERS`, y un PR que agrega o cambia uno es crítico.
12. **Se demuestra que cada prueba de aceptación nueva detecta una falla.** Cuando ya existe el código, el revisor rompe la función a propósito, en una copia que no se sube, y confirma que la prueba falla. Si igual pasa, la prueba no mide la regla y hay que corregirla primero.
13. **Lo que no corrió no está aprobado.** Un control cancelado, saltado o cortado es un vacío, no un verde. En GitHub, un trabajo saltado por una condición (`if:`) informa éxito, así que los trabajos obligatorios no llevan condiciones que puedan saltarlos, y el revisor comprueba que de verdad corrieron.
14. **Una prueba inestable no sirve de criterio.** Cada prueba de aceptación nueva corre dos veces con el mismo código. Si el resultado cambia, la prueba se corrige antes de usarla.
15. **Los cambios críticos llevan un caso oculto.** El revisor prueba un caso de la misma regla escrita que no estaba en el issue. Si falla, puede que el agente haya programado solo para la prueba que veía. El caso nunca agrega un requisito nuevo, y después se suma a las pruebas de aceptación.
16. **Un servicio simulado se comprueba contra el real.** Las pruebas pueden simular un servicio externo, pero al menos una comprobación corre contra el servicio real, o su ambiente de pruebas, antes de aceptar el cambio. Si la simulación acepta lo que el real rechaza, todas las pruebas pasan y el producto igual falla.
