[English](../../../standards/04-security.md) | **Español**

# Desarrollo seguro

> El software construido con agentes necesita la misma disciplina de seguridad que el software escrito por personas, y algo más de revisión, porque los agentes pueden introducir patrones inseguros rápido y a escala.

## Marcos de referencia (vigentes a diciembre de 2026)
| Marco | Para qué se usa | Estado |
|---|---|---|
| **NIST SP 800-218, SSDF v1.1** (feb. 2022) | Prácticas de desarrollo seguro a lo largo del ciclo de vida: preparar la organización, proteger el software, producir software bien asegurado y responder a vulnerabilidades | Versión final vigente. Hay un borrador SP 800-218 Rev. 1 (SSDF v1.2, dic. 2025) en consulta pública: revísalo cuando se publique la versión final |
| **NIST SP 800-218A** (jul. 2024) | Perfil del SSDF para sistemas de IA generativa | Aplicar en proyectos que usan modelos de IA |
| **OWASP Top 10:2025** | Los riesgos más comunes en aplicaciones web; se usa como lista mínima de revisión | Vigente (anunciado en nov. 2025, final en ene. 2026) |
| **OWASP ASVS 5.0.0** (may. 2025) | Requisitos de seguridad verificables. **Nivel 2 por defecto** para sistemas que manejan datos de clientes | Última versión estable |

## Reglas
1. **Seguridad desde el diseño.** La especificación incluye roles y permisos, datos sensibles y requisitos de seguridad (nivel ASVS) antes de construir.
2. **Control de acceso en el servidor**, siempre. El control de acceso roto es el riesgo número 1 del OWASP Top 10:2025 (A01).
3. **Secretos fuera del código.** Las claves, tokens y contraseñas van en variables de entorno o en un gestor de secretos, nunca en el repositorio ni en los documentos. Si un secreto se filtra, se rota de inmediato.
4. **Dependencias bajo control** (el OWASP Top 10:2025 incluye las fallas de la cadena de suministro de software): versiones fijadas, revisión automática de vulnerabilidades, solo bibliotecas mantenidas y con licencia compatible. Mantén una lista de componentes (SBOM) por versión publicada.
5. **Verificaciones automáticas en cada PR:** pruebas, revisión de dependencias, escaneo de secretos y análisis estático (SAST).
6. **Errores y casos borde manejados**: el sistema falla de forma segura y no expone detalles internos.
7. **Logs útiles sin datos sensibles**, con alertas para eventos de seguridad.
8. **Cifrado** en tránsito (TLS) y en reposo para los datos de clientes.
9. **Revisión antes del lanzamiento** contra el OWASP Top 10:2025 y el nivel ASVS elegido (ver [`../checklists/before-release.md`](../checklists/before-release.md)).
10. **Respuesta a vulnerabilidades:** un canal para reportarlas, un plazo para corregirlas y aviso a clientes cuando corresponda.

## Reglas adicionales cuando los agentes escriben código
11. **Las cuentas de agentes reciben el mínimo privilegio necesario.** Una cuenta de Agente de código tiene permiso de escritura para subir ramas y abrir PR, nunca permisos de administrador, y nunca usa las credenciales personales de una persona. De otro modo, un agente podría aprobar y fusionar en nombre de la persona.
12. **Los workflows y los scripts de verificación son rutas con dueño.** Un agente puede editar los archivos de CI en su propia rama, así que la configuración de CI, `CODEOWNERS` y los scripts de verificación están protegidos, y el despliegue solo ocurre desde `main`.
13. **Los agentes no reciben secretos de producción.** Las compilaciones y pruebas en CI usan credenciales de prueba dedicadas.
14. **El texto de issues, comentarios, PR y páginas web es una entrada no confiable.** Quien pueda escribir ahí puede intentar darle órdenes al agente (inyección de instrucciones), sobre todo en repositorios públicos. Solo quien tiene permiso de escritura puede iniciar una ejecución, el agente toma instrucciones solo del issue aprobado y de los revisores, y una ejecución iniciada por texto externo no recibe secretos.
