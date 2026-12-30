# skills

These are mine, but you can have them.

Auto-synced to `~/.claude/skills` and `~/.gemini/config/skills` (Antigravity) on commit/checkout/pull.

## Setup

```bash
git clone <this-repo> ~/Source/skills
cd ~/Source/skills
./install-hooks.sh   # auto-sync on every commit/pull/branch switch
```

## Skills

| Skill | Description |
|---|---|
| `/first-principles-audit` | Ruthlessly audit a project, subsystem, or recent changes from first principles to simplify and cut complexity |
| `/issue-triage-and-fix` | Skeptically evaluate open GitHub issues and open clean PRs for the ones worth fixing |
| `/pr-triage-review` | Skeptically review or triage GitHub PRs and decide whether to merge, simplify, fix, or close |

## Adding a skill

```bash
mkdir .claude/skills/my-skill
cat > .claude/skills/my-skill/SKILL.md <<'EOF'
---
name: my-skill
description: What it does and when to use it.
---

Instructions go here.
EOF
```

## Related

- [Agent Skills spec](https://agentskills.io/specification)
- [Claude Code skills docs](https://code.claude.com/docs/en/skills)
