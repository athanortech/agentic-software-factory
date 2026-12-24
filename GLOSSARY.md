**English** | [Español](docs/es/GLOSSARY.md)

# Glossary

| Term | Meaning |
|---|---|
| **Acceptance criteria** | A checkable condition that says when something is done right ("Given... when... then...") |
| **Acceptance test** | An automated test that checks the system meets an acceptance criterion. In the factory, acceptance tests are written before the code and protected by CODEOWNERS |
| **ADR** | Architecture Decision Record: a short document explaining one technical decision, the options considered and why one was chosen |
| **AGENTS.md** | Instructions file that coding agents read when they start working in a repository. `CLAUDE.md` plays the same role for Claude Code |
| **AI Architect / Reviewer** | The role that designs specifications, plans work packages, writes or reviews acceptance tests and reviews pull requests |
| **API** | The way two systems talk to each other |
| **Backlog** | The ordered list of pending work |
| **Branch** | A working copy of the code where a task is done without affecting `main` |
| **CI/CD** | Continuous integration (automated tests on every change) and continuous deployment (automated publishing) |
| **CODEOWNERS** | A file that assigns owners to paths in a repository. Changes to owned paths need the owner's review |
| **Coding Agent** | The role that implements scoped work packages and opens pull requests |
| **Commit** | A change saved in Git, with a message describing it |
| **Definition of Done** | The list of conditions that must hold before work counts as finished (`checklists/definition-of-done.md`) |
| **Dependency** | A third-party library used by the code |
| **Deploy** | Publishing a version to an environment |
| **Diff** | The set of lines added and removed by a change |
| **Exploratory prototype** | A short, disposable experiment, also called a spike, that answers one question before the specification is written (stage 3b) |
| **Functional specification** | The document that says exactly what the system does, without saying how it is programmed |
| **Git / GitHub** | Git stores the history of the code; GitHub hosts repositories and pull requests |
| **Human Lead** | The person who decides, approves stages and approves every merge |
| **Issue** | A GitHub ticket. In the factory, each work package is handed to the Coding Agent as an issue |
| **Log** | A record of what a system or agent did, used to investigate errors and events |
| **main** | The main branch: it always works and it is what gets released |
| **Mock / stub** | A fake replacement for a piece of code used in tests. Useful to isolate dependencies, dangerous when it replaces the code under test |
| **Pull request (PR)** | A request to merge a branch into `main`; this is where changes are tested and reviewed |
| **Quality Gate** | The combination of real end-to-end CI, protected acceptance tests and human merge approval |
| **Refactor** | Reorganizing code without changing what it does |
| **Repository** | The code folder with its full history |
| **Non-functional requirement** | How the system must behave (security, speed, availability), as opposed to what it does |
| **SAST** | Automated analysis of source code looking for security flaws |
| **SBOM** | Software Bill of Materials: the list of all software components included in a release |
| **SDLC** | Software Development Life Cycle: the stages of a project |
| **Secret** | A key, token or password. It never goes into the code |
| **SemVer** | The standard way to number versions: MAJOR.MINOR.PATCH |
| **Spec-driven development** | Writing specifications and acceptance criteria before code, and building against them |
| **Staging** | An environment identical to production, used for testing before release |
| **Test** | Code that checks that other code does what it should |
| **Work package (WP)** | A scoped assignment for a builder, with scope, acceptance criteria and tests |
