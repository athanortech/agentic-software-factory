[English](../../../checklists/ready-to-build.md) | **Español**

# Checklist: Listo para construir (antes de entregar trabajo a un Agente de código)

**Diseño**
- [ ] Visión aprobada.
- [ ] Cada rol tiene sus historias de usuario con criterios de aceptación.
- [ ] Se hizo la prueba funcional simulada y sus brechas están resueltas o registradas en el backlog.
- [ ] Especificación completa: roles y permisos, datos, estados, flujos, pantallas, reglas, integraciones, notificaciones, requisitos no funcionales.
- [ ] Cada regla está escrita una sola vez y tiene ID.
- [ ] Sin contradicciones entre documentos (revisadas por una sesión que no los escribió).
- [ ] Sin puntos abiertos en `DECISIONS.md` que afecten lo que se va a construir.
- [ ] Si hubo prototipo, su decisión está en `DECISIONS.md` y su código no se reutiliza.

**Técnico**

> Excepción: el piloto y el paquete de trabajo que instala la puerta de calidad pueden empezar sin los dos últimos puntos. El revisor lee ambos completos.

- [ ] Arquitectura definida y sus decisiones registradas en ADR aprobados.
- [ ] Nivel de seguridad decidido (OWASP ASVS 5.0 nivel 2 por defecto).
- [ ] Plan con paquetes de trabajo ordenados por dependencias, cada uno con alcance, criterios y pruebas, y cada uno lo bastante pequeño para un solo encargo.
- [ ] Repositorio creado con README, AGENTS.md, .gitignore y protección de `main`.
- [ ] Puerta de calidad instalada: CI real de punta a punta, `tests/acceptance/` protegido por CODEOWNERS y merges aprobados por el Líder humano.
- [ ] Los [controles automáticos](../standards/07-automated-controls.md) corren y `main` los exige.
