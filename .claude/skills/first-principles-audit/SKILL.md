---
name: first-principles-audit
description: >-
  Steps back to ruthlessly evaluate a project, subsystem, or recent set of
  changes from first principles to expose unnecessary complexity, leaking
  abstractions, low-value features to delete, and high-leverage simplifications.
  Use when the user asks to improve a project from first principles, simplify
  or detangle a codebase, audit recent changes for quality and complexity, or
  honestly assess a project's value.
---

# First-Principles Audit

## Core Posture

- **Unanchored by existing code**: Treat nothing in the current design as sacred. Do not settle for incremental tweaks when deleting a feature, collapsing layers, or redesigning a seam is cleaner.
- **Deletion-first thinking**: Reducing surface area and complexity beats adding new wrappers, options, or guardrails.
- **Brutal honesty**: Call out weak value propositions, sunk-cost abstractions, and over-engineered mechanisms directly rather than softening findings or padding with minor style nits.
- **Fresh baseline**: Fetch and inspect against latest `origin/main` (or the exact branch, PR, or commit range specified, such as the last N days of commits) and read `AGENTS.md` / `CLAUDE.md` first.

## Audit Lenses

Apply the lenses relevant to the prompt's scope (whole project, specific subsystem, or recent commit window):

1. **Product & Value Reality Check** *(for project-level or "ruthlessly assess value" prompts)*:
   - What concrete scenarios make this genuinely valuable, and are they honestly worthwhile?
   - Where is the user experience or README anchored in internal implementation details instead of user outcomes?
2. **Delete / Cut Surface Area**:
   - Identify the least valuable features, config knobs, compatibility shims, dead or disabled code, and dev/legacy leftovers that can be removed outright.
3. **Standard Tooling Over Hand-Rolled Code**:
   - Spot manual parsers, serializers, regex validators, custom harnesses, or orchestration glue that should be replaced by standard libraries, schemas, compilers, or linters.
4. **Abstraction, Coupling & Defensiveness Audit**:
   - Where have abstractions leaked, multiplied, or become overly defensive?
   - Flag god files, duplicate sources of truth, speculative indirection, leaky cross-layer imports, and state management complexity.
5. **Test & Tooling Leverage**:
   - Identify slow, flaky, or low-signal tests (especially tests coupled to prose, internal calls, or bespoke harnesses instead of public contracts).
   - Flag conventions that should be enforced deterministically via types, AST/linter rules, or build checks.

## Output Structure

Keep prose direct, concrete, and free of em-dashes:

1. **Executive Verdict** (2-4 sentences): What is genuinely strong, what is the primary source of drag or entanglement, and the core thesis for simplifying it.
2. **Prioritized Proposals**, grouped in order of leverage:
   - **Cut / Delete**: Low-value code, features, or layers to remove first.
   - **Collapse / Simplify**: Structural refactors, seam cleanups, and replacements with standard tooling.
   - **High-Leverage Redesigns / Additions**: Real architectural or UX gaps worth investing in.
3. For every proposal, include:
   - Concrete file paths, modules, or commits observed in the codebase.
   - Why it matters from first principles (complexity, coupling, correctness, or user value).
   - Scope / risk note (clean breaking change vs. localized refactor).

## Execution Boundary

- Default to **proposing** improvements unless the user explicitly asks to implement them.
- End by asking which proposals the user wants turned into an implementation plan or PRs.
