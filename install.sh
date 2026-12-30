#!/usr/bin/env bash
# Symlink each skill in skills/ into Claude, Antigravity, Copilot, and Codex global skill dirs.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC_DIR="$REPO_DIR/skills"

TARGETS=(
  "$HOME/.claude/skills"
  "$HOME/.gemini/config/skills"
  "$HOME/.copilot/skills"
  "$HOME/.codex/skills"
)

link_target() {
  local dest="$1"

  # Migrate legacy directory-level symlink pointing into this repo
  if [ -L "$dest" ]; then
    local target
    target="$(readlink "$dest")"
    case "$target" in
      "$REPO_DIR"*) rm "$dest" ;;
      *) echo "Skipping $dest (symlink points elsewhere: $target)"; return 0 ;;
    esac
  fi

  mkdir -p "$dest"

  # Remove stale symlinks pointing into this repo
  for existing in "$dest"/*; do
    [ -L "$existing" ] || continue
    local target
    target="$(readlink "$existing")"
    case "$target" in
      "$REPO_DIR"*)
        if [ ! -e "$existing" ]; then
          rm "$existing"
        fi
        ;;
    esac
  done

  # Symlink each skill directory
  for skill_dir in "$SRC_DIR"/*/; do
    [ -d "$skill_dir" ] || continue
    local name
    name="$(basename "$skill_dir")"
    local link="$dest/$name"
    if [ -L "$link" ]; then
      rm "$link"
    elif [ -e "$link" ]; then
      rm -rf "$link"
    fi
    ln -s "${skill_dir%/}" "$link"
  done

  echo "Linked skills -> $dest"
}

for target in "${TARGETS[@]}"; do
  link_target "$target"
done
