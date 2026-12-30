---
name: pr-triage-review
description: >-
  Skeptically reviews or triages one or more GitHub pull requests against
  first-principles engineering standards, deciding whether each PR should be
  merged, simplified, fixed, or closed. Use when the user asks to review a PR,
  evaluate multiple or all open PRs for merging, check whether changes are
  overly defensive or overcomplicated, or prepare reviewed PRs for merge.
---

# PR Triage & Review

## Core Posture

- **Skeptical by default**: Never assume an open PR solves a real problem, belongs in the codebase, or is well designed. Superfluous, redundant, or overengineered PRs should be closed, not rubber-stamped.
- **Sync before judging**: Fetch `origin/main` first and check whether `main` has moved on enough to make part or all of a PR obsolete.
- **Follow repo contracts**: Read the repository's `AGENTS.md` / `CLAUDE.md` first so review criteria reflect enforced boundaries, lint rules, and architectural principles.
- **No unrequested GitHub mutations**: Do not merge or close PRs on GitHub unless the user explicitly asked to perform those actions.

## Review Rubric

Evaluate every PR across these five dimensions:

1. **Worthiness & Scope**: Does it solve a real problem worth owning? Flag scope creep, speculative abstractions, or changes duplicating an existing mechanism.
2. **Simplicity vs. Over-Hardening**: Look for defensive bloat, unnecessary compatibility shims, redundant guards, or complex wrappers that undermine a clean design. Always ask: *Can this be simplified significantly without losing correctness or coverage?*
3. **Architectural Fit**: Does it fix the underlying contract or shared mechanism rather than patching a symptom or fixture? Check that standard tools/compilers are preferred over hand-rolled parsers or regexes.
4. **Correctness & Test Signal**: Inspect edge cases, concurrency/state invariants, and error handling. Verify tests assert real behavior and contracts rather than brittle prose, implementation details, or slow harnesses.
5. **Mergeability & CI**: Check merge conflicts against `origin/main` and inspect CI status (`gh pr checks`).

## Workflow

### Single PR Review

1. Fetch `origin/main` and inspect PR metadata, diff, commits, and CI checks (`gh pr view`, `gh pr diff`, `gh pr checks`).
2. Read the surrounding code in context, not just the diff hunks.
3. Deliver a direct verdict (**Merge**, **Simplify**, **Fix**, or **Close**), followed by prioritized findings referencing concrete files/symbols and concrete alternative designs where applicable.
4. If the user asked to fix issues or work on a branch based on the PR:
   - Create a clean branch or worktree based on the PR rebased onto `origin/main`.
   - Apply fixes cleanly, run the repository's lint/typecheck and targeted tests, and push or open a follow-up PR as requested.

### Batch / Open PR Triage

1. List target PRs (`gh pr list`) and fetch `origin/main`.
2. For large batches (4+ PRs), use parallel subagents to review independent PRs against the same rubric.
3. Check for cross-PR overlaps, shared files, stacking order, and conflicts before finalizing recommendations.
4. Lead with a summary decision table:

| PR | Title | Verdict | Merge Order / Notes |
| :--- | :--- | :--- | :--- |

5. Follow with concise per-PR reasoning, calling out specific simplification or redesign opportunities.

## PR Writing Conventions

When updating a PR title/body or opening a follow-up PR:

- Match the title and body to the actual final diff (what changed and why).
- Omit boilerplate `## Verification` or test-run output sections unless explicitly requested.
- Avoid em-dashes in PR text and prose.
