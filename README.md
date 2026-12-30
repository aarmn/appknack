<p align="center"><img src="assets/appknack.svg" width="96" alt=""></p>

<h1 align="center">appknack</h1>

<p align="center"><b>A knack for apps: one pipeline from "I have an idea" to "installed everywhere".</b><br>
<sub>An agent skill, so your coding agent ships software the same way every time.</sub></p>

<p align="center">
<a href="LICENSE-MIT"><img src="https://img.shields.io/badge/license-MIT%20OR%20Apache--2.0-blue?style=flat-square" alt="license"></a>
<a href="https://github.com/aarmn/appknack/releases"><img src="https://img.shields.io/github/v/release/aarmn/appknack?style=flat-square" alt="release"></a>
<a href="https://agentskills.io"><img src="https://img.shields.io/badge/format-Agent%20Skill-8A2BE2?style=flat-square" alt="Agent Skill"></a>
<a href="https://github.com/aarmn/appknack/stargazers"><img src="https://img.shields.io/github/stars/aarmn/appknack?style=flat-square" alt="stars"></a>
</p>

<p align="center"><a href="#install">Install</a> • <a href="#whats-inside">What's inside</a> • <a href="#use-it">Use it</a> • <a href="#principles">Principles</a></p>

## Why

Every new project re-decides the same things: which stack, how to release, which package managers, what goes in the README, why the app icon is wrong on Linux. Then forgets half of them. appknack writes those decisions down once, as phases with checklists and copy-ready templates, so an agent (or you) works through them instead of improvising.

It's opinionated: `just` for every flow, local-first releases that CI repeats, publishing to every channel people actually install from, and a README people enjoy reading.

## What's inside

| Phase | You get |
|---|---|
| 0 · Brief | what to settle before code; reading prior art first |
| 1 · Stack | language order (Rust, TS on Bun, Python, Zig, Blood, Rattle), UI options, tool configs, RTL and emoji-correct text, Typst for docs |
| 2 · Architecture | core as plain functions with events; CLI, TUI, GUI, web and MCP at feature parity |
| 3 · Integration | PATH in every terminal, completions for 8 shells, menu entry, tray, global shortcut, service, `doctor` |
| 4 · Build loop | check → verify for real → commit, per feature |
| 5 · Release | `just release X.Y.Z` + GitHub CI, resumable steps, checksums from what GitHub serves |
| 6 · Publish | one-liners, dra, Nix, AUR, deb/rpm, Flatpak, MSI/Scoop/winget, DMG/Homebrew, language registries |
| 7 · README | section order, badge row, install matrix, shell blocks, voice |
| 8 · Docs | TODO.md incident log, license, agent instructions |

Templates: `README.template.md`, `justfile`, `package.sh`, `ci.yml`, `release.yml`, `flake.nix`, `PKGBUILD`, `install.sh`, `install.ps1`, `.editorconfig`, `ruff.toml`, `gitignore`.

## Install

**Claude Code**

```sh
/plugin marketplace add aarmn/appknack
/plugin install appknack@appknack
```

**Any agent that reads Agent Skills** (Codex, OpenCode, Cursor, …): copy `skills/appknack/` into its skills folder, for example:

```sh
git clone https://github.com/aarmn/appknack
cp -r appknack/skills/appknack ~/.claude/skills/        # Claude Code, by hand
cp -r appknack/skills/appknack ~/.config/opencode/skills/ # OpenCode
```

## Use it

Ask for what you're doing; the skill loads when it fits:

- "Start a new CLI for … with appknack"
- "Set up releases and packaging for this repo"
- "Audit this repo against appknack: what's missing?"
- "Write the README for this project"

Or call it directly: `/appknack`.

## Principles

- The core never prints or prompts; every interface gets the same features.
- Every flow is a `just` recipe first; CI runs the same recipes.
- Never fail silently: errors are collected, with what to do next.
- Ask before anything public; report what's verified and what isn't.

## Limitations

- Written from real projects ([quickie](https://github.com/aarmn/quickie), reconquista), so it leans Rust and Bun; Python and Zig sections are thinner.
- The `flake.nix` and installer templates need a first real release to fill in hashes.
- AI models and research code need a different flow (observability, ablations); not covered yet.

## License

MIT OR Apache-2.0, at your option.

<p align="center"><sub>Made with 💝 and ✨ as AARMN The Limitless by Claude</sub></p>
