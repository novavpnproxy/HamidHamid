#!/usr/bin/env sh
# Install the tracked NovaVPN hooks into this checkout's local .git/hooks.
set -eu

ROOT=$(git rev-parse --show-toplevel 2>/dev/null) || {
  echo "Run this script from inside a NovaVPN Git checkout." >&2
  exit 1
}
HOOK_SOURCE="$ROOT/scripts/git-hooks"
HOOK_DEST=$(git rev-parse --git-path hooks)

for hook in pre-commit pre-push; do
  source_file="$HOOK_SOURCE/$hook"
  target_file="$HOOK_DEST/$hook"

  if [ ! -f "$source_file" ]; then
    echo "Missing hook source: $source_file" >&2
    exit 1
  fi

  if [ -e "$target_file" ] && ! grep -q "NovaVPN" "$target_file" 2>/dev/null; then
    echo "Existing non-NovaVPN hook found: $target_file" >&2
    echo "Back it up or review it manually; installer will not overwrite it." >&2
    exit 1
  fi

  cp "$source_file" "$target_file"
  chmod +x "$target_file"
  echo "Installed $hook"
done

echo "NovaVPN Git hooks installed in: $HOOK_DEST"
