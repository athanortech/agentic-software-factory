**English** | [Español](../docs/es/standards/05-environments-and-deployment.md)

# Environments, configuration, deployment and operations

## Three environments
| Environment | Purpose | Data |
|---|---|---|
| **Development** (local) | Build and test while programming | Synthetic |
| **Staging** | A faithful copy of production for the acceptance test | Synthetic |
| **Production** | What customers use | Real |

Nothing reaches production without going through staging.

## Configuration: The Twelve-Factor App
- The same code runs in all three environments; what changes is the **configuration**, which lives in environment variables.
- Dependencies are declared explicitly (a dependency file with pinned versions).
- External services (database, other internal services, email) are connected through configuration and can be replaced.
- Logs are written as an event stream and sent to a central system.

## Continuous integration and deployment (CI/CD)
- **CI:** tests and security checks run automatically on every PR.
- **CD:** merging into `main` deploys to staging automatically; deploying to production requires the Human Lead's approval.
- Infrastructure as code and containers are used where appropriate, so environments are reproducible (a technical decision for each project, recorded in an ADR).

## Release
1. The [Before release](../checklists/before-release.md) checklist is complete.
2. The version is tagged (`vX.Y.Z`) and the CHANGELOG is updated.
3. There is a rollback plan if something fails.
4. Users are notified if there are visible changes.

## Operations
- **Automatic backups**, with periodic restore tests (a backup that was never restored is not tested).
- **Monitoring** of availability, errors and usage, with alerts.
- **Security updates** for dependencies and servers within a defined deadline.
