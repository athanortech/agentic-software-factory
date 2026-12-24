**English** | [Español](../docs/es/standards/06-documentation.md)

# Technical documentation

- **Architecture diagrams with the C4 model**, at four zoom levels: context (the system and who uses it), containers (applications, databases, services), components (parts inside each container) and code (only if needed).
- **Technical decisions as ADRs** ([`../templates/05-adr.md`](../templates/05-adr.md)): one per decision, numbered, superseded ones kept.
- **A repository README** that lets someone new install, run and test the system without asking.
- **APIs documented** with OpenAPI when the system exposes an API.
- **Diagrams stored as text** (Mermaid or similar) inside the repository, so they change together with the code.
- **Agent instructions** (`AGENTS.md` or `CLAUDE.md`) kept short and current; see [`../templates/07-agents-md-template.md`](../templates/07-agents-md-template.md).
