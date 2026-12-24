[English](../../../guides/existing-repository.md) | **Español**

# Adóptalo en un repositorio existente

No tienes que detener el producto ni documentar todo lo que ya hace. Primero pones las barreras, y después aplicas el método **solo a lo que cambia**.

## 1. Mira antes de tocar

Descarga AT-ASF con `git clone https://github.com/athanortech/agentic-software-factory.git` y ejecuta la revisión desde esa carpeta. `<repo>` es tu repositorio, como `owner/name`. La revisión es de solo lectura:

```bash
bash scripts/check-repo.sh --repo <repo>
```

Después pide a tu Arquitecto IA un panorama de una página. No necesita cambiar nada:

```
Lee este repositorio sin modificarlo. Dime en una página: qué hace el producto, cómo se prueba
hoy, qué no se prueba, cómo se despliega, qué rutas harían más daño si se rompen (dinero, datos
personales, accesos, migraciones) y si fusionar en main despliega automáticamente.
Cita los archivos. Marca lo que no pudiste confirmar.
```

**Listo cuando:** conoces tus rutas críticas y sabes si un merge despliega en producción.

## 2. Pon las barreras, una a la vez

| Orden | Qué | Cuidado |
|---|---|---|
| 1 | `CODEOWNERS`, contigo como dueño de todo y las rutas críticas por su nombre | Acuérdalo con el equipo: desde ahora, sus PR necesitan tu revisión |
| 2 | Los controles **Tests** y **Secrets**, obligatorios en `main` | Si la historia contiene un secreto real, **primero cámbialo**. Borrarlo del archivo no basta |
| 3 | Los demás controles, primero **solo informando** | Un proyecto antiguo puede mostrar cientos de hallazgos el primer día |
| 4 | Corregir o registrar los hallazgos, y después exigir los controles | Cada excepción tiene un motivo y una fecha de vencimiento |
| 5 | La cuenta del agente, con permiso Write | Antes de este paso, ningún agente trabaja en el repositorio |

El detalle está en [Instala la puerta de calidad](quality-gate-setup.md). En el paso 2, deja solo `Tests (pytest)` y `Secrets (gitleaks)` en la lista `contexts` de `branch-protection.json`; agrega los demás en el paso 4.

> Si las pruebas ya están fallando, arregla eso primero. Una CI que siempre está en rojo no la mira nadie.

## 3. Protege lo que hoy funciona

Antes de que un agente cambie código antiguo, escribe pruebas que registren **lo que hace ahora**, aunque no sea lo ideal. Se llaman pruebas de caracterización:

```
Para <módulo>, escribe pruebas que registren su comportamiento actual, incluidos los casos raros.
No cambies el código. Si algo parece un error, no lo corrijas: anótalo aparte.
Dime qué partes siguen sin cubrir.
```

Hazlo solo con el módulo que vas a cambiar. Hacerlo con todo el producto de una vez es lento y difícil de revisar.

**Listo cuando:** romper ese módulo a propósito hace fallar al menos una prueba.

## 4. Empieza el diseño desde hoy

- Crea `docs/DECISIONS.md` con las decisiones que **siguen vigentes**, aunque nadie las haya escrito en su momento. No reconstruyas la historia.
- Crea `AGENTS.md` desde la [plantilla](../templates/07-agents-md-template.md), con los comandos reales y las reglas críticas.
- Especifica solo lo que vas a cambiar. La especificación crece con cada paquete.

## 5. Haz un piloto

Elige una corrección **pequeña, real y sin urgencia**, fuera de las rutas críticas. Llévala por el [flujo del líder](../factory/lead-workflow.md) completo.

Al final responde tres preguntas: ¿la prueba encontró un problema real? ¿Cuántas veces volvió el PR? ¿Qué tuviste que explicar que debería estar en `AGENTS.md`?

**Listo cuando:** el piloto está fusionado y ajustaste lo que faltaba.

## 6. Amplíalo

Sigue con paquetes normales. Deja los críticos para cuando el equipo confíe en la puerta, no solo en el agente. Después de unos diez PR, mira las [métricas](../factory/metrics.md) y decide si vale la pena el siguiente nivel.

## Situaciones frecuentes

| Situación | Qué hacer |
|---|---|
| Fusionar en `main` despliega en producción | Primero separa las dos cosas: despliega en staging, y en producción con la aprobación de una persona |
| No hay ninguna prueba | Empieza con una prueba de punta a punta del recorrido principal |
| El repositorio usa rulesets en vez de protección de rama | También sirven, pero `check-repo.sh` no los lee: comprueba a mano los mismos puntos |
| Varios repositorios forman el producto | Instala la puerta en cada uno. Los contratos compartidos se deciden en un ADR |
| El equipo ya tiene su propio proceso | Consérvalo. Agrega lo que falta: pruebas antes del código, pruebas protegidas y evidencia |
| Alguien necesita una corrección urgente | El mismo camino, con un paquete más pequeño. Si hay que saltarse una barrera, registra quién, por qué y cuándo se repone |
