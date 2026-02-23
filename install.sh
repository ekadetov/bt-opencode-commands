#!/bin/bash
set -e

COMMANDS_DIR="$HOME/.config/opencode/commands"
REPO_URL="https://github.com/ekadetov/bt-opencode-commands.git"
TMP_DIR=$(mktemp -d)

echo "Installing bt commands for OpenCode..."

git clone --quiet "$REPO_URL" "$TMP_DIR"
mkdir -p "$COMMANDS_DIR"
cp "$TMP_DIR"/commands/bt-*.md "$COMMANDS_DIR/"
rm -rf "$TMP_DIR"

echo "Installed commands:"
ls "$COMMANDS_DIR"/bt-*.md | xargs -n1 basename
echo ""
echo "Done. Run /bt-help in OpenCode to get started."
