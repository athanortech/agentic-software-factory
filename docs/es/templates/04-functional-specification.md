# Especificación funcional - <Proyecto>

> Plantilla. Etapa 4. Se divide en un archivo por sección dentro de `04_Specification/`. **Cada regla se escribe una sola vez aquí**, y los demás documentos la citan por su ID.

## 01_Roles_and_permissions.md
Por rol: qué ve, qué crea, qué cambia y qué aprueba. Una tabla rol x acción.

## 02_Data_model.md
Por entidad: campos, tipo, si es obligatorio, quién lo llena, de dónde viene. Relaciones entre entidades.

## 03_States_and_transitions.md
Por entidad con estados: la lista de estados y una tabla **estado actual -> evento -> estado nuevo -> quién lo dispara -> condición**.

## 04_Flows.md
Paso a paso de cada proceso, con quién hace cada paso y qué pantalla usa.

## 05_Screens.md
Por pantalla: el rol que la usa, qué muestra, qué acciones tiene y qué regla aplica cada acción. Enlace a la maqueta.

## 06_Rules.md
Reglas de negocio con ID (R-001...) y criterios de aceptación.

## 07_Integrations.md
Por sistema externo: qué se envía, qué se recibe, cuándo y qué pasa si falla.

## 08_Notifications.md
Qué aviso, a quién, cuándo y por qué canal.

## 09_Non_functional_requirements.md
Seguridad, rendimiento, disponibilidad y privacidad, con valores medibles.
