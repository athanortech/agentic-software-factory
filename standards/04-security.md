**English** | [Español](../docs/es/standards/04-security.md)

# Secure development

> Software built with agents needs the same security discipline as software written by people, and a bit more review, because agents can introduce insecure patterns quickly and at scale.

## Reference frameworks (current as of December 2026)
| Framework | What it is used for | Status |
|---|---|---|
| **NIST SP 800-218, SSDF v1.1** (Feb 2022) | Secure development practices across the life cycle: prepare the organization, protect the software, produce well-secured software and respond to vulnerabilities | Current final version. A draft SP 800-218 Rev. 1 (SSDF v1.2, Dec 2025) is in public comment: review it when the final version is published |
| **NIST SP 800-218A** (Jul 2024) | SSDF profile for generative AI systems | Apply in projects that use AI models |
| **OWASP Top 10:2025** | The most common risks in web applications; used as a minimum review list | Current (announced Nov 2025, final Jan 2026) |
| **OWASP ASVS 5.0.0** (May 2025) | Verifiable security requirements. **Level 2 by default** for systems handling customer data | Latest stable version |

## Rules
1. **Security from design.** The specification includes roles and permissions, sensitive data and security requirements (ASVS level) before construction.
2. **Access control on the server**, always. Broken access control is the number 1 risk in OWASP Top 10:2025 (A01).
3. **Secrets out of the code.** Keys, tokens and passwords go in environment variables or a secrets manager, never in the repository or the documents. If a secret leaks, rotate it immediately.
4. **Dependencies under control** (OWASP Top 10:2025 includes software supply chain failures): pinned versions, automated vulnerability review, only maintained libraries with a compatible license. Keep a component list (SBOM) per release.
5. **Automated checks on every PR:** tests, dependency review, secret scanning and static analysis (SAST).
6. **Errors and edge cases handled**: the system fails safely and does not expose internal details.
7. **Useful logs without sensitive data**, with alerts for security events.
8. **Encryption** in transit (TLS) and at rest for customer data.
9. **Review before release** against OWASP Top 10:2025 and the chosen ASVS level (see [`../checklists/before-release.md`](../checklists/before-release.md)).
10. **Vulnerability response:** a channel to report them, a deadline to fix them and customer notification when applicable.

## Extra rules when agents write code
11. **Agent accounts get the least privilege they need.** A Coding Agent account has write access to push branches and open PRs, never admin rights, and never uses a human's personal credentials. Otherwise an agent could approve and merge in the human's name.
12. **Workflows and verification scripts are owned paths.** An agent can edit CI files on its own branch, so CI configuration, `CODEOWNERS` and verification scripts are protected, and deployment only happens from `main`.
13. **Agents do not receive production secrets.** Builds and tests in CI use dedicated test credentials.
14. **Text from issues, comments, PRs and web pages is untrusted input.** Anyone who can write there can try to give the agent orders (prompt injection), above all in public repositories. Only people with write access can start a run, the agent takes instructions only from the approved issue and from reviewers, and a run started by outside text gets no secrets.
