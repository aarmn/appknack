<!-- Replace OWNER, REPO, PKG, Name. Delete badges and rows for channels the project doesn't use yet. -->
<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/logo-dark.svg">
    <img src="assets/logo.svg" width="112" alt="">
  </picture>
</p>

<h1 align="center">Name</h1>

<p align="center"><b>One benefit-first line, with a hook.</b><br>
<sub>Name: where the name comes from, if it has a story.</sub></p>

<p align="center">
<a href="https://github.com/OWNER/REPO/actions"><img src="https://img.shields.io/github/actions/workflow/status/OWNER/REPO/ci.yml?branch=main&style=flat-square&label=CI" alt="CI"></a>
<a href="https://codecov.io/gh/OWNER/REPO"><img src="https://img.shields.io/codecov/c/github/OWNER/REPO?style=flat-square&logo=codecov" alt="coverage"></a>
<a href="LICENSE"><img src="https://img.shields.io/github/license/OWNER/REPO?style=flat-square" alt="license"></a>
<a href="https://github.com/OWNER/REPO/releases"><img src="https://img.shields.io/github/v/release/OWNER/REPO?style=flat-square" alt="release"></a>
<a href="https://github.com/OWNER/REPO/releases"><img src="https://img.shields.io/github/downloads/OWNER/REPO/total?style=flat-square&logo=github" alt="downloads"></a>
<a href="https://crates.io/crates/PKG"><img src="https://img.shields.io/crates/v/PKG?style=flat-square&logo=rust" alt="crates.io"></a>
<a href="https://aur.archlinux.org/packages/PKG"><img src="https://img.shields.io/aur/version/PKG?style=flat-square&logo=archlinux&logoColor=white" alt="AUR"></a>
<a href="https://repology.org/project/PKG/versions"><img src="https://img.shields.io/repology/repositories/PKG?label=in%20repositories&style=flat-square" alt="repositories"></a>
<a href="https://nixos.org"><img src="https://img.shields.io/badge/built_with-nix-7d81f7?logo=nixos&logoColor=white&style=flat-square" alt="nix"></a>
</p>

<p align="center"><a href="#install">Install</a> • <a href="#quick-start">Quick start</a> • <a href="#usage">Usage</a> • <a href="#configuration">Configuration</a> • <a href="#faq">FAQ</a></p>

<p align="center"><img src="assets/demo.gif" alt="Name in action" width="760"></p>

## Why

Two or three sentences: the itch, who it's for, why not the obvious alternative.
Every feature is available from every interface (CLI, TUI, GUI, MCP); only how you reach it differs.

## Features

- 🎯 **Lead-in**: what it does for you.
- ⚡ **Lead-in**: …
- 🔌 **MCP**: let your AI assistant use it.

## Quick start

```sh
curl -fsSL https://raw.githubusercontent.com/OWNER/REPO/main/install.sh | sh
PKG init        # first-time setup
PKG             # go
```

## Install

```sh
# Linux / macOS
curl -fsSL https://raw.githubusercontent.com/OWNER/REPO/main/install.sh | sh
# Windows (PowerShell)
irm https://raw.githubusercontent.com/OWNER/REPO/main/install.ps1 | iex
```

| Platform | Source | Command |
|---|---|---|
| Any | Prebuilt via [dra](https://github.com/devmatteini/dra) | `dra download --install --output ~/.local/bin OWNER/REPO` |
| Any | Nix | `nix run github:OWNER/REPO` · `nix profile install github:OWNER/REPO` |
| Any | crates.io / PyPI / npm | `cargo install PKG --locked` · `uv tool install PKG` · `bun add -g PKG` |
| Arch | AUR | `paru -S PKG-bin` |
| Debian / Ubuntu | .deb | `sudo apt install ./PKG_X.Y.Z_amd64.deb` |
| Fedora | .rpm / COPR | `sudo dnf install PKG` |
| macOS / Linux | Homebrew | `brew install OWNER/tap/PKG` |
| Windows | Scoop · winget · MSI | `scoop install PKG` · `winget install OWNER.PKG` · [MSI](https://github.com/OWNER/REPO/releases/latest) |

[![Packaging status](https://repology.org/badge/vertical-allrepos/PKG.svg?columns=3&exclude_unsupported=1)](https://repology.org/project/PKG/versions)

Uninstall: `install.sh --uninstall` (add `--purge` for settings; your data is never removed), or your package manager.

## Shell integration

<details><summary>Bash</summary>

`~/.bashrc`:
```sh
eval "$(PKG init bash)"
```
</details>
<details><summary>Zsh</summary>

`~/.zshrc`:
```sh
eval "$(PKG init zsh)"
```
</details>
<details><summary>Fish</summary>

`~/.config/fish/config.fish`:
```fish
PKG init fish | source
```
</details>
<details><summary>Nushell</summary>

```nu
PKG init nushell | save -f ~/.PKG.nu
# then in config.nu:
source ~/.PKG.nu
```
</details>
<details><summary>Xonsh</summary>

`~/.xonshrc`:
```python
execx($(PKG init xonsh), 'exec', __xonsh__.ctx, filename='PKG')
```
</details>
<details><summary>PowerShell</summary>

Add to `$PROFILE`:
```powershell
Invoke-Expression (& { (PKG init powershell | Out-String) })
```
</details>
<details><summary>Cmd</summary>

With [Clink](https://chrisant996.github.io/clink/), create `%LocalAppData%\clink\PKG.lua`:
```lua
load(io.popen('PKG init cmd'):read("*a"))()
```
</details>
<details><summary>Any POSIX sh</summary>

```sh
eval "$(PKG init posix)"
```
</details>

## Usage

```sh
PKG thing            # does the thing
PKG thing --flag     # with the flag
```

| Flag | Default | What it does |
|---|---|---|
| `--flag` | off | … |

The same actions live in the app (Actions panel) and in the MCP server (`PKG mcp`).

## Configuration

`~/.config/PKG/config.toml` (Windows: `%AppData%\PKG\config.toml`). Every line is optional:

```toml
# example
```

## How it works

A short tour of the architecture and the main flow, with a diagram if it helps.

## FAQ

**How do you say it?** …

## Limitations

- What it doesn't do (yet), honestly.

## Contributing

```sh
just          # list tasks
just check    # format, lint, types, tests
just dev      # run from source
```

## Credits

Inspired by … · Uses … (license).

## License

MIT OR Apache-2.0.

<p align="center"><sub>Made with 💝 and ✨ as AARMN The Limitless by Claude</sub></p>
