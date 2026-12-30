---
name: appknack
description: End-to-end pipeline for making software apps, CLIs, desktop tools and plugins — from brief and stack choice through architecture, system integration, the build loop, local-first `just` release flows with GitHub CI, publishing to every package manager, and the README. Use when starting a new app or plugin, setting up or auditing a repo (justfile, CI, packaging, installers, README, badges), preparing a release, or adding desktop/shell integration. Not for AI models or research code.
---

# appknack

A repeatable way to take an app from idea to "installed everywhere". Work through the phases in order for a new project; for an existing one, jump to the phase that matches the task and run its checklist.

## Phases

| # | Phase | Read | Done when |
|---|---|---|---|
| 0 | Brief | [reference/0-brief.md](reference/0-brief.md) | brief agreed; forks decided; prior art read |
| 1 | Stack | [reference/1-stack.md](reference/1-stack.md) | language + UI picked; tool configs committed; `just check` green |
| 2 | Architecture | [reference/2-architecture.md](reference/2-architecture.md) | core is plain functions + events; interfaces at feature parity |
| 3 | System integration | [reference/3-integration.md](reference/3-integration.md) | on PATH everywhere, completions, menu entry, service, doctor |
| 4 | Build loop | [reference/4-build-loop.md](reference/4-build-loop.md) | each feature: check, verify for real, commit |
| 5 | Release | [reference/5-release.md](reference/5-release.md) | `just release X.Y.Z` + CI produce a GitHub release |
| 6 | Publish | [reference/6-publish.md](reference/6-publish.md) | installable from every channel in the table |
| 7 | README | [reference/7-readme.md](reference/7-readme.md) | template followed; badges resolve; installs tested |
| 8 | Docs | [reference/8-docs.md](reference/8-docs.md) | TODO.md, license, CLAUDE.md/AGENTS.md |

Always apply [reference/working-together.md](reference/working-together.md). A typical timeline is in [reference/schedule.md](reference/schedule.md).

## Templates

Copy from [templates/](templates/) and replace `APP`, `OWNER`, `REPO`, `PKG`:
`README.template.md`, `justfile`, `package.sh` (→ `scripts/`), `ci.yml` and `release.yml` (→ `.github/workflows/`), `flake.nix`, `PKGBUILD` (→ `packaging/arch/`), `install.sh`, `install.ps1`, `.editorconfig`, `ruff.toml`, `gitignore` (→ `.gitignore`).

## Non-negotiables

- The core never prints or prompts; CLI, TUI, GUI, web and MCP are consumers with the same features.
- Every flow is a `just` recipe first (works locally, on every OS); CI runs the same recipes.
- Text is RTL-safe and measured by grapheme cluster (emoji, ZWJ sequences count as one).
- Never fail silently: collect errors, say what to do next, keep details in a log.
- Ask before anything outward-facing (public repo, publishing, tags) unless the user already said to; then say how it was done.
- Report what's verified and what isn't; real devices for hardware features.
