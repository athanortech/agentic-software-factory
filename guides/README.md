**English** | [Español](../docs/es/guides/README.md)

# Guides: how to use AT-ASF

These guides take you by the hand. The rest of the repository is the reference they point to.

## Find your starting point

| You are | Start with | Then |
|---|---|---|
| **New to this**, with an idea and an AI assistant | [Your first project](first-project.md) | [Frequently asked questions](faq.md) |
| **A developer** who already uses coding agents | [Install the Quality Gate](quality-gate-setup.md) | [The lead workflow](../factory/lead-workflow.md) |
| **A team with a product in use** | [Adopt it in an existing repository](existing-repository.md) | [The standards](../standards/00-index.md) |
| **Someone who will run several agents** | [The factory](../factory/README.md) | [Design the automation](../factory/automation-design.md) |
| **A manager** who wants to know what is controlled and how | [The method in one page](../METHOD.md) | [Metrics](../factory/metrics.md) and [lessons learned](../factory/lessons-learned.md) |

## The four levels of adoption

You do not need everything on the first day. Each level works on its own.

| Level | What you add | What you need | Move on when |
|---|---|---|---|
| **1. Method** | Vision, requirements, specification and plan in writing, with [`DECISIONS.md`](../templates/02-decisions.md) | An AI assistant and a folder | Another person can read the plan and say what will be built |
| **2. Quality Gate** | Tests before code, real CI and a protected `main` | A GitHub repository and a second account for the agent | You saw the gate reject a bad change |
| **3. One agent, launched by hand** | A coding agent builds one work package per issue | A coding agent, with the model you choose | Several packages in a row are accepted with few corrections |
| **4. Factory** | Automation picks up issues for several repositories | A server or runner, and [the automation you build](../factory/automation-design.md) | The [metrics](../factory/metrics.md) say it is worth it |

Most of the protection comes from level 2. Level 4 saves you the work of launching each run by hand; it does not make the code better on its own.

## All the guides

| Guide | What you will be able to do |
|---|---|
| [Your first project](first-project.md) | Go from an idea to a first change approved and merged, with a real example |
| [Design prompts](design-prompts.md) | Work through stages 1 to 6 with texts ready to paste into your AI assistant |
| [Install the Quality Gate](quality-gate-setup.md) | Copy the CI, protect `main` and prove that it blocks bad changes |
| [Adopt it in an existing repository](existing-repository.md) | Bring the method into a product that already has code and users |
| [Frequently asked questions](faq.md) | Decide whether this is for you, and with which tools |
| [Troubleshooting](troubleshooting.md) | Get out of the most common problems |

Any word you do not know is probably in the [glossary](../GLOSSARY.md).
