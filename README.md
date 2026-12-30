# skills

These are mine, but you can have them.

Symlinked per-skill into Claude Code (`~/.claude/skills`), Antigravity (`~/.gemini/config/skills`), GitHub Copilot (`~/.copilot/skills`), and Codex (`~/.codex/skills`).

## Setup

```bash
git clone <this-repo> ~/Source/skills
cd ~/Source/skills
./install.sh
```

Re-run `./install.sh` after adding or removing a skill directory; edits to existing skills are live immediately.

## Skills

| Skill | Description |
|---|---|
| `/first-principles-audit` | Ruthlessly audit a project, subsystem, or recent changes from first principles to simplify and cut complexity |
| `/issue-triage-and-fix` | Skeptically evaluate open GitHub issues and open clean PRs for the ones worth fixing |
| `/pr-triage-review` | Skeptically review or triage GitHub PRs and decide whether to merge, simplify, fix, or close |

## Adding a skill

```bash
mkdir skills/my-skill
cat > skills/my-skill/SKILL.md <<'EOF'
---
name: my-skill
description: What it does and when to use it.
---

Instructions go here.
EOF
./install.sh
```

## Related

- [Agent Skills spec](https://agentskills.io/specification)
- [Claude Code skills docs](https://code.claude.com/docs/en/skills)
