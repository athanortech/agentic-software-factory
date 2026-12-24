**English** | [Español](../docs/es/guides/faq.md)

# Frequently asked questions

## Before deciding

**Is this a program I install?**
No. It is a method, templates, a CI you can copy and a script that checks a repository. You bring the AI tools.

**Do I need to know how to program?**
To design, decide and approve, no. To install the Quality Gate and judge a technical risk, you need to be able to follow commands, or have someone who can. If your product handles money, health data or personal data, have a professional review it before release.

**Is it only for Claude and OpenHands?**
No. Those are the tools of our reference setup. The roles, the templates and the gate work with any assistant and any coding agent. The scripts and the CI are written for GitHub.

**Does it make sense for a small project?**
Yes, if it will be used by someone other than you. Write half a page per stage and keep the gate. For a script you will use once, it is too much.

**How is it different from asking an agent to build the application?**
In who decides that it works. Here, the agent does not write its own exam: the acceptance test exists before the code, someone else wrote or approved it, and the agent cannot merge a change to it.

## Cost and models

**How much will I save?**
We do not promise a figure. It depends on your models, the size of the packages and how many times they come back. Measure your own case with [the three metrics](../factory/metrics.md), and do not draw conclusions with fewer than ten PRs.

**Do I need two models?**
No. You can start with one for everything, as long as the session that reviews is not the one that wrote the code. The idea of separating them is to spend the expensive model only where its judgment matters.

**Which model should I use to write code?**
The most economical one that passes your pilot. Test it with a real package from your own project: some providers cut responses that mention security or personal data.

**Do I need a server?**
Not for levels 1 to 3 of the [adoption path](README.md#the-four-levels-of-adoption). Only the automated factory needs somewhere to run.

## Working with it

**Why does the agent need its own account?**
Because GitHub does not let anyone approve their own PR, and because you need to know who did what. With your account, an agent could approve in your name.

**I am on my own. Who approves what I write?**
Nobody can, with the protection we recommend. Let the agent's account open the PRs, and approve them with yours. If you write code yourself, add a second person as an owner in `CODEOWNERS` and ask them to review it.

**Can the agent write the acceptance tests?**
Yes, in a separate assignment that contains only the tests. You or your AI Architect approve them before asking for the code.

**What if the specification was wrong?**
Go back to the design: decide, write it in `DECISIONS.md`, update the specification and then change the test in its own issue. Do not fix it only in the code.

**What do I do if the agent gets it wrong three times?**
Stop. The package is usually too big or badly explained. Split it, or have someone else write it. See the [lead workflow](../factory/lead-workflow.md).

**Can I skip a stage?**
You can make it short, not skip it. A stage of half a page still forces a decision.

**Does this repository pass its own `check-repo.sh`?**
Not completely. It is documentation, so it has no product, no `AGENTS.md` and no acceptance tests of its own. Its CI checks what it does have: links, both languages, the script, the example and secrets.

## Security and data

**Does AT-ASF send my data anywhere?**
No. It has no telemetry. `check-repo.sh` only reads GitHub, with your session. Your AI tools do receive what you give them: check their terms.

**What should I never give to an agent?**
Production credentials, real customer data and your personal session. See [secure development](../standards/04-security.md).

**Does it guarantee secure code?**
No method can. It reduces the risk and leaves evidence. For a product in use, add the review in [Before release](../checklists/before-release.md).

**Can I use it in a commercial product?**
Yes. The [MIT license](../LICENSE) allows it. It comes without warranty.
