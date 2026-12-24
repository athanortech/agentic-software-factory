**English** | [Español](../../docs/es/implementations/claude-code/roles-and-workflow.md)

# Reference profile: working with Claude, roles and workflow

> Tool-specific profile. The generic roles map as follows: the Human Lead is the person who owns the project; Claude in claude.ai acts as AI Architect for stages 1 to 6; Claude Code acts as builder (Coding Agent) for stages 7 to 9. When the factory is used, Claude Code moves to the AI Architect / Reviewer role and OpenHands writes the code (see [`../claude-openhands-github/`](../claude-openhands-github/)).

## Who does what
| Who | Does | Does not |
|---|---|---|
| **Human Lead** | Decides what gets built, approves each stage, prioritizes, accepts the result | Program; resolve technical details Claude can propose |
| **Claude in claude.ai** (project for the system) | Designs: vision, requirements, functional test, specification, plan; researches and verifies facts; maintains `DECISIONS.md` | Build the code; decide for the Human Lead |
| **Claude Code** | Builds: code, tests, deployment, according to the work packages | Change the design on its own; invent rules that are not specified |

## Normal flow
1. Design in claude.ai (stages 1 to 6), written in the project design folder.
2. [Ready to build](../../checklists/ready-to-build.md) checklist.
3. Claude Code receives a work package (WP-x) with the specification.
4. Claude Code builds, tests and opens a PR with a report.
5. Review with the [Definition of Done](../../checklists/definition-of-done.md). Approve or return.
6. If something unspecified appeared: back to claude.ai, decide, update the specification, and only then build.

### Which account opens the pull requests
Give Claude Code its own GitHub account, with Write permission and outside `CODEOWNERS`. GitHub does not let anyone approve their own PR: if Claude Code opens it with the Human Lead's account, the required review blocks the merge. With a separate account, the Human Lead approves and Claude Code never does.

## Where each one's memory lives
| Tool | What it remembers | Where |
|---|---|---|
| claude.ai project | The project documents and what was learned in that project | The claude.ai project and the design folder |
| Claude Code | The repository instructions | `CLAUDE.md` in the repository root (loaded in every session). For personal rules that apply to every project: `~/.claude/CLAUDE.md` |
| Both | The method | This repository |

According to the Claude Code documentation, a `CLAUDE.md` can import other files with `@path/to/file` (if the path has spaces, each space is written as `\ `), and each `CLAUDE.md` is best kept under 200 lines. These files are context, not enforced rules: to block actions, use hooks, and to guarantee outcomes, use tests, CI and branch protection.

### Connecting the method to Claude Code (recommended)
In `~/.claude/CLAUDE.md`, add a line that imports the method summary from your local copy of this repository:
```
@<path-to-your-clone>/agentic-software-factory/METHOD.md
```
Then every Claude Code session, in any repository, starts by reading the one-page summary. Do not import the README: it is longer and would use context in every session.
