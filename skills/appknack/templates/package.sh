#!/usr/bin/env bash
# scripts/package.sh [rust-target] — stage dist/APP-<version>-<target>/ with the binary,
# completions for every shell, desktop file, icons, service unit and licenses. CI archives it.
set -euo pipefail
cd "$(dirname "$0")/.."
version=$(sed -n 's/^version = "\(.*\)"/\1/p' Cargo.toml | head -1)
rust=${1:-$(rustc -vV | sed -n 's/^host: //p')}
case "$rust" in
  x86_64-unknown-linux-*) t=linux-x64 ;;  aarch64-unknown-linux-*) t=linux-arm64 ;;
  x86_64-apple-darwin) t=darwin-x64 ;;    aarch64-apple-darwin) t=darwin-arm64 ;;
  x86_64-pc-windows-*) t=windows-x64 ;;   *) t=$rust ;;
esac
ext=""; [[ $t == windows-* ]] && ext=".exe"
stage="dist/APP-$version-$t"
cargo build --release --locked --target "$rust"
bin="target/$rust/release/APP$ext"
rm -rf "$stage" && mkdir -p "$stage"/{completions,share/applications,share/icons/hicolor/scalable/apps,share/systemd/user}
install -m755 "$bin" "$stage/"
cp README.md LICENSE-MIT LICENSE-APACHE "$stage/"
[ -f packaging/linux/APP.desktop ] && cp packaging/linux/APP.desktop "$stage/share/applications/"
[ -f packaging/linux/APP.service ] && cp packaging/linux/APP.service "$stage/share/systemd/user/"
[ -f assets/APP.svg ] && cp assets/APP.svg "$stage/share/icons/hicolor/scalable/apps/"
# Completions: clap_complete (+ clap_complete_nushell) behind `APP completions <shell>`.
if [[ $t != windows-* ]] || command -v wine >/dev/null; then
  for sh in bash zsh fish elvish powershell nushell; do
    case $sh in bash) f=APP.bash ;; zsh) f=_APP ;; fish) f=APP.fish ;; elvish) f=APP.elv ;; powershell) f=_APP.ps1 ;; nushell) f=APP.nu ;; esac
    "$bin" completions $sh > "$stage/completions/$f" 2>/dev/null || rm -f "$stage/completions/$f"
  done
fi
echo "$stage"
