# Phase 7 · README

Template: [`../templates/README.template.md`](../templates/README.template.md). Built from the user's own repos (quickie, squeekie, vrushie, vibecopy, negahban, radixhopper, aa-script) and zoxide, starship, ripgrep, uv, bun, atuin, bat, eza, dra, lazygit, nushell.

**Voice (keep it):** playful and personal. Benefit-first one-line tagline with a hook ("Stop the madness. Start the vibe."). A name-origin line where the name has a story. Emoji in feature bullets, one each with a bold lead-in. Headings may use emoji for small/fun tools; serious tools (quickie style) use a centered SVG logo and plain headings. Footer signature: `Made with 💝 and ✨ as AARMN The Limitless by <models>` (honest about AI help).

**Sections, in order:**
1. Centered logo (light/dark `<picture>`), `# Name`, tagline, optional name origin.
2. Badge row, `flat-square`: build/quality (CI, coverage, license) · distribution (release, downloads, crates/PyPI/npm, AUR, Repology, Nix) · community (stars, Discord/Matrix if any). Optional `•` nav line for long READMEs.
3. Demo GIF or screenshot, before any prose.
4. Why: elevator pitch (who it's for, why not the obvious alternative); "why you might not want it" builds trust.
5. Features: emoji bullets.
6. Quick start: 3 lines, install to first result.
7. Install: one-liner first, then the matrix table (OS package managers, language registry, Nix, dra, Homebrew, Scoop/winget), then per-OS `<details>`. Repology vertical table.
8. Shell integration / setup: one `<details>` per shell (bash, zsh, fish, nushell, xonsh, sh, PowerShell, cmd via Clink).
9. Usage: commented example commands, then a flag table; the same in GUI/TUI/MCP (feature-parity line).
10. Configuration: config file path, example, env vars.
11. How it works: architecture and main flow (squeekie style); comparison table if useful.
12. FAQ (with personality) and Limitations (honest).
13. Integrations table (third-party tools that work with it).
14. Contributing and build from source (`just check`, `just dev`).
15. Credits / inspired by (with licenses), License.
16. Footer signature.

**Make it interesting:** rant-style pitch (lazygit), "why / why not" (ripgrep), demo right under the badges (dra), collapsible per-OS/per-shell blocks (zoxide, starship), real rendered output in examples (nushell), FAQ with a pronunciation line (uv), "Inspired by" section (starship).

**Fix in old repos:** no CI/coverage badges anywhere yet (negahban has them commented out); HyperFast still has a "TODO: Logo, and Badges" placeholder.

- [ ] README follows the template; every badge resolves; install commands tested on a clean machine per channel.
