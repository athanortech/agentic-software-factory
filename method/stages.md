**English** | [Español](../docs/es/method/stages.md)

# The 9 stages of a project

> A software development life cycle (SDLC) for work done with AI agents. Each stage has a **deliverable** and a **gate**: you do not move to the next stage until the gate is met. Templates are in [`../templates/`](../templates/), and texts to paste into your AI assistant for each design stage are in [`../guides/design-prompts.md`](../guides/design-prompts.md).

| # | Stage | Question | Deliverable | Gate to move on | Who |
|---|---|---|---|---|---|
| 1 | **Vision** | What is it, for whom and why? | `01_Vision.md` | The Human Lead approves it | Human Lead decides; AI Architect writes |
| 2 | **Requirements** | What does each person who uses it need? | `02_Requirements.md` (actors, roles and user stories) | Every role has its stories; the Human Lead approves them | AI Architect proposes; Human Lead decides |
| 3 | **Validation** | Does the design hold up against a real case? | A simulated end-to-end functional test | Gaps found are fixed or recorded | AI Architect simulates; Human Lead reviews |
| 3b | **Exploratory prototype** (optional) | What do we need to see working before we can decide? | `Prototypes/<name>.md` with the answer | The question is answered and the decision is in `DECISIONS.md` | AI Architect proposes; Human Lead decides whether to do it |
| 4 | **Functional specification** | What exactly does it do? | `04_Specification/` (roles, data, states, flows, screens, rules, integrations), every rule with acceptance criteria | Nothing ambiguous, no contradictions; [Ready to build](../checklists/ready-to-build.md) checklist (design part) | AI Architect writes; Human Lead approves |
| 5 | **Technical architecture** | With what and how is it built? | `05_Architecture/` (components, technologies, deployment, security) and ADRs | Every technical decision has an approved ADR | AI Architect proposes; Human Lead decides |
| 6 | **Build plan** | In what order? | `06_Plan.md` with work packages ordered by dependency | Every package has scope, acceptance criteria and tests | AI Architect writes; Human Lead approves |
| 7 | **Build** | Is it built as specified? | Code in the repository, with tests, package by package | [Definition of Done](../checklists/definition-of-done.md) for each package | Coding Agent builds; AI Architect reviews; Human Lead approves merges |
| 8 | **Acceptance** | Does it work as designed? | The functional test from stage 3, now run against the real system | It produces the expected results | Coding Agent or AI Architect runs it; Human Lead approves |
| 9 | **Release and operation** | Is it ready to be used? | Published version, release notes, monitoring and backups | [Before release](../checklists/before-release.md) checklist | Coding Agent and Human Lead |

## Rules

- **Design first, build in dependency order.** The build order follows dependencies: what everything else uses comes first. The product is specified as a whole before construction starts, so packages are not reworked later because a missing part was never designed.
- **A change goes back to design.** If something new appears during construction, it is decided (`DECISIONS.md`), the specification is updated, and only then is it built.
- **One rule, one place.** Each rule is written once, in the specification, and other documents cite it by ID. This prevents contradictions.
- **The functional test is the official acceptance test.** The simulated case from stage 3 (files, data and expected results) is reused as the acceptance test in stage 8.
- **Design and build are separate sessions.** Stages 1 to 6 happen in design sessions with the AI Architect; stages 7 to 9 happen in the code repository. Keeping them apart keeps each context short and focused.
- **Nothing unspecified is invented.** If something is not specified, the agent stops and asks the Human Lead.
- **No stage is skipped.** If a deliverable from an earlier stage is missing, say so before going on.
- **If the method does not fit a case, propose the change** and record it as a lesson. Do not improvise in silence.
- **Technical decisions in batches.** Decisions that are easy to reverse are grouped and approved once a week. Those that are hard to reverse (database, provider, security, contracts between systems) are decided one by one before building.

## Exploratory prototype (stage 3b, optional)

Template: [`../templates/11-prototype.md`](../templates/11-prototype.md). The method assumes you can specify the product before building it. Sometimes a question can only be answered by seeing something work.

**When to use it**
- **It helps** when the doubt is about use ("will people understand this screen?") or technical ("does this integration answer in time?"), and being wrong would force you to redo the specification.
- **It does not help** with legal, security or architecture requirements that are already known. Specify those directly.

**Rules**
1. It answers **one** question, written before starting, together with the result that would change the design.
2. It takes **5 working days at most**. If that is not enough, the Human Lead decides whether to extend it or drop it.
3. It uses **synthetic data only**, with no secrets and no connection to real customer systems.
4. It lives in a separate repository named `proto-<project>-<topic>`. It is never released as a product.
5. **Its code does not move into the product.** What was learned does. The repository is archived at the end.
6. The Coding Agent can write it, or the AI Architect in a code session. It does not go through the factory.
7. It does not need to follow [`../standards/`](../standards/), except for secrets and synthetic data.

A prototype is not a minimum viable product: it is not delivered or improved. It answers a question and is discarded.

## References

- Requirements: ISO/IEC/IEEE 29148 (requirements engineering), used as a guide, not as a certification.
- User stories and acceptance criteria: "As a... I want... so that..." and "Given... when... then..." (Gherkin).
- Architecture: the C4 model for diagrams and Architecture Decision Records (ADR).
- Security across the life cycle: NIST SSDF (see [`../standards/04-security.md`](../standards/04-security.md)).
