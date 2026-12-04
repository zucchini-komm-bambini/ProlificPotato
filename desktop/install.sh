#!/usr/bin/env bash
# Installiert das Trautonium als Desktop-App für den aktuellen Benutzer
# (Omarchy oder ein anderes Linux mit Chromium und Python 3). Kein root nötig.
# Erneut ausführen, um nach einem "git pull" zu aktualisieren.
set -euo pipefail

repo="$(cd "$(dirname "$0")/.." && pwd)"
data="${XDG_DATA_HOME:-$HOME/.local/share}"
app="$data/trautonium"

command -v python3 >/dev/null || { echo "python3 fehlt: sudo pacman -S python" >&2; exit 1; }

mkdir -p "$app" "$HOME/.local/bin" "$data/applications" "$data/icons/hicolor/512x512/apps"
rm -rf "$app/www"
cp -r "$repo/docs" "$app/www"
install -m 755 "$repo/desktop/trautonium" "$HOME/.local/bin/trautonium"
install -m 644 "$repo/docs/icon-512.png" "$data/icons/hicolor/512x512/apps/trautonium.png"
sed "s|@BIN@|$HOME/.local/bin/trautonium|" "$repo/desktop/trautonium.desktop" \
  > "$data/applications/trautonium.desktop"
command -v update-desktop-database >/dev/null && update-desktop-database "$data/applications" || true

echo "Installiert. Start über den App-Starter (Super + Leertaste): Trautonium"
