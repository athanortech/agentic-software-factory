**English** | [Español](README.es.md)

# AT-ASF (Athanor Tech Agentic Software Factory)

**A strong model designs. Cheaper agents code. You approve every merge.**

A coding agent once gave us a green CI with empty steps and fake tests. AT-ASF is the method we built so that does not happen again.

It is a method, a set of templates and an operating guide, not a program you install. Created by [Mingyar Silva Cornejo](https://www.linkedin.com/in/mingyar-silva-cornejo/) and maintained by [Athanor Tech](https://www.athanortech.net). MIT licensed.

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

## Start in three ways

| You want to | Do this | You need |
|---|---|---|
| **Check a repository you already have** | `bash scripts/check-repo.sh --repo owner/name` shows which pieces of the Quality Gate are missing. It changes nothing | The GitHub CLI |
| **See it on a small case** | Open the [sample work package](examples/sample-work-package/): a spec, its protected acceptance test and the issue the agent receives | Nothing |
| **Build your first project** | Follow [the step-by-step guide](guides/first-project.md): from an idea to a change approved and merged, with every command and text ready to paste | An AI assistant, a coding agent and two GitHub accounts |

Not sure where to begin? [Find your starting point](guides/README.md): for beginners, developers, teams with a product in use, and those who run several agents.

## The problem it solves

Building serious software with AI coding agents runs into two walls:

1. **Doing everything with a frontier model burns the budget**, because repetitive code, small fixes and test runs take a large share of the tokens.
2. **Handing the work to cheaper agents without a method ends in chaos**: they drift, invent requirements, touch files outside scope, or deliver stubs with a green CI.

AT-ASF separates **the brain that designs and reviews** from **the hands that write code**:

- **The brain:** a strong model, such as Claude, designs the system, writes the specification and the acceptance tests, and reviews each pull request.
- **The hands:** a factory running [OpenHands](https://github.com/OpenHands/OpenHands), an open source platform for coding agents, or a similar tool, with **one or more economical models**. It takes each work package from a GitHub issue, writes the code and opens a pull request.
- **The gate between them:** protected acceptance tests, a CI that runs the real system, and a person who approves every merge.

The frontier model's credits go to design and review, and one technical lead can move several projects forward in parallel. Inside the factory, automatic review can cost more than the code, so choose those models carefully too.

## What happened to us

On a real project, an agent delivered a pull request with a green CI. The steps it implemented were stubs, and its tests injected the expected result instead of running the system. Nothing in the pipeline noticed. In other runs, the agent's report marked as passing tests that did not cover the bug.

That is why every rule here starts from one assumption: **an agent's report is not evidence.** Evidence is a test written or approved before the code, by someone other than the agent that builds it, that runs against the real system in CI, is reviewed by someone who did not write the code, and is merged by a human. The other lessons are in [`factory/lessons-learned.md`](factory/lessons-learned.md).

## What you get

- **Step-by-step guides** for every level, with [texts to paste into your AI assistant](guides/design-prompts.md) at each design stage, [common questions](guides/faq.md) and [troubleshooting](guides/troubleshooting.md).
- **A 9-stage method**, from vision to release, each stage with a deliverable and an approval gate. It follows public references: NIST SSDF, OWASP, C4 and ADR.
- **A guide to run an agent factory:** connect a repository, write issues that keep agents on track, review without wasting credits, and 14 lessons from real projects.
- **Two reference setups:** [Claude Code with OpenHands and GitHub](implementations/claude-openhands-github/README.md), and [Claude alone](implementations/claude-code/roles-and-workflow.md).
- **Templates, standards and checklists** ready to copy, and a [Quality Gate for Python](guides/quality-gate-setup.md): the CI, the owners and the protection of `main`.
- **A runnable example and a read-only script** that checks a repository. The script does not prove that CI really tests the product.

## What is not included

- **The automation that connects GitHub with your coding agent.** We describe [how it should behave and how to prove it](factory/automation-design.md), not its code.
- **Models, accounts or credits.** You bring your own.

You can use the method, the templates and the Quality Gate without any of this, and launch your coding agent by hand.

## The method in five rules

1. **Design before coding.** All functional and technical design is written in the project folder before touching code.
2. **Clear, separated roles.** The Human Lead decides and approves every merge; the AI Architect designs, specifies, and reviews; Coding Agents build and test.
3. **Every decision is written down (`DECISIONS.md`).** If it is not written, it is not decided; no agent invents requirements silently.
4. **An agent's report is not evidence.** Every rule gets an ID and real acceptance tests, written or approved by someone else before the code exists. The Coding Agent cannot merge a change to them.
5. **Every change goes back to design.** If a new requirement or adjustment appears during construction, it is decided and updated in the specification before changing code.

## Roles

The core of this repository uses three generic roles. Each one can be a person or a tool.

| Role                        | Does                                                                                                                                          | Does not                                                                     |
|-----------------------------|-----------------------------------------------------------------------------------------------------------------------------------------------|------------------------------------------------------------------------------|
| **Human Lead**              | Decides, approves each stage, approves every merge                                                                                            | Write code                                                                   |
| **AI Architect / Reviewer** | Designs the specs, plans work packages, writes or reviews acceptance tests, reviews PRs with low effort, recommends merge or asks for changes | Merge, or decide anything not written in `DECISIONS.md`                      |
| **Coding Agent**            | Implements one scoped work package per issue, writes unit tests, opens a PR, fixes what review asks                                           | Change protected acceptance tests, work outside scope, decide open questions |

## The three parts of the Quality Gate

1. **CI that really tests.** End-to-end tests run on every PR, against a real database when the product uses one, and block the merge when they fail. A skipped test does not count as green.
2. **Protected acceptance tests.** They live under a path owned in `CODEOWNERS` (for example `/tests/acceptance/`). If a PR changes one, it needs the Human Lead's approval. The test configuration is protected too, because it can cancel the tests without touching them.
3. **Protected default branch.** No auto-merge. Every merge is approved by the Human Lead, who owns the whole repository in `CODEOWNERS`.

## First project steps

This is the summary. The [step-by-step guide](guides/first-project.md) has the commands, the texts and a check at the end of each step.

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

## Repository layout

| Path                                                             | Contents                                                                                                                                                  |
|------------------------------------------------------------------|-----------------------------------------------------------------------------------------------------------------------------------------------------------|
| [`guides/`](guides/) | Start here: first project, design prompts, Quality Gate setup, existing repositories, questions and troubleshooting |
| [`method/`](method/)                                             | The 9 stages and their gates; how to lay out a project's design folder and code repository                                                                |
| [`templates/`](templates/)                                       | Copyable documents: vision, decisions, requirements, specification, ADR, work package, agent instructions, functional test, backlog, README and changelog, prototype |
| [`standards/`](standards/)                                       | Repository and branches, commits and versions, testing, security, environments and deployment, documentation, automated controls                                              |
| [`checklists/`](checklists/)                                     | Before starting, ready to build, definition of done, before release                                                                                       |
| [`factory/`](factory/)                                           | The generic factory pattern: lead workflow, issue template, review checklist, cost control, metrics, onboarding a repo, lessons learned                            |
| [`implementations/`](implementations/)                           | Reference profiles for specific tools                                                                                                                     |
| [`examples/sample-work-package/`](examples/sample-work-package/) | A small, runnable work package: spec, protected acceptance test, CODEOWNERS and issue                                                                        |
| [`examples/quality-gate/`](examples/quality-gate/) | CI for Python and branch protection, ready to copy |
| [`scripts/check-repo.sh`](scripts/check-repo.sh)                 | Read-only check that a GitHub repository has the Quality Gate pieces in place                                                                             |
| [`METHOD.md`](METHOD.md) | The method in one page, to load into your AI tool |
| [`GLOSSARY.md`](GLOSSARY.md)                                     | Terms used across the method, in plain words                                                                                                              |

## Contributing

We want this to get better with people who run coding agents in other setups: other agents, GitLab, other CI systems, other languages. [`CONTRIBUTING.md`](CONTRIBUTING.md) explains how, with a list of what we are looking for. New reference implementations, CI templates and lessons from real agent runs are especially welcome.

## About

AT-ASF was created by **Mingyar Silva Cornejo** at **Athanor Tech**.

- Mingyar Silva Cornejo: [LinkedIn](https://www.linkedin.com/in/mingyar-silva-cornejo/)
- AT-ASF website: [athanortech.net/at-asf](https://www.athanortech.net/at-asf)
- Athanor Tech: [athanortech.net](https://www.athanortech.net) · [LinkedIn](https://www.linkedin.com/company/athanor-tech-chile/)

## License

[MIT](LICENSE). Copyright 2026 Athanor Tech SpA.
