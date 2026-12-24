**English** | [Español](README.es.md)

# AT-ASF (Athanor Tech Agentic Software Factory)

**Design and control with a frontier model. Code and test in parallel with economical agents and models. Save credits without losing control of your software.**

This is a method, a set of templates and an operating guide. It is not a program you install.

Maintained by **Athanor Tech**. MIT licensed.

## What this project is and what problem it solves

Anyone trying to build serious software with AI coding agents quickly runs into two walls:

1. **Doing everything with a frontier model (such as Claude) burns credits and budget in days**, because writing repetitive code, fixing details and running tests takes a large share of the tokens.
2. **Delegating directly to cheaper models or autonomous agents without a method ends in chaos**: the agent drifts on long tasks, invents requirements nobody asked for, breaks files outside scope, or even ships fake tests and incomplete stubs with a green CI.

**AT-ASF** (*Athanor Tech Agentic Software Factory*) solves both problems together. It is an open software engineering method and a practical operating guide for an **AI agent software factory**, born from real projects at **Athanor Tech**.

Its core principle is simple and practical: **separate the brain that designs and reviews from the hands that write code.**

- **On one side**, a strong reasoning model (such as Claude) handles the high-value thinking: designing the system, writing unambiguous specifications, breaking work into small work packages, writing acceptance tests before any code exists, and reviewing each pull request in minutes.
- **On the other side**, a factory running [**OpenHands**](https://github.com/OpenHands/OpenHands), an open source platform for coding agents (or a similar tool), powered by **one or more economical models**, picks up those work packages through GitHub issues, writes the code, runs tests, and opens pull requests.
- **In the middle**, a **strict Quality Gate in GitHub** makes shortcuts by the coding agents much harder and keeps them visible: acceptance tests are protected by `CODEOWNERS`, CI runs the real system end to end, and only the Human Lead approves every merge.

**The practical result:** frontier model credits go to design and review instead of repetitive code (inside the factory, automatic review can cost more than the code, so choose those models carefully too), the work follows public industry references (NIST SSDF, OWASP, C4, ADR), and one technical lead or a small team can move several software projects forward in parallel without writing every line of code by hand.

We hit this on a real project: an agent delivered a pull request with a green CI, but the steps it implemented were stubs and its tests injected the expected result instead of running the system. Nothing in the pipeline noticed. In other runs, the agent's report marked as passing tests that did not cover the bug. That is why every rule in this repository starts from one assumption: **an agent's report is not evidence.** Evidence is a test written or approved, before the code exists, by someone other than the agent that builds it, running against the real system, in CI, reviewed by someone who did not write the code, and merged by a human.

## What you get in this repository

This repository gives you the method, the templates and the operating guide, ready to copy and apply to your own repositories:

- **A 9-stage end-to-end method** (Vision, Requirements, Validation, Functional Specification, Technical Architecture, Build Plan, Build, Acceptance, and Release), each with a deliverable and an approval gate.
- **An agent factory operating guide:** how to run one shared factory serving multiple repositories, how to onboard a new project, how to write scoped issues that keep agents on track, how to review PRs while keeping reviewer token spend low, and 13 lessons from real projects.
- **Two concrete reference implementations:**
  - [`implementations/claude-openhands-github/`](implementations/claude-openhands-github/README.md): Claude Code as AI Architect and Reviewer, OpenHands with economical models as Coding Agents, coordinated through GitHub.
  - [`implementations/claude-code/`](implementations/claude-code/): Claude in claude.ai as architect and Claude Code as builder.
- **Ready-to-copy templates, standards, and checklists:** vision, decision log (`DECISIONS.md`), requirements, specification, ADR, work packages, `AGENTS.md`, testing and secure development standards, and checklists for ready-to-build and pre-release.
- **An executable example and ready-to-run tooling:** a real Python work package with protected acceptance tests ([`examples/sample-work-package/`](examples/sample-work-package/)) and a read-only script ([`scripts/check-repo.sh`](scripts/check-repo.sh)) that shows in seconds which pieces of the Quality Gate are missing in a GitHub repository. It does not prove that CI really tests the product.

## What is not included

- **The automation that connects GitHub with your coding agent.** We describe what it must do, not its code. See [what you need to build](implementations/claude-openhands-github/README.md#what-you-need-to-build).
- **Models, accounts or credits.** You bring your own.

You can use the method, the templates and the Quality Gate without any of this, and launch your coding agent by hand.

## The method in five rules

1. **Design before coding.** All functional and technical design is written in the project folder before touching code.
2. **Clear, separated roles.** The Human Lead decides and approves every merge; the AI Architect designs, specifies, and reviews; Coding Agents build and test.
3. **Every decision is written down (`DECISIONS.md`).** If it is not written, it is not decided; no agent invents requirements silently.
4. **An agent's report is not evidence.** Every rule gets an ID and real acceptance tests, written or approved by someone else before the code exists. The Coding Agent cannot merge a change to them.
5. **Every change goes back to design.** If a new requirement or adjustment appears during construction, it is decided and updated in the specification before changing code.

## Where to start

| If you want to... | Start here |
|---|---|
| Understand the 9 stages and launch a new project | [`method/stages.md`](method/stages.md) and [`checklists/before-starting.md`](checklists/before-starting.md) |
| See the credit-saving setup with Claude + OpenHands + GitHub | [`implementations/claude-openhands-github/README.md`](implementations/claude-openhands-github/README.md) |
| Understand the factory and connect your first repository | [`factory/README.md`](factory/README.md) and [`factory/connecting-a-repo.md`](factory/connecting-a-repo.md) |
| Copy design and specification templates | [`templates/`](templates/) |
| Review an agent's PR without wasting reviewer credits | [`factory/review-checklist.md`](factory/review-checklist.md) and [`factory/cost-control.md`](factory/cost-control.md) |
| Inspect a real work package with protected acceptance tests | [`examples/sample-work-package/`](examples/sample-work-package/) |
| Load a short summary of the method into your AI tool | [`METHOD.md`](METHOD.md) |
| Look up any technical term in plain words | [`GLOSSARY.md`](GLOSSARY.md) |

## Roles

The core of this repository uses three generic roles. Each one can be a person or a tool.

| Role                        | Does                                                                                                                                          | Does not                                                                     |
|-----------------------------|-----------------------------------------------------------------------------------------------------------------------------------------------|------------------------------------------------------------------------------|
| **Human Lead**              | Decides, approves each stage, approves every merge                                                                                            | Write code                                                                   |
| **AI Architect / Reviewer** | Designs the specs, plans work packages, writes or reviews acceptance tests, reviews PRs with low effort, recommends merge or asks for changes | Merge, or decide anything not written in `DECISIONS.md`                      |
| **Coding Agent**            | Implements one scoped work package per issue, writes unit tests, opens a PR, fixes what review asks                                           | Change protected acceptance tests, work outside scope, decide open questions |

## The Quality Gate in one picture

```mermaid
flowchart LR
    A[Work package<br/>from approved plan] --> B[Acceptance test first<br/>by AI Architect]
    B --> C[Issue with scope,<br/>allowed files, rules]
    C --> D[Coding Agent<br/>opens PR]
    D --> E{CI: real<br/>end-to-end tests}
    E -- red --> F[Return PR<br/>with concrete list]
    E -- green --> G{Review checklist:<br/>tests unchanged, scope,<br/>no stubs, no skipped tests}
    G -- fails --> F
    F --> D
    G -- passes --> H[Human Lead<br/>approves and merges]
```

The three parts of the gate:

1. **CI that really tests.** End-to-end tests run on every PR, against a real database when the product uses one, and block the merge when they fail. A skipped test does not count as green.
2. **Protected acceptance tests.** They live under a path owned in `CODEOWNERS` (for example `/tests/acceptance/`). If a PR changes one, it needs the Human Lead's approval. The test configuration is protected too, because it can cancel the tests without touching them.
3. **Protected default branch.** No auto-merge. Every merge is approved by the Human Lead, who owns the whole repository in `CODEOWNERS`.

## Repository layout

| Path                                                             | Contents                                                                                                                                                  |
|------------------------------------------------------------------|-----------------------------------------------------------------------------------------------------------------------------------------------------------|
| [`method/`](method/)                                             | The 9 stages and their gates; how to lay out a project's design folder and code repository                                                                |
| [`templates/`](templates/)                                       | Copyable documents: vision, decisions, requirements, specification, ADR, work package, agent instructions, functional test, backlog, README and changelog, prototype |
| [`standards/`](standards/)                                       | Repository and branches, commits and versions, testing, security, environments and deployment, documentation, automated controls                                              |
| [`checklists/`](checklists/)                                     | Before starting, ready to build, definition of done, before release                                                                                       |
| [`factory/`](factory/)                                           | The generic factory pattern: lead workflow, issue template, review checklist, cost control, metrics, onboarding a repo, lessons learned                            |
| [`implementations/`](implementations/)                           | Reference profiles for specific tools                                                                                                                     |
| [`examples/sample-work-package/`](examples/sample-work-package/) | A complete toy work package: spec, protected acceptance test, CODEOWNERS and issue                                                                        |
| [`scripts/check-repo.sh`](scripts/check-repo.sh)                 | Read-only check that a GitHub repository has the Quality Gate pieces in place                                                                             |
| [`METHOD.md`](METHOD.md) | The method in one page, to load into your AI tool |
| [`GLOSSARY.md`](GLOSSARY.md)                                     | Terms used across the method, in plain words                                                                                                              |

## Quickstart

1. Read [`method/stages.md`](method/stages.md).
2. Create a design folder for your project following [`method/project-layout.md`](method/project-layout.md), and start `DECISIONS.md` from [`templates/02-decisions.md`](templates/02-decisions.md).
3. Work through stages 1 to 6 with your AI Architect, using the templates. Do not start building until [`checklists/ready-to-build.md`](checklists/ready-to-build.md) is complete; only the pilot and the package that installs the Quality Gate go before its last two items.
4. Set up the repository and install the Quality Gate as the first work package ([`factory/connecting-a-repo.md`](factory/connecting-a-repo.md)). Check it with:

   ```bash
   bash scripts/check-repo.sh --repo owner/name --bot-user my-agent-bot
   ```

5. Run each work package through the lead workflow ([`factory/lead-workflow.md`](factory/lead-workflow.md)). Look at the [sample work package](examples/sample-work-package/) to see a spec, its acceptance test and its issue side by side.
6. Accept each package with [`checklists/definition-of-done.md`](checklists/definition-of-done.md), and release with [`checklists/before-release.md`](checklists/before-release.md).

You can adopt only the method, only the Quality Gate, or both.

## Contributing

We want this to get better with people who run coding agents in other setups: other agents, GitLab, other CI systems, other languages. [`CONTRIBUTING.md`](CONTRIBUTING.md) explains how, and the open issues list concrete places to start. New reference implementations, CI templates and lessons from real agent runs are especially welcome.

## License

[MIT](LICENSE). Copyright 2026 Athanor Tech SpA.
