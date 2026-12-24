**English** | [Español](../docs/es/checklists/ready-to-build.md)

# Checklist: Ready to build (before handing work to a Coding Agent)

**Design**
- [ ] Vision approved.
- [ ] Every role has its user stories with acceptance criteria.
- [ ] The simulated functional test was done and its gaps are resolved or recorded in the backlog.
- [ ] Specification complete: roles and permissions, data, states, flows, screens, rules, integrations, notifications, non-functional requirements.
- [ ] Every rule is written once and has an ID.
- [ ] No contradictions between documents (reviewed by a session that did not write them).
- [ ] No open items in `DECISIONS.md` that affect what will be built.
- [ ] If there was a prototype, its decision is in `DECISIONS.md` and its code is not reused.

**Technical**

> Exception: the pilot and the work package that installs the Quality Gate can start without the last two items. The reviewer reads both in full.

- [ ] Architecture defined and its decisions recorded in approved ADRs.
- [ ] Security level decided (OWASP ASVS 5.0 level 2 by default).
- [ ] Plan with work packages ordered by dependency, each with scope, criteria and tests, each small enough for one assignment.
- [ ] Repository created with README, AGENTS.md, .gitignore and `main` protection.
- [ ] Quality Gate installed: real end-to-end CI, `tests/acceptance/` protected by CODEOWNERS, merges approved by the Human Lead.
- [ ] The [automated controls](../standards/07-automated-controls.md) run and `main` requires them.
