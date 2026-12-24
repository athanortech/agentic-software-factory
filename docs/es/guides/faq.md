[English](../../../guides/faq.md) | **Español**

# Preguntas frecuentes

## Antes de decidir

**¿Es un programa que se instala?**
No. Es un método, plantillas, una CI que puedes copiar y un script que revisa un repositorio. Las herramientas de IA las pones tú.

**¿Necesito saber programar?**
Para diseñar, decidir y aprobar, no. Para instalar la puerta de calidad y juzgar un riesgo técnico, necesitas poder seguir comandos o contar con alguien que pueda. Si tu producto maneja dinero, datos de salud o datos personales, haz que lo revise un profesional antes de lanzarlo.

**¿Es solo para Claude y OpenHands?**
No. Son las herramientas de nuestra configuración de referencia. Los roles, las plantillas y la puerta sirven con cualquier asistente y cualquier agente de código. Los scripts y la CI están escritos para GitHub.

**¿Tiene sentido en un proyecto pequeño?**
Sí, si lo va a usar alguien más que tú. Escribe media página por etapa y conserva la puerta. Para un script que usarás una vez, es demasiado.

**¿En qué se diferencia de pedirle a un agente que construya la aplicación?**
En quién decide que funciona. Aquí el agente no escribe su propio examen: la prueba de aceptación existe antes que el código, la escribió o aprobó otro, y el agente no puede fusionar un cambio en ella.

## Costo y modelos

**¿Cuánto voy a ahorrar?**
No prometemos una cifra. Depende de tus modelos, del tamaño de los paquetes y de cuántas veces vuelven. Mide tu propio caso con [las tres métricas](../factory/metrics.md), y no saques conclusiones con menos de diez PR.

**¿Necesito dos modelos?**
No. Puedes empezar con uno para todo, siempre que la sesión que revisa no sea la que escribió el código. La idea de separarlos es gastar el modelo caro solo donde importa su criterio.

**¿Qué modelo uso para escribir código?**
El más económico que pase tu piloto. Pruébalo con un paquete real de tu proyecto: algunos proveedores cortan respuestas que mencionan seguridad o datos personales.

**¿Necesito un servidor?**
No para los niveles 1 a 3 del [camino de adopción](README.md#los-cuatro-niveles-de-adopción). Solo la fábrica automática necesita un lugar donde correr.

## Trabajar con el método

**¿Por qué el agente necesita su propia cuenta?**
Porque GitHub no permite que alguien apruebe su propio PR, y porque necesitas saber quién hizo qué. Con tu cuenta, un agente podría aprobar en tu nombre.

**Trabajo en solitario. ¿Quién aprueba lo que escribo yo?**
Nadie puede, con la protección que recomendamos. Deja que la cuenta del agente abra los PR y apruébalos con la tuya. Si escribes código tú, agrega a una segunda persona como dueña en `CODEOWNERS` y pídele que lo revise.

**¿El agente puede escribir las pruebas de aceptación?**
Sí, en un encargo aparte que contenga solo las pruebas. Tú o tu Arquitecto IA las aprueban antes de pedir el código.

**¿Y si la especificación estaba equivocada?**
Vuelve al diseño: decide, escríbelo en `DECISIONS.md`, actualiza la especificación y después cambia la prueba en su propio issue. No lo arregles solo en el código.

**¿Qué hago si el agente se equivoca tres veces?**
Detente. Lo habitual es que el paquete sea demasiado grande o esté mal explicado. Divídelo, o haz que lo escriba otro. Ver el [flujo del líder](../factory/lead-workflow.md).

**¿Puedo saltarme una etapa?**
Puedes hacerla corta, no saltártela. Una etapa de media página igual obliga a tomar una decisión.

**¿Este repositorio pasa su propio `check-repo.sh`?**
No del todo. Es documentación, así que no tiene producto, `AGENTS.md` ni pruebas de aceptación propias. Su CI comprueba lo que sí tiene: enlaces, los dos idiomas, el script, el ejemplo y los secretos.

## Seguridad y datos

**¿AT-ASF envía mis datos a alguna parte?**
No. No tiene telemetría. `check-repo.sh` solo lee GitHub, con tu sesión. Tus herramientas de IA sí reciben lo que les das: revisa sus condiciones.

**¿Qué no debo darle nunca a un agente?**
Credenciales de producción, datos reales de clientes ni tu sesión personal. Ver [desarrollo seguro](../standards/04-security.md).

**¿Garantiza código seguro?**
Ningún método puede. Reduce el riesgo y deja evidencia. Para un producto en uso, agrega la revisión de [Antes de lanzar](../checklists/before-release.md).

**¿Puedo usarlo en un producto comercial?**
Sí. La [licencia MIT](../../../LICENSE) lo permite. Viene sin garantía.
