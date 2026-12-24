[English](../../../checklists/definition-of-done.md) | **Español**

# Checklist: Definición de terminado (por paquete de trabajo)

**Antes del merge**
- [ ] Hace lo que pide el paquete, ni más ni menos.
- [ ] Cada criterio de aceptación tiene su prueba automática y pasa.
- [ ] La prueba de aceptación es la del encargo, sin cambios.
- [ ] La CI está en verde, incluidas las pruebas reales de punta a punta (más las verificaciones de dependencias, secretos y análisis estático).
- [ ] Sin pruebas saltadas o desactivadas, y sin stubs ni TODO en lo pedido.
- [ ] Sin secretos ni datos personales reales en el código.
- [ ] El PR fue revisado y aprobado por el Líder humano.
- [ ] README y CHANGELOG actualizados.
- [ ] Las preguntas o decisiones que surgieron quedaron registradas en `DECISIONS.md`.

**Después del merge**
- [ ] Se desplegó en staging y funciona ahí. Hasta entonces, el paquete no está terminado.
