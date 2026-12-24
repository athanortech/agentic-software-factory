**English** | [Español](../docs/es/checklists/definition-of-done.md)

# Checklist: Definition of Done (per work package)

**Before the merge**
- [ ] It does what the package asks, no more and no less.
- [ ] Every acceptance criterion has its automated test and passes.
- [ ] The acceptance test is the one from the assignment, unchanged.
- [ ] CI is green, including real end-to-end tests (plus dependency, secret and static analysis checks).
- [ ] No skipped or disabled tests, and no stubs or TODOs in the requested work.
- [ ] No secrets or real personal data in the code.
- [ ] The PR was reviewed and approved by the Human Lead.
- [ ] README and CHANGELOG updated.
- [ ] Questions or decisions that came up are recorded in `DECISIONS.md`.

**After the merge**
- [ ] It was deployed to staging and works there. Until then, the package is not Done.
