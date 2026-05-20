#!/usr/bin/env bash
set -euo pipefail

command -v jq >/dev/null || { echo "ERROR: jq is required but not installed."; exit 1; }

DEST="$HOME/.claude"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Installing claude-burritos to $DEST..."

cp "$SCRIPT_DIR/junkfood-items.sh" "$DEST/junkfood-items.sh"
cp "$SCRIPT_DIR/statusline.sh" "$DEST/statusline.sh"
cp "$SCRIPT_DIR/burritos.sh" "$DEST/burritos.sh"
chmod +x "$DEST/statusline.sh" "$DEST/burritos.sh"

mkdir -p "$DEST/commands"
cp "$SCRIPT_DIR/commands/burritos.md" "$DEST/commands/burritos.md"

SETTINGS="$DEST/settings.json"
if [ -f "$SETTINGS" ]; then
  if ! jq . "$SETTINGS" >/dev/null 2>&1; then
    echo ""
    echo "ERROR: $SETTINGS is not valid JSON. Please fix it manually and re-run."
    exit 1
  fi
  if jq -e '.status_line' "$SETTINGS" >/dev/null 2>&1; then
    echo ""
    echo "settings.json already has a status_line entry."
    echo "Make sure it points to: $DEST/statusline.sh"
  else
    tmp=$(mktemp)
    jq '. + {"status_line": {"command": "'"$DEST/statusline.sh"'"}}' "$SETTINGS" > "$tmp" && mv "$tmp" "$SETTINGS"
    echo "Added status_line to settings.json"
  fi
else
  printf '{"status_line": {"command": "%s"}}\n' "$DEST/statusline.sh" > "$SETTINGS"
  echo "Created settings.json with status_line"
fi

echo ""
echo "Done! Restart Claude Code to see junk food equivalents in your status line."
echo "Run /burritos to see lifetime stats."
