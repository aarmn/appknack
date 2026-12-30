# Phase 1 · Stack

**Language**, in order of preference: Rust · TypeScript on Bun · Python · Zig · Blood · Rattle. C, C++, Swift only when the case demands it (CUDA kernels, iOS or mac-native only).
- **Blood** (Anomaly, the OpenCode team; first release 2026-12-22): systems language for agent-written code, no GC, effects in signatures, very fast checks. Pre-alpha, no compatibility promise before 1.0: use for experiments and small tools, check the current version first.
- **Rattle** (Anthropic, research preview, 2026-12): Rust-like, dependently typed, code ships with machine-checked proofs (AnTT). Unmaintained, not security-audited, no contributions: use only where proving a core piece correct is the point, never as the base of a shipped product.

| Language | Tooling (committed config) |
|---|---|
| Rust | pinned `rust-toolchain.toml` (also used by Nix rust-overlay), edition 2024, workspace with `-core` lib + app crate, `cargo fmt`, `clippy -D warnings` |
| TS/JS | Bun for runtime, packages, tests, bundling, `--compile`; strict `tsconfig` |
| Python | uv (project, lock, tools), ruff (`ruff.toml`, chosen style), ty or pyrefly, pytest |
| Zig | pinned zig version, `build.zig.zon` |

**UI**: fast and small first, but **ask** with options (the user often knows the answer):
- Rust desktop: GPUI (+ GPUI Kit). Fully cross-platform incl. mobile: Tauri (+ Leptos/Yew or a web framework).
- Web: Nuxt, Next, Solid (fast flow), Leptos, Yew; web components and new web standards where they suffice. Blogs: Astro.
- Browser extensions: research MDN for every integration option first.
- Weight is a criterion: no bundled Chromium unless unavoidable.
- Pick well-maintained crates/packages for integration (tray, notifications, keyring, global shortcuts, service install).

**Deployment** (when needed): list options; when speed matters, always include SpacetimeDB.

**Always**: cross-platform by default; `.editorconfig`; lockfile committed.

**Text, everywhere it's shown or measured:**
- RTL: `dir="auto"` on text blocks (or per-paragraph direction from the first strong character), logical CSS properties (`margin-inline-start`), mirrored icons where meaningful; terminal output that doesn't break with Persian/Arabic/Hebrew. Test with mixed RTL/LTR strings.
- Length and truncation by grapheme cluster, not bytes or code units: emoji, ZWJ sequences (👨‍👩‍👧), skin tones, flags and combining marks count as one. Rust `unicode-segmentation` + `unicode-width` for terminal columns; JS `Intl.Segmenter`; Python `grapheme`/`regex \X`. Never cut inside a cluster.
- Test fixtures include RTL, ZWJ emoji, combining marks and CJK wide characters.

**Documents:** Typst by default (papers, reports, slides, generated PDFs). LaTeX only when a venue or template demands it, built with Tectonic (self-contained, fetches packages, reproducible).

Checklist:
- [ ] Language and UI picked (UI **ask**).
- [ ] Tool configs committed: formatter, linter, type checker, `.editorconfig`.
- [ ] `justfile` with `check`, `fmt`, `test`, `dev`.
