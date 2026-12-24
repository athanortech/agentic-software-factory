**English** | [Español](../docs/es/checklists/before-release.md)

# Checklist: Before releasing to production

**Functional**
- [ ] The official acceptance test (the functional test) gives the expected results in staging.
- [ ] The Human Lead accepted the result.

**Security**
- [ ] Review against OWASP Top 10:2025 with no open high-severity findings.
- [ ] Requirements of the chosen ASVS level verified.
- [ ] Dependencies without known high-severity vulnerabilities; SBOM generated.
- [ ] Secrets in the secrets manager; none in the repository.
- [ ] Encryption in transit and at rest enabled.
- [ ] External penetration test (for products sold to customers).
- [ ] Agent and bot accounts reviewed: least privilege, no credential expired or about to expire.

**Operations**
- [ ] Automatic backups configured and a restore tested.
- [ ] Monitoring and alerts active.
- [ ] Rollback plan to the previous version.
- [ ] Version tagged and CHANGELOG published.
- [ ] User documentation ready.
