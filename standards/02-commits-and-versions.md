**English** | [Español](../docs/es/standards/02-commits-and-versions.md)

# Commits, versions and changelog

## Commit messages: Conventional Commits 1.0.0
Format: `type(optional scope): short description`

| Type | When | Effect on version |
|---|---|---|
| `feat` | New feature | Bumps MINOR |
| `fix` | Bug fix | Bumps PATCH |
| `docs` | Documentation only | None |
| `test` | Tests only | None |
| `refactor` | Code change without behavior change | None |
| `chore`, `ci`, `build` | Maintenance, continuous integration, build | None |
| `!` after the type, or `BREAKING CHANGE:` in the footer | Breaking change | Bumps MAJOR |

Examples: `feat(importer): read .csv export files` · `fix(status): do not mark green without evidence` · `feat(api)!: change findings format`

## Version numbers: Semantic Versioning 2.0.0
`MAJOR.MINOR.PATCH` (for example `1.4.2`):
- **MAJOR**: breaking changes (for example, an API that stops accepting what it accepted before).
- **MINOR**: new backward-compatible features.
- **PATCH**: backward-compatible fixes.
- The first version used by real customers is **1.0.0**.
- Pre-releases: `1.0.0-rc.1` (release candidate).

## Changelog: Keep a Changelog
`CHANGELOG.md` in the repository root, with sections per version: Added, Changed, Deprecated, Removed, Fixed, Security. The `[Unreleased]` section collects what is coming. Template in [`../templates/10-readme-and-changelog.md`](../templates/10-readme-and-changelog.md).

> Note: **design** documents do not keep a version history (a rule of `DECISIONS.md`). History lives in Git and in the code changelog.
