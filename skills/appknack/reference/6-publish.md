# Phase 6 · Publish everywhere

The bare minimum, every project that ships a program:

| Channel | Artifacts |
|---|---|
| One-liner | `install.sh` (Linux/macOS) and `install.ps1` (Windows), both with uninstall/purge that never touch user data |
| dra | `dra download --install OWNER/REPO` line in README |
| GitHub releases | binaries per OS/arch, archives, `SHA256SUMS` |
| Nix | flake: prebuilt package, `fromSource`, devShell; later nixpkgs |
| Arch | `PKGBUILD` (`-bin` and source) in repo → AUR |
| Debian/Ubuntu, Fedora | `.deb`, `.rpm` (cargo-deb / nfpm), later PPA/COPR |
| Flatpak / AppImage | for GUI apps |
| Windows | MSI (WiX) or MSIX, Scoop bucket, winget manifest, Chocolatey |
| macOS | `.app` in DMG, Homebrew tap (formula + cask) |
| Language registry | crates.io / npm / PyPI (and JSR for TS libs) |

- [ ] Repology badge/table in README to show where it's packaged.
