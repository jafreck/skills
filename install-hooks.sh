#!/usr/bin/env bash
# Install git hooks that auto-sync skills to ~/.claude and ~/.gemini/config after git operations
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
HOOKS_DIR="$REPO_DIR/.git/hooks"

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

echo "Done. Skills will auto-sync to ~/.claude/skills and ~/.gemini/config/skills on commit, pull, and branch switch."
