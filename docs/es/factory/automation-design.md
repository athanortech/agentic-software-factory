[English](../../../factory/automation-design.md) | **Español**

# Diseña la automatización

> Para el nivel 4 del [camino de adopción](../guides/README.md#los-cuatro-niveles-de-adopción). Este repositorio no trae la automatización. Este documento dice cómo debe comportarse y cómo demostrarlo, sea cual sea la herramienta con que la construyas.

No empieces por aquí. Primero completa varios paquetes lanzando el agente a mano. Si el encargo, la prueba o la revisión no funcionan a mano, automatizarlos solo acelera los errores.

## Las partes

| Parte | Qué hace | Qué no debe hacer |
|---|---|---|
| **Runner de código** | Convierte un issue etiquetado en un PR en borrador | Fusionar, o decidir lo que no se especificó |
| **Runner de correcciones** | Lleva los comentarios del revisor a la misma rama | Abrir otro PR |
| **Runner de revisión** (opcional) | Deja una primera revisión en el PR | Aprobar |
| **Registro de estado** | Recuerda qué se tomó, en qué intento y con qué resultado | Vivir solo en memoria |
| **Gateway de modelos** (recomendado) | Un solo acceso a los modelos, con límites y costo por ejecución | Guardar claves en los repositorios |

## La vida de un issue

```mermaid
stateDiagram-v2
    state "Listo" as Ready
    state "En espera" as Waiting
    state "En ejecución" as Running
    state "En revisión" as InReview
    state "Reintentando" as Retrying
    state "Fallido" as Failed
    state "Corrigiendo" as Correcting
    [*] --> Ready: etiqueta puesta por una cuenta autorizada
    Ready --> Waiting: depende de un issue abierto
    Waiting --> Ready: dependencia cerrada
    Ready --> Running: se registra y después se inicia
    Running --> InReview: PR confirmado en GitHub
    Running --> Retrying: fallo temporal
    Retrying --> Running: sesión nueva
    Running --> Failed: sin PR
    Retrying --> Failed: límite alcanzado
    InReview --> Correcting: cambios pedidos
    Correcting --> InReview: commit nuevo
    InReview --> [*]: fusionado por el Líder humano
    Failed --> [*]: comentario y etiqueta en el issue
```

## Un ciclo, paso a paso

1. **Lee** los issues abiertos que tienen la etiqueta de disparo.
2. **Comprueba quién puso la etiqueta.** Si la cuenta no tiene permiso de escritura, ignora el issue.
3. **Descarta** los ya registrados, los que tienen un PR abierto o fusionado y los que esperan otro issue. Vuelve a leer el issue justo antes de empezar: puede haberse cerrado hace un segundo.
4. **Registra primero, inicia después.** Si el proceso muere en medio, el issue aparece como iniciado y no se construye dos veces.
5. **Inicia el agente** en un entorno limpio, con la cuenta del agente, solo las herramientas que necesita, credenciales de prueba, un límite de tiempo y un límite de salida.
6. **Comprueba el resultado en GitHub.** ¿Hay un PR, en la rama esperada y con commits? El mensaje del agente no cuenta.
7. **Registra e informa.** Con un PR, enlázalo. Sin un PR, comenta el motivo y agrega la etiqueta de fallo.

## Reglas que evitan los errores caros

1. **Clasifica el fallo antes de reintentar.** Por un límite de uso vale la pena esperar. Un filtro de contenido o un mal encargo van a fallar otra vez.
2. **Reintenta en una sesión nueva**, un número pequeño y fijo de veces. Recomendamos un reintento.
3. **Limita las ejecuciones simultáneas**, por repositorio y en total.
4. **Pon un gasto máximo por día** en el gateway, no solo una alerta.
5. **Trata el texto de afuera como datos.** Los comentarios de cuentas sin permiso de escritura no llegan al agente. Ver la [regla 14](../standards/04-security.md).
6. **Un fallo, un aviso.** Repetirlo cada cinco minutos enseña a ignorarlo.
7. **Respalda el registro** antes de actualizar la automatización, y restáuralo después.
8. **La automatización también es un producto.** Tiene su propio repositorio, pruebas, CI y `main` protegida. No se modifica a sí misma sin la aprobación de una persona.

## Demuéstralo antes de confiar

Usa un repositorio de prueba y un issue trivial. Provoca cada situación:

| Provoca | Qué debe pasar |
|---|---|
| Poner la etiqueta en un issue | Una ejecución, un PR en borrador, abierto por la cuenta del agente |
| Correr dos ciclos seguidos | No inicia una segunda ejecución |
| Reiniciar el proceso durante una ejecución | El issue no se pierde ni se duplica |
| Etiquetar un issue que depende de otro abierto | Espera |
| Cortar el modelo a la mitad | Un reintento en una sesión nueva; después, un comentario y la etiqueta de fallo |
| Hacer que el agente termine sin PR | Se informa como fallo, no como éxito |
| Comentar desde una cuenta sin permiso | Se ignora |
| Marcar la revisión como fallida | Corrige en la misma rama |
| Fusionar el PR mientras el runner lee los issues | El issue no se toma de nuevo |
| Intentar fusionar con la cuenta del agente | GitHub se niega |

**Listo cuando:** los diez casos se comportan como se espera, y dejaste escrito cómo detener todo con una sola acción.

## Qué mirar cada semana

- Ejecuciones fallidas, y si cada una tuvo su aviso.
- Costo por parte: programar, clasificar y revisar.
- Fechas de vencimiento de las credenciales.
- Issues que llevan "en ejecución" más que el límite de tiempo.

Los números del mes están en [`metrics.md`](metrics.md). La configuración que usamos como referencia está en [Claude con OpenHands y GitHub](../implementations/claude-openhands-github/README.md).
