# Phase 2 · Architecture

- [ ] Core = plain functions (or a sans-IO state machine) that report progress as events and return results. Nothing in the core prints or prompts.
- [ ] Interfaces consume the core: CLI, TUI, GUI, web, **MCP server**. **Feature parity**: the same features everywhere, only the way you reach them differs (say so in the README).
- [ ] Decisions are data: the core returns options; each interface asks its own way (prompt, form, MCP refuses by default and the agent asks the user).
- [ ] Parallel and async where possible (pools with pacing for remote services).
- [ ] Resumable: continue instead of redo; a `--fresh`/`clear-cache` flag to start over.
- [ ] Config: `config.toml` or KDL (hand-written, commented, every default shown); JSON only as JSON5 with comments. Machine-written state in a separate file. A settings page in the GUI that edits the same values. XDG/AppData/Library paths via a dirs crate.
- [ ] Secrets in the OS keyring.
- [ ] Data compressed unless it must stay human/machine readable.
- [ ] Experimental features behind flags.
- [ ] Stable core extracted into a library when reusable.
