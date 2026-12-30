# Phase 3 · Integration with the system

- [ ] CLI on PATH in **every** terminal, even for GUI apps: install into a dir already on PATH (`~/.local/bin`, `/usr/bin`, Program Files + PATH, Homebrew prefix). Multiple commands only if necessary.
- [ ] Shell completions and integration for bash, zsh, fish, nushell, xonsh, sh, PowerShell, cmd.
- [ ] Descriptive subcommands with help (`integrate <what>`), `doctor` for diagnostics.
- [ ] Desktop: app-menu entry with the right category, good icons at all sizes, window identity matching its icon from the first frame, notifications, tray when useful, global keyboard shortcut.
- [ ] Service registered with the system when useful (systemd user unit, launchd agent, Windows service/Task Scheduler), plus a start-at-login option.
- [ ] Single-instance lock; integrations never point at build output.
- [ ] Never fail silently: failures loud, with what to do next; details in a log.
- [ ] Update system that knows how it was installed (pacman/brew/scoop/nix → tell the user that command; standalone → self-update).
