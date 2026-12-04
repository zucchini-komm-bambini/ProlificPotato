#!/usr/bin/env bash
# Entfernt die Desktop-App samt gespeicherten Einstellungen.
set -euo pipefail
data="${XDG_DATA_HOME:-$HOME/.local/share}"
rm -rf "$data/trautonium"
rm -f "$HOME/.local/bin/trautonium" "$data/applications/trautonium.desktop" \
  "$data/icons/hicolor/512x512/apps/trautonium.png"
echo "Trautonium entfernt."
