**English** | [Español](docs/es/CONTRIBUTING.md)

# Contributing

Thanks for helping improve the AT-ASF (Athanor Tech Agentic Software Factory). This project is documentation, templates and small scripts, so most contributions are Markdown changes plus, where useful, workflow files or scripts.

## What we are looking for

- **Reference implementations for other tools.** Profiles showing how roles map to Cursor, Codex, Aider, Copilot coding agent, Gemini CLI or others, following the structure of `implementations/`.
- **Guides for other platforms.** GitLab merge requests, CODEOWNERS and protected branches; Bitbucket; self-hosted forges.
- **CI templates for the Quality Gate.** GitHub Actions workflows for more languages (Node.js, Go, Java), with the same controls as `examples/quality-gate/ci-python.yml` and real end-to-end tests.
- **Language-specific examples.** Sample work packages with protected acceptance tests in languages other than Python.
- **Factory metrics.** Simple ways to track first-pass acceptance rate, review rounds per work package and cost per merged PR.
- **Method improvements backed by experience.** If a rule did not work for you, or a failure mode is missing from `factory/lessons-learned.md`, tell us what happened and what barrier fixed it.

## Ground rules

1. **Keep the core tool-agnostic.** Use the generic roles (Human Lead, AI Architect / Reviewer, Coding Agent) in `method/`, `templates/`, `standards/`, `checklists/` and `factory/`. Tool-specific material goes under `implementations/<tool-or-setup>/`.
2. **Keep it practical.** Prefer rules that can be checked: a test, a CI step, a CODEOWNERS entry, a checklist question.
3. **No secrets or private data.** Do not include IP addresses, hostnames, credentials, internal repository names or customer data in examples. Use placeholders such as `owner/name` or `<bot-user>`.
4. **Write in plain English.** Short sentences, direct wording, no marketing language. If you change an English document, update its Spanish version in `docs/es/` too (or the other way around). CI checks that both exist and have the same headings.
5. **One change per pull request.** Small PRs get reviewed faster.

## How to contribute

1. Open an issue describing the change, or pick one labeled `good first issue` or `help wanted`. Wait for a quick agreement on scope before writing a large change.
2. Fork the repository and create a branch from `main`: `docs/gitlab-guide`, `feat/go-sample`.
3. Make the change. If it adds or changes a command in a guide, run it first. Check that relative links between files still work.
4. If you change `scripts/check-repo.sh`, run `bash -n scripts/check-repo.sh` and, if available, `shellcheck scripts/check-repo.sh`.
5. Open a pull request that says what changed, why, and which issue it closes.

## Reporting a problem

Open an issue with the file path, what is unclear or wrong, and what you expected. For security problems, do not open a public issue: follow [`SECURITY.md`](SECURITY.md).

## License

By contributing, you agree that your contributions are licensed under the [MIT License](LICENSE).
