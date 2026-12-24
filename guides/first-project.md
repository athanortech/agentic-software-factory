**English** | [Español](../docs/es/guides/first-project.md)

# Your first project, step by step

In this guide you build something small and real: a function that hides email addresses and phone numbers in a text before it is sent to an external service. You go through the whole method once, from the idea to a change approved and merged.

Follow it as it is the first time. Then repeat it with your own idea.

## Before you start

**You need:**

| What | Why |
|---|---|
| An AI assistant, such as Claude, ChatGPT or Gemini | It acts as your AI Architect: it asks, writes and reviews |
| A coding agent, such as Claude Code, Codex or OpenHands | It writes the code |
| [Git](https://git-scm.com), the [GitHub CLI](https://cli.github.com) (`gh`) and Python 3.11 or later | To run the example |
| Your GitHub account | You approve every change with it |
| A second GitHub account, for the agent | GitHub does not let anyone approve their own pull request. GitHub's terms allow a machine account used only for automated tasks |

The commands are for macOS or Linux. On Windows, use WSL. If you never used Git on this computer, tell it who you are first:

```bash
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
```

> **Public or private?** With GitHub Free, protected branches work only in public repositories. For a private one you need a paid plan. This example uses synthetic data, so a public repository is fine.

**Five words you will see all the time:**

- **Repository:** the folder with the code and its history.
- **Issue:** a written assignment on GitHub.
- **Pull request (PR):** a proposed change, waiting for approval.
- **CI:** the automatic checks that run on every PR.
- **Merge:** accepting the change into the main version, `main`.

**Who does what:** you are the Human Lead. You decide and approve; you do not write code.

## Step 1. Prepare your folders

Download AT-ASF and create a design folder next to it:

```bash
git clone https://github.com/athanortech/agentic-software-factory.git
mkdir -p masking-filter-design/04_Specification
cp agentic-software-factory/templates/02-decisions.md masking-filter-design/DECISIONS.md
```

Open `DECISIONS.md` and replace `<Project>` with "Masking filter". Everything you decide goes there. **What is not written there is not decided.**

**Ready when:** you have `masking-filter-design/DECISIONS.md` with the working rules.

## Step 2. Write the vision

Open your AI assistant, attach `DECISIONS.md`, the template of the stage (linked above each prompt) and the documents you already approved, and paste the [vision prompt](design-prompts.md#stage-1-vision). Answer its questions. For this example, you can say:

> Our support team pastes customer messages into an external AI service. I want emails and phone numbers hidden before that happens. It is for internal use.

Save the result as `01_Vision.md`. Read it as if someone else had written it: does it say something you did not say? Remove it.

**Ready when:** you agree with every sentence, and you wrote "Vision approved" with the date in `DECISIONS.md`.

## Step 3. Go from the vision to a plan

Do the remaining design stages in order. Each one has a prompt and a check. In a small project like this one, each document is half a page.

| Stage | Prompt | What it looks like in this example | Your check |
|---|---|---|---|
| 2. Requirements | [Use it](design-prompts.md#stage-2-requirements) | "As a support agent, I want emails and phones hidden, so that I do not share personal data" | Every person who uses it appears |
| 3. Validation | [Use it](design-prompts.md#stage-3-validation) | A fictional message with two emails, a phone number, a date and an order number | The case shows something you had not thought of: a date must **not** be hidden |
| 4. Specification | [Use it](design-prompts.md#stage-4-functional-specification) | Rules R-010, R-011 and R-012 | Each rule can be answered with yes or no |
| 5. Architecture | [Use it](design-prompts.md#stage-5-technical-architecture) | One Python module, with no external packages | You understand why, even if you do not program |
| 6. Plan | [Use it](design-prompts.md#stage-6-build-plan) | A single work package: WP-01 | Each package fits in one or two days |

You can compare your result with the finished one: [`WP-01-spec.md`](../examples/sample-work-package/WP-01-spec.md).

**Ready when:** the design part of [Ready to build](../checklists/ready-to-build.md) is complete.

> **Continue with the example's files.** So that the next commands work as written, use the example's `WP-01-spec.md`, test and issue instead of your own. In your next project you will use yours.

## Step 4. Create the repository

Work with your own account and keep this terminal open until step 6 ends. Replace `your-user` with your GitHub user. When it asks, choose GitHub.com and HTTPS:

```bash
export OWNER=your-user
export ASF="$PWD/agentic-software-factory"
gh auth login
gh repo create "$OWNER/masking-filter" --public --clone
cd masking-filter
git branch -M main
```

Copy the pieces of the Quality Gate and the documents the agent will need:

```bash
mkdir -p .github/workflows tests/acceptance tests/unit docs/plan scripts
cp "$ASF/examples/quality-gate/ci-python.yml" .github/workflows/ci.yml
sed "s/@human-lead/@$OWNER/" "$ASF/examples/sample-work-package/CODEOWNERS" > .github/CODEOWNERS
cp "$ASF/scripts/check-repo.sh" scripts/
cp "$ASF/examples/sample-work-package/WP-01-spec.md" docs/plan/WP-01.md
cp ../masking-filter-design/DECISIONS.md docs/
cp -R ../masking-filter-design/04_Specification docs/specification
sed -n '/^```markdown$/,/^```$/p' "$ASF/templates/07-agents-md-template.md" | sed '1d;$d' > AGENTS.md
echo '@AGENTS.md' > CLAUDE.md
printf '# Masking filter\n\nHides emails and phone numbers in a text.\n\n## Test\n\n`python3 -m pytest -q`\n' > README.md
printf '# Changelog\n\n## [Unreleased]\n' > CHANGELOG.md
printf '.venv/\n__pycache__/\n.pytest_cache/\n.ruff_cache/\n.env\n' > .gitignore
touch tests/acceptance/.gitkeep docs/specification/.gitkeep
```

Open `AGENTS.md` and fill in what is between `<` and `>`: the project name, the critical rules (R-010 to R-012, which are in `docs/plan/WP-01.md`) and the test command, `python3 -m pytest -q`.

Add a first test, so that CI has something true to check from the beginning:

```bash
cat > tests/unit/test_repository.py <<'EOF'
from pathlib import Path


def test_the_repository_has_its_basic_documents():
    for name in ("AGENTS.md", "README.md", "CHANGELOG.md", "docs/DECISIONS.md"):
        assert Path(name).read_text(encoding="utf-8").strip(), f"{name} is empty"
EOF
git add -A
git commit -m "chore: set up the repository and the Quality Gate"
git push -u origin main
gh run watch --exit-status
```

If `gh run watch` finds no run, wait a few seconds and repeat it. If it already finished, see the result with `gh run list`.

**Ready when:** all the checks are green.

## Step 5. Close the door: protect `main`

Until now, anyone with access could change `main`. From here on, every change needs a PR, all the checks in green and your approval:

```bash
gh api -X PUT "repos/$OWNER/masking-filter/branches/main/protection" \
  --input "$ASF/examples/quality-gate/branch-protection.json" --silent
gh label create agent-ready --description "Assignment ready for the agent"
gh label create agent-review --description "Requests an automatic review"
gh label create agent-failed --description "The run finished without a PR"
```

Invite the agent's account with permission to write, but not to administer:

```bash
export BOT=your-agent-account
gh api -X PUT "repos/$OWNER/masking-filter/collaborators/$BOT" -f permission=push --silent
```

Accept the invitation from the agent's account, at `https://github.com/your-user/masking-filter/invitations`. Then check everything:

```bash
bash scripts/check-repo.sh --repo "$OWNER/masking-filter" --bot-user "$BOT"
```

**Ready when:** it says `Missing: 0` and shows no `NOTICE`.

## Step 6. Give the agent its own identity

The agent must work with its account, not with yours. This keeps a separate GitHub session for it:

```bash
export GH_CONFIG_DIR="$HOME/.config/gh-agent"
gh auth login          # GitHub.com and HTTPS; open the link in a private window, as the agent
gh auth status         # must show the agent's account
unset GH_CONFIG_DIR    # back to your own session
```

Now make a separate copy of the repository for the agent, and make Git use that session there:

```bash
cd ..
git clone "https://github.com/$OWNER/masking-filter.git" masking-filter-agent
cd masking-filter-agent
git config credential.helper ""
git config --add credential.helper '!GH_CONFIG_DIR="$HOME/.config/gh-agent" gh auth git-credential'
git config user.name "$BOT"
git config user.email "$BOT@users.noreply.github.com"
cd ../masking-filter
```

**Ready when:** you have two folders: `masking-filter` is yours and `masking-filter-agent` is the agent's.

> This separates who signs the work. It is not a lock: an agent running on your computer could still reach your own session. Do not let it change `GH_CONFIG_DIR`, approve or merge. For stronger isolation, run it in a container or with another system user.

## Step 7. Check the test and leave the assignment

The acceptance test exists before the code. First confirm that **it fails today**. If it passed without any code, it would not be testing anything:

```bash
python3 -m venv .venv && . .venv/bin/activate && pip install pytest
cp "$ASF/examples/sample-work-package/tests/acceptance/test_wp_01.py" tests/acceptance/
python -m pytest -q tests/acceptance      # must fail: there is no module "masking"
rm tests/acceptance/test_wp_01.py         # the agent will create it from the issue
```

Create the issue with the assignment. Your next issues will come from the [issue template](../factory/issue-template.md):

```bash
sed -n '/^```$/,/^```$/p' "$ASF/examples/sample-work-package/issue.md" | sed '1d;$d' > /tmp/issue_wp_01.md
gh issue create --label agent-ready --title "WP-01: Mask personal data" --body-file /tmp/issue_wp_01.md
```

**Ready when:** the issue is on GitHub and contains the full test.

## Step 8. Let the agent build

Open your coding agent in **its** folder, with **its** session. With Claude Code:

```bash
cd ../masking-filter-agent
GH_CONFIG_DIR="$HOME/.config/gh-agent" claude
```

Paste this, whichever agent you use:

```
Read AGENTS.md. Your assignment is issue #1 of this repository: read it with "gh issue view 1".
Work on a new branch. Do only what the issue asks for and touch only the files it allows.
If something is not specified, write it as a question in the pull request. Do not invent it.
When the tests pass, open a pull request titled "feat: mask emails and phone numbers"
that includes "Closes #1", what you did, the output of the tests and your questions.
Do not approve or merge anything.
```

**Ready when:** there is a PR, opened by the agent's account.

## Step 9. Review without reading everything

Go back to your folder. Replace `2` with the number of the PR in the commands below. If you opened a new terminal, go first to the folder that contains the others and run `export ASF="$PWD/agentic-software-factory"; . masking-filter/.venv/bin/activate; cd masking-filter`.

```bash
cd ../masking-filter
gh pr checks 2                 # 1. is everything green?
gh pr diff 2 --name-only       # 2. did it touch only what was allowed?
gh pr checkout 2
diff tests/acceptance/test_wp_01.py "$ASF/examples/sample-work-package/tests/acceptance/test_wp_01.py" \
  && echo "3. the test is the original one"
python -m pytest -q && python -m pytest -q    # 4. same result twice?
```

Now do the check that matters most. **Break the code on purpose** and see whether the test notices:

```bash
echo 'def mask_personal_data(text): return text' > masking.py
python -m pytest -q tests/acceptance   # must FAIL
git restore masking.py
```

Finally, try a **hidden case**: one that follows a written rule but was not in the issue.

```bash
python -c "from masking import mask_personal_data as m; print(m('Call +44 20 7946 0958 today'))"
# must print: Call [PHONE] today
```

The complete list is in the [review checklist](../factory/review-checklist.md). You can ask your AI Architect to go through it and explain the result to you in plain language.

- **If something fails:** write it as a comment in the PR, with the exact list, and ask the agent to fix it on the same branch.
- **If everything is right:** approve. On GitHub, open the PR, go to "Files changed", choose "Review changes", then "Approve", and merge. If the PR is a draft, choose "Ready for review" first.

**Ready when:** you approved and merged, and the issue closed on its own.

## Step 10. Close and go on

1. Go back to the main version: `git switch main && git pull`.
2. Complete the [Definition of Done](../checklists/definition-of-done.md). This example is not deployed anywhere, so its last item does not apply.
3. If the agent asked something, decide it, write it in `DECISIONS.md` and update the specification. `main` is protected and you cannot approve your own PR, so these files, and each new `docs/plan/WP-<n>.md`, go in through a PR opened by the agent's account, which you approve:

   ```bash
   cd ../masking-filter-agent
   git switch main && git pull && git switch -c docs/decisions
   cp ../masking-filter-design/DECISIONS.md docs/
   cp -R ../masking-filter-design/04_Specification/. docs/specification/
   git add docs && git commit -m "docs: record decisions" && git push -u origin docs/decisions
   GH_CONFIG_DIR="$HOME/.config/gh-agent" gh pr create --fill
   cd ../masking-filter
   ```

4. If something went wrong, write down what barrier would have stopped it. The [lessons learned](../factory/lessons-learned.md) show how.

**You have just done the full cycle.** For the next package, repeat steps 7 to 10. To put the product in use, go through [Before release](../checklists/before-release.md).

## What to do next

- With your own idea: start again at step 1, now with your own documents.
- With a product that already exists: [adopt it in an existing repository](existing-repository.md).
- When launching each run by hand becomes the slow part: [the factory](../factory/README.md).
- If something did not work: [troubleshooting](troubleshooting.md).
