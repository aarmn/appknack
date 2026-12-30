#!/bin/sh
# APP installer for Linux and macOS.
#
#   curl -fsSL https://raw.githubusercontent.com/OWNER/REPO/main/install.sh | sh
#   sh install.sh --uninstall            # remove the program, menu entry and icon
#   sh install.sh --uninstall --purge    # also remove settings, logs and saved browser sessions
#
# Your archive (~/.local/share/APP/archive) is never removed by this script.
# Options: --version vX.Y.Z, --prefix DIR (default ~/.local). GH_TOKEN is used if set (private repo).
set -eu

REPO="OWNER/REPO"
PREFIX="${HOME}/.local"
VERSION="latest"
ACTION="install"
PURGE=0

while [ $# -gt 0 ]; do
  case "$1" in
    --uninstall) ACTION="uninstall" ;;
    --purge) PURGE=1 ;;
    --version) VERSION="$2"; shift ;;
    --prefix) PREFIX="$2"; shift ;;
    -h|--help) sed -n '2,10p' "$0"; exit 0 ;;
    *) echo "unknown option: $1" >&2; exit 2 ;;
  esac
  shift
done

BIN="$PREFIX/bin/APP"
APPS="${XDG_DATA_HOME:-$HOME/.local/share}/applications"
ICONS="${XDG_DATA_HOME:-$HOME/.local/share}/icons/hicolor/scalable/apps"
say() { printf '%s\n' "$*"; }

if [ "$ACTION" = "uninstall" ]; then
  rm -f "$BIN" "$APPS/APP.desktop" "$ICONS/APP.svg" \
        "${XDG_DATA_HOME:-$HOME/.local/share}/bash-completion/completions/APP" \
        "${XDG_DATA_HOME:-$HOME/.local/share}/zsh/site-functions/_APP" \
        "${XDG_CONFIG_HOME:-$HOME/.config}/fish/completions/APP.fish"
  command -v update-desktop-database >/dev/null 2>&1 && update-desktop-database "$APPS" 2>/dev/null || true
  if [ "$PURGE" = 1 ]; then
    rm -rf "${XDG_CONFIG_HOME:-$HOME/.config}/APP" "${XDG_STATE_HOME:-$HOME/.local/state}/APP" \
           "${XDG_DATA_HOME:-$HOME/.local/share}/APP/browser"
    say "Removed APP, its settings, logs and saved sessions."
  else
    say "Removed APP. Settings stay in ~/.config/APP (use --purge to remove them too)."
  fi
  say "Your archive is untouched: ${XDG_DATA_HOME:-$HOME/.local/share}/APP/archive"
  exit 0
fi

case "$(uname -s)" in
  Linux) OS=linux ;;
  Darwin) OS=darwin ;;
  *) say "This script is for Linux and macOS; on Windows use the .msi from the releases page."; exit 1 ;;
esac
case "$(uname -m)" in
  x86_64|amd64) ARCH=x64 ;;
  aarch64|arm64) ARCH=arm64 ;;
  *) say "Unsupported CPU: $(uname -m)"; exit 1 ;;
esac

AUTH=""
[ -n "${GH_TOKEN:-}" ] && AUTH="Authorization: Bearer $GH_TOKEN"
api() { if [ -n "$AUTH" ]; then curl -fsSL -H "$AUTH" -H "Accept: application/vnd.github+json" "$1"; else curl -fsSL "$1"; fi; }

if [ "$VERSION" = "latest" ]; then
  VERSION="$(api "https://api.github.com/repos/$REPO/releases/latest" | sed -n 's/.*"tag_name": *"\([^"]*\)".*/\1/p' | head -n1)"
  [ -n "$VERSION" ] || { say "Couldn't find the latest release (private repo? set GH_TOKEN)."; exit 1; }
fi
V="${VERSION#v}"
ASSET="APP-$V-$OS-$ARCH.tar.gz"

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
download() {
  # Release assets: through the API when authenticated (works for private repos), else the public URL.
  if [ -n "$AUTH" ]; then
    id="$(api "https://api.github.com/repos/$REPO/releases/tags/$VERSION" | tr ',' '\n' | grep -B3 "\"name\": *\"$1\"" | sed -n 's/.*"id": *\([0-9]*\).*/\1/p' | tail -n1)"
    curl -fsSL -H "$AUTH" -H "Accept: application/octet-stream" "https://api.github.com/repos/$REPO/releases/assets/$id" -o "$TMP/$1"
  else
    curl -fsSL "https://github.com/$REPO/releases/download/$VERSION/$1" -o "$TMP/$1"
  fi
}
say "Downloading APP $VERSION for $OS-$ARCH…"
download "$ASSET"
download SHA256SUMS
( cd "$TMP" && grep " $ASSET\$" SHA256SUMS | { command -v sha256sum >/dev/null && sha256sum -c - || shasum -a 256 -c -; } ) >/dev/null \
  || { say "Checksum mismatch; not installing."; exit 1; }

tar -xzf "$TMP/$ASSET" -C "$TMP"
mkdir -p "$PREFIX/bin"
install -m 755 "$TMP/APP" "$BIN"

if [ "$OS" = linux ]; then
  mkdir -p "$APPS" "$ICONS"
  install -m 644 "$TMP/APP.desktop" "$APPS/APP.desktop"
  sed -i "s|^Exec=APP|Exec=$BIN|" "$APPS/APP.desktop"
  install -m 644 "$TMP/APP.svg" "$ICONS/APP.svg"
  command -v update-desktop-database >/dev/null 2>&1 && update-desktop-database "$APPS" 2>/dev/null || true
fi

# Shell completions, where the shell looks for them without any rc edits (needs `APP completions <shell>`).
D="${XDG_DATA_HOME:-$HOME/.local/share}"
if "$BIN" completions bash >/dev/null 2>&1; then
  mkdir -p "$D/bash-completion/completions" "$D/zsh/site-functions" "${XDG_CONFIG_HOME:-$HOME/.config}/fish/completions"
  "$BIN" completions bash > "$D/bash-completion/completions/APP"
  "$BIN" completions zsh > "$D/zsh/site-functions/_APP"
  "$BIN" completions fish > "${XDG_CONFIG_HOME:-$HOME/.config}/fish/completions/APP.fish"
fi

say "Installed APP $VERSION to $BIN"
case ":$PATH:" in *":$PREFIX/bin:"*) ;; *) say "Add $PREFIX/bin to your PATH to run 'APP' from anywhere." ;; esac
say "Next: APP --help"
