**English** | [Español](../docs/es/guides/design-prompts.md)

# Design prompts: stages 1 to 6

Texts ready to paste into your AI assistant. They work with any capable model. Replace what is between `<` and `>`.

## How to use them

1. **One stage at a time.** Do not paste the next one until you approve the previous document.
2. **Give it the files.** The assistant must be able to read `DECISIONS.md`, the documents of earlier stages and the template of the stage.
3. **Start a new conversation for each stage.** What matters is in the files, not in the chat.
4. **Read the result.** If you do not understand a sentence, ask for it in plainer words. You cannot approve what you do not understand.

Paste this first in every conversation:

```
You are the AI Architect of this project. I am the Human Lead: I decide.
Read DECISIONS.md and the documents I give you before you answer.
- Do not invent. If you need a fact you do not have, ask me or mark it "to confirm".
- Ask me at most five questions at a time, in plain language, with your recommendation.
- If two documents contradict each other, show me both sentences. Do not choose for me.
- When I decide something, give me the exact line to add to DECISIONS.md.
- Do not write code.
```

## Stage 1: Vision

**Template:** [`01-vision.md`](../templates/01-vision.md) · **You get:** `01_Vision.md`

```
Stage 1, Vision. My idea is: <describe it in your own words>.
Interview me to complete the vision template. Start with who has the problem and how they
solve it today. Then write 01_Vision.md, in two pages at most.
At the end, list what I said that is an assumption and not a fact.
```

**Before approving, check:** does it say what the product does **not** do? Can the success indicators be measured?

## Stage 2: Requirements

**Template:** [`03-requirements.md`](../templates/03-requirements.md) · **You get:** `02_Requirements.md`

```
Stage 2, Requirements. From the approved vision, propose the actors and roles, including
those who administer, support or audit the system. Wait for my answer.
Then write the user stories of each role, with acceptance criteria in the form
"Given... when... then...", and the non-functional requirements with measurable values.
Mark each story as High, Medium or Low priority and explain the High ones in one line.
```

**Before approving, check:** does every role have at least one story? Could a person who does not know the project check each criterion?

## Stage 3: Validation

**Template:** [`08-functional-test.md`](../templates/08-functional-test.md) · **You get:** a case in `Functional_Tests/`

```
Stage 3, Validation. Invent a fictional customer, with people, dates and data that are
clearly synthetic. Walk through the design from beginning to end as if the system existed,
one step at a time: who does what, with which data, and what result they expect.
Include at least one mistake by a user, one exception and one ugly piece of data.
Do not fix the gaps while you go. List them at the end, with an ID, a priority and a proposal.
```

**Before approving, check:** did it find gaps? If it found none, the case was too easy: ask for a harder one.

> If you need to see something working before you can decide, consider an [exploratory prototype](../method/stages.md#exploratory-prototype-stage-3b-optional).

## Stage 4: Functional specification

**Template:** [`04-functional-specification.md`](../templates/04-functional-specification.md) · **You get:** `04_Specification/`

```
Stage 4, Functional specification. Write the sections of the template that apply, and tell me
which ones do not apply and why.
- Write each rule only once, in 06_Rules.md, with an ID (R-001...). Elsewhere, cite the ID.
- Each rule needs acceptance criteria that can be answered with yes or no.
- For each external system, say what happens when it does not respond.
- Do not use words such as "fast", "easy", "appropriate" or "etc.".
Then act as a developer who wants to misunderstand it: show me every sentence that can be
read in two ways.
```

**Before approving, check:** open a **new conversation**, give it only the specification and ask it to look for contradictions. The author does not see their own mistakes.

## Stage 5: Technical architecture

**Template:** [`05-adr.md`](../templates/05-adr.md) · **You get:** `05_Architecture/` and its ADRs

```
Stage 5, Technical architecture. Propose the simplest architecture that meets the
specification, with a C4 context diagram and a container diagram in Mermaid.
For each decision that is hard to reverse (database, provider, security, contracts with
other systems), write an ADR with at least two options, cost, risk and your recommendation.
Explain each one to me as if I did not program. Check current versions and prices in
official sources and cite them; if you cannot, mark them "to confirm".
```

**Before approving, check:** do you know what each option costs and how you would get out of it?

## Stage 6: Build plan

**Template:** [`06-work-package.md`](../templates/06-work-package.md) · **You get:** `06_Plan.md` and one file per work package

```
Stage 6, Build plan. Split the specification into work packages ordered by dependency.
- The first one installs the Quality Gate, unless it already exists.
- Each package takes one or two days, with a diff of about 400 lines at most.
- Each one says what it includes, what it does not, its rules by ID and its acceptance criteria.
At the end, give me a table of rules against packages. No rule may be left without a package.
```

**Before approving, check:** is there any rule without a package? Is there any package you could not explain?

## Before each work package: test and assignment

```
Prepare the assignment for WP-<n>. Read docs/plan/WP-<n>.md and the rules it cites.
1. Write the acceptance test. It must call the real system and compare its real result.
   It must not use mocks of the code under test. Cite the rule ID in each test name.
2. Tell me, in plain language, what each test checks and which mistakes it would not detect.
3. Write the issue with the template factory/issue-template.md, including the whole test.
4. Keep one extra case of the same rules for the review, and do not put it in the issue.
Do not write the solution.
```

**Before sending it, check:** the test fails today, because the code does not exist yet.

## After each work package: review

```
Review PR <n> with factory/review-checklist.md, in order. Stop at the first "no".
Do not trust the report of the agent that wrote it: check it.
Tell me the review level, what you checked and how, what could not be checked,
and whether you recommend approving. Explain any risk in plain language. Do not merge.
```
