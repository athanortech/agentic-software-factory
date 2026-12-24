# Security Policy

Athanor Tech SpA maintains `athanortech/agentic-software-factory`. We appreciate reports that help keep this repository and the teams that adopt it safe.

## Supported versions

Security fixes are applied to the latest release on the `main` branch.

| Version | Supported |
|---|---|
| 0.1.x | Yes |

## Reporting a vulnerability

Please do not open a public issue, pull request or discussion for a suspected vulnerability.

1. **Preferred channel:** GitHub Private Vulnerability Reporting, at [https://github.com/athanortech/agentic-software-factory/security/advisories/new](https://github.com/athanortech/agentic-software-factory/security/advisories/new).
2. **Alternative:** email [security@athanortech.net](mailto:security@athanortech.net).

## Scope

This repository contains documentation, templates, checklists, configuration examples and helper scripts. A report is in scope when it concerns:

- The scripts in `scripts/`, including `scripts/check-repo.sh`.
- The GitHub Actions workflows in `.github/workflows/`.
- Repository configuration files such as `.github/CODEOWNERS`.
- Templates, examples or guidance that could lead a team to expose secrets, weaken branch protection or run untrusted code unsafely.

Vulnerabilities in third-party tools mentioned in the documentation, such as coding agents, models or hosting platforms, should be reported to their respective vendors.

## What to include

- A short description of the issue and its potential impact.
- The file, and the version or commit, where you found it.
- Steps to reproduce, or a proof of concept if you have one.
- A suggested fix or mitigation, if you have one.

Please do not include real secrets, credentials or personal data in your report.

## Response targets

- We aim to acknowledge a report within 3 business days.
- We aim to share an initial assessment within 10 business days.
- We keep reporters informed while we prepare and publish a fix.

## Coordinated disclosure

We ask reporters to give us reasonable time to investigate and publish a fix before disclosing the issue publicly. Once a fix is available, we publish the details through a GitHub Security Advisory. We credit reporters who wish to be named, unless they prefer to remain anonymous.

Thank you for helping keep the project and its users safe.
