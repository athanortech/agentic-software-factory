[English](../../../checklists/before-release.md) | **Español**

# Checklist: Antes de lanzar a producción

**Funcional**
- [ ] La prueba de aceptación oficial (la prueba funcional) da los resultados esperados en staging.
- [ ] El Líder humano aceptó el resultado.

**Seguridad**
- [ ] Revisión contra el OWASP Top 10:2025 sin hallazgos abiertos de severidad alta.
- [ ] Requisitos del nivel ASVS elegido verificados.
- [ ] Dependencias sin vulnerabilidades conocidas de severidad alta; SBOM generado.
- [ ] Secretos en el gestor de secretos; ninguno en el repositorio.
- [ ] Cifrado en tránsito y en reposo activado.
- [ ] Prueba de penetración externa (para productos que se venden a clientes).
- [ ] Cuentas de agentes y bots revisadas: mínimo privilegio, ninguna credencial vencida ni por vencer.

**Operación**
- [ ] Respaldos automáticos configurados y una restauración probada.
- [ ] Monitoreo y alertas activos.
- [ ] Plan para volver a la versión anterior.
- [ ] Versión etiquetada y CHANGELOG publicado.
- [ ] Documentación para usuarios lista.
