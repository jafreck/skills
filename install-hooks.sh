#!/usr/bin/env bash
# Install git hooks that auto-sync skills to ~/.claude and ~/.gemini/config after git operations
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
HOOKS_DIR="$REPO_DIR/.git/hooks"

sync_now() {
  local dest="$1"
  if [ -L "$dest" ]; then
    return 0
  fi
  mkdir -p "$dest"
  rsync --archive --delete "$REPO_DIR/.claude/skills/" "$dest/"
}

for hook in post-merge post-checkout post-commit; do
  cat > "$HOOKS_DIR/$hook" <<EOF
#!/usr/bin/env bash
set -euo pipefail

sync_skills() {
  local dest="\$1"
  if [ -L "\$dest" ]; then
    return 0
  fi
  mkdir -p "\$dest"
  rsync --archive --delete "$REPO_DIR/.claude/skills/" "\$dest/"
}

sync_skills "\$HOME/.claude/skills"
sync_skills "\$HOME/.gemini/config/skills"
EOF
  chmod +x "$HOOKS_DIR/$hook"
  echo "Installed $hook"
done

GLOBAL_HOOKS_PATH="$(git -C "$REPO_DIR" config --get core.hooksPath || true)"
if [ -n "$GLOBAL_HOOKS_PATH" ]; then
  EXPANDED_PATH="${GLOBAL_HOOKS_PATH/#\~/$HOME}"
  if [ ! -x "$EXPANDED_PATH/post-commit" ]; then
    git -C "$REPO_DIR" config --local core.hooksPath .git/hooks
    echo "Set local core.hooksPath=.git/hooks (global hooksPath lacked post-commit)"
  fi
fi

sync_now "$HOME/.claude/skills"
sync_now "$HOME/.gemini/config/skills"

echo "Done. Skills synced and hooks installed for ~/.claude/skills and ~/.gemini/config/skills."
