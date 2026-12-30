# Phase 5 · Release

**Versioning**: semver for apps and plugins (0.x until the interface is stable; patch = fixes, minor = features, major = breaking). semver+date or calver for data and AI models.
**Trigger**: explicit only, by the user ("release", or `just release X.Y.Z`). Suggest a release when user-visible changes have piled up; never tag on my own.

Local-first, with CI on GitHub doing the same flows:
- [ ] `just release X.Y.Z ["msg"]`, every step its own recipe so a failed release resumes:
  commit pending → preflight (on main, clean, tag free) → check → bump (manifest, lock, explicit `vX.Y.Z` strings) → nix build → tag + push → GitHub release (notes from git log + install lines) → package manifests updated.
- [ ] CI on GitHub (`.github/workflows`): check on every push/PR (with coverage upload); on tag: cross-build all targets, installers, `SHA256SUMS`, attach to the release; no debug files.
- [ ] Package hashes taken from the files GitHub actually serves; `--version` checked before upload.
- [ ] Steps depending on an external service (AUR, store accounts) can be switched off, with a note in `TODO.md`.
- [ ] **ask** before publishing unless the user already said "publish"; afterwards say how it was done.
