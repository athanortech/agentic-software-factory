**English** | [Español](../docs/es/method/project-layout.md)

# How a project is organized

Each project lives in **two places**.

## 1. Design folder

Holds the design documents. It can live next to your other project documents, outside the code repository.

```
<PROJECT>/
├── README.md               what the project is and where everything is
├── DECISIONS.md            what has been decided, with dates, and the working rules
├── 01_Vision.md
├── 02_Requirements.md
├── 04_Specification/       roles, data, states, flows, screens, rules, integrations
├── 05_Architecture/        components, technologies, deployment and ADR/
├── 06_Plan.md              work packages and their order
├── Backlog.md              pending items, with ID, status and priority
├── Functional_Tests/       simulated cases (reused as acceptance tests)
├── Prototypes/             questions answered with prototypes (stage 3b)
├── Knowledge/              domain content the product uses (research, regulations, guidelines)
├── Business/               brochure, pricing and sales material
└── (folders for integrations with other systems)
```

## 2. Code repository (GitHub)

```
<project>/
├── README.md               how to install, run and test
├── AGENTS.md               instructions for coding agents (see template 07); CLAUDE.md for Claude Code
├── CHANGELOG.md            changes per version
├── docs/                   copy of, or link to, the approved specification and DECISIONS.md
│   └── plan/               one file per work package (WP-<n>.md)
├── src/                    code
├── tests/                  unit and integration tests written by the builder
│   └── acceptance/         protected acceptance tests (CODEOWNERS)
├── scripts/                verification scripts (CODEOWNERS)
└── .github/
    ├── workflows/          continuous integration
    └── CODEOWNERS          protects acceptance tests, CI and verification scripts
```

**Which one rules:** the design folder rules the design; the repository rules the code. If the code and the specification disagree, one of them is corrected through a decision. The difference is never left in place.

## Organization rules

- Folder numbers (`01_`, `02_`...) are the stage numbers of the method. Stage 3 has no numbered document: its cases go in `Functional_Tests/`. Other folders have no number.
- Folder and file names have no spaces (use `_`), so they can be cited in agent instruction files and scripts.
- Pending work goes in `Backlog.md`, not in "Future" or "Pending" sections spread across documents.
- Approved design documents that agents need during construction are copied into `docs/` in the repository. The Coding Agent usually cannot see the design folder, so everything it needs must be in the repository or in the issue.
