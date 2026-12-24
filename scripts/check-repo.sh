#!/usr/bin/env bash
# Checks whether a GitHub repository has the pieces the Agentic Software Factory
# Quality Gate needs. Read-only: it changes nothing.
#
# Usage:
#   check-repo.sh --repo owner/name [--bot-user LOGIN] [--labels a,b,c]
#                 [--acceptance-path tests/acceptance] [--controls Tests,Secrets]
#
# Requires: gh (GitHub CLI), authenticated with read access to the repository.
# Reading branch protection also needs admin access. Rulesets are not checked.
# Exit codes: 0 = nothing missing, 1 = something missing, 2 = usage or access error.

set -uo pipefail

REPO=""
BOT_USER=""
LABELS="agent-ready,agent-review,agent-failed"
ACCEPT_PATH="tests/acceptance"
CONTROLS="Tests,Skipped tests,Secrets,Dependencies,Analysis,Style,PR title"

usage() {
  sed -n '2,12p' "$0" | sed 's/^# \{0,1\}//'
}

need_value() { # need_value --option [value]
  if [ $# -lt 2 ] || [[ "$2" == --* ]]; then
    echo "Missing value for $1" >&2
    usage >&2
    exit 2
  fi
}

while [ $# -gt 0 ]; do
  case "$1" in
    --repo|--bot-user|--labels|--acceptance-path|--controls) need_value "$@" ;;
  esac
  case "$1" in
    --repo) REPO="$2"; shift 2 ;;
    --bot-user) BOT_USER="$2"; shift 2 ;;
    --labels) LABELS="$2"; shift 2 ;;
    --acceptance-path) ACCEPT_PATH="$2"; shift 2 ;;
    --controls) CONTROLS="$2"; shift 2 ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown argument: $1" >&2; usage >&2; exit 2 ;;
  esac
done

if [ -z "$REPO" ]; then
  echo "Missing --repo owner/name" >&2
  usage >&2
  exit 2
fi

command -v gh >/dev/null 2>&1 || { echo "gh (GitHub CLI) is not installed" >&2; exit 2; }

MISSING=0
ACCEPT_PATH="${ACCEPT_PATH#/}"
ACCEPT_PATH="${ACCEPT_PATH%/}"

branch="$(gh api "repos/$REPO" --jq .default_branch)" || { echo "Cannot read $REPO" >&2; exit 2; }

check() { # check "name" command...
  local name="$1"; shift
  if "$@" >/dev/null 2>&1; then echo "  OK       $name"
  else echo "  MISSING  $name"; MISSING=$((MISSING + 1)); fi
}
skip() { echo "  SKIPPED  $1"; }

exists() { gh api "repos/$REPO/contents/$1?ref=$branch"; }
has_label() { gh api "repos/$REPO/labels/$1"; }

bot_can_write() {
  gh api "repos/$REPO/collaborators/$BOT_USER/permission" --jq .permission | grep -qx write
}

# GitHub uses only the first CODEOWNERS file it finds, in this order.
codeowners="$(
  for f in .github/CODEOWNERS CODEOWNERS docs/CODEOWNERS; do
    if text="$(gh api "repos/$REPO/contents/$f?ref=$branch" -H "Accept: application/vnd.github.raw" 2>/dev/null)"; then
      printf '%s\n' "$text"
      break
    fi
  done
)"

