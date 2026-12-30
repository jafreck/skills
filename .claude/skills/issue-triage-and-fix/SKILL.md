---
name: issue-triage-and-fix
description: >-
  Skeptically evaluates one or more GitHub issues against the current codebase,
  determines whether each deserves a fix or should be closed, and opens clean
  PRs for valid issues. Use when the user asks to review open issues, consider
  an issue URL, or fix one or more GitHub issues with PRs.
---

# Issue Triage & Fix

## Core Posture

- **Never assume an issue is valid**: Issues may describe non-problems, outdated behavior already fixed on `main`, scope creep, or an overengineered solution. Always verify against the live codebase first.
- **Evaluate the proposed fix independently**: Even when the underlying problem is real, replace overly defensive or convoluted suggested implementations with a clean, minimal design.
- **Breaking changes are fine when cleaner**: Prefer fixing the root contract or simplifying an API over adding compatibility shims, extra flags, or defensive wrappers (unless the repo explicitly requires backwards compatibility).
- **Start from latest `origin/main`**: Fetch `origin/main` and read `AGENTS.md` / `CLAUDE.md` before triaging or editing.

## Workflow

### 1. Inspect & Verify Against Code

1. Fetch target issue(s) (`gh issue view` or `gh issue list`) and check open PRs (`gh pr list`) to avoid duplicating in-flight work.
2. Trace the relevant code paths on latest `origin/main` to confirm whether the bug or gap actually exists.

### 2. Assign a Verdict per Issue

Classify each issue clearly before implementing:

- **Fix (as described)**: Real bug or gap and the suggested approach is clean.
- **Fix (better design)**: Real problem, but a simpler or more structural fix beats what the issue proposes.
- **Close (not worth fixing / obsolete / scope creep)**: Already resolved, invalid, or adds complexity not justified by value. Explain why with code references.
- **Needs decision**: Genuine product or architecture tradeoff where user input is required.

Do not close rejected issues on GitHub unless the user explicitly asked to close them.

### 3. Implement Valid Issues

- Create an isolated branch or worktree based off latest `origin/main` for each independent issue (group tightly coupled issues into one PR only when splitting would create artificial churn).
- For multiple independent issues, fan out with parallel subagents in isolated workspaces (`workspace: "share"` or worktrees).
- Keep changes strictly scoped: no speculative abstractions, compatibility shims, silent catches, lint suppressions, or unrequested docs/comments.
- Add focused behavioral tests respecting the repository's test folder boundaries.
- Run the repository's lint/typecheck and targeted test suites until passing.

### 4. Open Clean PRs

- Link the issue (`Fixes #<N>`).
- Write a crisp conventional title and concise PR body explaining the root cause and design choice.
- Omit boilerplate `## Verification` or test-run output sections unless explicitly requested.
- Avoid em-dashes in PR text and prose.

### 5. Summarize Outcomes

Present a compact table covering every evaluated issue:

| Issue | Verdict | PR / Rationale |
| :--- | :--- | :--- |