owned() { # owned path [file]: does CODEOWNERS cover this folder (or file)? The last matching rule wins.
  local target="$1" kind="${2:-folder}" line pattern owners anchored part hit result=1
  local -a parts
  IFS='/' read -r -a parts <<< "$target"
  while IFS= read -r line; do
    line="${line%%#*}"
    read -r pattern owners <<< "$line"
    [ -n "${pattern:-}" ] || continue
    hit=0
    pattern="${pattern#\*\*/}"
    case "${pattern%/}" in */*) anchored=1 ;; *) anchored=0 ;; esac
    pattern="${pattern#/}"
    if [ "$anchored" = 1 ] && [[ "/$pattern" == */\* ]]; then
      # "folder/*" covers only the files directly inside, not its subfolders.
      pattern="/$pattern"; pattern="${pattern%/\*}"; pattern="${pattern#/}"
      part=""; [[ "$target" == */* ]] && part="${target%/*}"
      [ "$kind" = file ] && [ "$part" = "$pattern" ] && hit=1
    else
      pattern="${pattern%/\*\*}"; pattern="${pattern%/}"
      if [ "$anchored" = 1 ]; then
        [[ "$target" == "$pattern" || "$target" == "$pattern"/* ]] && hit=1
      else # without a slash, a pattern matches at any depth
        # shellcheck disable=SC2053
        for part in "${parts[@]}"; do [[ "$part" == $pattern ]] && hit=1; done
      fi
    fi
    if [ "$hit" = 1 ]; then
      result=1
      [ -n "${owners:-}" ] && result=0
      # An agent account must not be an owner.
      if [ -n "$BOT_USER" ] && tr -s ' \t' '\n' <<< "${owners:-}" | grep -qixF -- "@$BOT_USER"; then result=1; fi
    fi
  done <<< "$codeowners"
  return "$result"
}

protection() { gh api "repos/$REPO/branches/$branch/protection" --jq "$1" | grep -qx true; }
protection_readable() { gh api "repos/$REPO/branches/$branch/protection" >/dev/null 2>&1; }

echo "$REPO (branch $branch)"

if [ -n "$BOT_USER" ]; then
  check "agent account $BOT_USER has Write permission, not admin" bot_can_write
else
  skip "agent account permission (pass --bot-user LOGIN to check)"
fi

IFS=',' read -r -a label_list <<< "$LABELS"
for l in ${label_list[@]+"${label_list[@]}"}; do  # safe with an empty list in bash 3.2
  [ -n "$l" ] && check "label $l" has_label "$l"
done

check "AGENTS.md" exists AGENTS.md
check "CI in .github/workflows" exists .github/workflows
check "$ACCEPT_PATH/" exists "$ACCEPT_PATH"
check "CODEOWNERS protects /$ACCEPT_PATH/" owned "$ACCEPT_PATH"
check "CODEOWNERS protects /.github/" owned .github
if exists scripts >/dev/null 2>&1; then check "CODEOWNERS protects /scripts/" owned scripts; fi
# Files that can skip or replace the tests without touching them.
while IFS= read -r f; do
  [ -n "$f" ] && check "CODEOWNERS protects /$f" owned "$f" file
done <<< "$(gh api "repos/$REPO/git/trees/$branch?recursive=1" --jq '.tree[] | select(.type == "blob") | .path' 2>/dev/null \
  | grep -E '(^|/)(conftest\.py|pytest\.ini|tox\.ini|(jest|vitest|playwright)\.config\.[a-z]+)$' | head -20)"
check "CODEOWNERS covers the whole repository (*)" owned any-other-file file
if ! protection_readable; then
  echo "  NOTICE   cannot read the protection of $branch: there is none, your account is not admin,"
  echo "           or the repository uses rulesets. Check the next items by hand."
fi
check "$branch requires CI checks" protection '((.required_status_checks.contexts // []) + (.required_status_checks.checks // []) | length) > 0'
check "$branch requires code owner review" protection '.required_pull_request_reviews.require_code_owner_reviews == true'
# Owner review over the whole repository already means one approval on every PR.
every_pr_needs_approval() {
  protection '(.required_pull_request_reviews.required_approving_review_count // 0) >= 1' ||
    { owned any-other-file file && protection '.required_pull_request_reviews.require_code_owner_reviews == true'; }
}
check "$branch requires an approval on every PR" every_pr_needs_approval
check "$branch dismisses approvals after new commits" protection '.required_pull_request_reviews.dismiss_stale_reviews == true'

# Automated controls (standards/07-automated-controls.md). A check that runs but
# is not required does not protect the branch. Reported as a notice only.
required="$(gh api "repos/$REPO/branches/$branch/protection" --jq '.required_status_checks.contexts[]?' 2>/dev/null)"
IFS=',' read -r -a control_list <<< "$CONTROLS"
for c in ${control_list[@]+"${control_list[@]}"}; do
  [ -n "$c" ] || continue
  grep -qi "^$c" <<< "$required" || echo "  NOTICE   $branch does not require a check whose name starts with \"$c\""
done

echo "Missing: $MISSING. This does not check that CI really tests the product, nor the factory configuration."
[ "$MISSING" -eq 0 ]
