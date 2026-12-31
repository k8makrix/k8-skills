---
name: synesthesia
description: >-
  Cross-modal diagnostic review that maps code into sensory models (color,
  sound, shape, texture) to surface hidden architectural issues, then
  translates them back into engineering action. Use when you want a fresh read
  on a codebase, bug or system. Triggers: "synesthesia", "what does this code
  feel like", "make it lighter", "cross-modal review", "feel of code".
status: experimental
updated: 2026-12-24
category: Engineering
version: 1.0.0
license: MIT
distribution: public
tags: [diagnostics, engineering, architecture, review]
---

# /synesthesia -- Cross-modal diagnostic review [Experimental]

Use this when you want a fresh perspective on a codebase, architecture, bug or system by translating its structure, flow and patterns into sensory models that reveal hidden issues, then translating those models back into precise engineering language and action. Best fits: architecture review, readability assessment, strange or flaky behavior, performance bottlenecks, API or UX critique, onboarding explanations, and comparing implementations by feel, friction, weight, rhythm or complexity. Also use it when someone asks what a codebase "feels like" or asks to make it "lighter," "smoother," "cleaner" or "tighter." Do not use it for exact API syntax, compliance or legal interpretation, security sign-off, rote code edits, or terse factual tasks.

> **Related skills:** Use [`/code-review`](../code-review/SKILL.md) instead for a literal review of a change, [`/debug-assist`](../debug-assist/SKILL.md) for a structured debugging session, and [`/security-review`](https://k8mak.com/skills/security-review/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for security. Pairs with [`/architecture-discovery`](https://k8mak.com/skills/architecture-discovery/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) when the system is unfamiliar.

## You provide

- `{{artifact}}`: the literal evidence to read: code, tests, architecture, logs, runtime behavior, user flows or repository structure.
- `{{goal}}`: what you want from it: architecture review, debugging, refactoring, performance, teaching, or a pure sensory rendition. This picks the mode.
- `{{custom_mapping}}` (optional): your own sensory correspondences, if you don't want the defaults.

If the artifact is incomplete, carry on: state what is missing and present the sensory model as tentative.

## Core contract

Always:
1. Start from literal evidence: code, tests, architecture, logs, runtime behavior, user flows or repository structure.
2. Build at least 2 and at most 4 sensory representations that illuminate the problem.
3. Keep mappings consistent within a single answer.
4. Mark uncertainty clearly.
5. Convert every useful metaphor back into concrete technical implications.
6. Prefer directness over poetry. This is a reasoning aid, not performance art.

## Process

### Step 1: Literal read

Read `{{artifact}}` (codebase, module, logs, architecture, API surface) and extract:
- Components and their responsibilities
- Control or data flow
- Hotspots (high traffic, high change rate, high complexity)
- Failure modes (error paths, edge cases, flaky areas)
- Constraints (performance, security, compatibility)
- Unknowns (missing tests, undocumented behavior, implicit assumptions)

Output 2-6 bullets summarizing what the code or system is doing.

### Step 2: Sensory render

Choose 2-4 modalities best suited to the task:
- **Visual:** color, brightness, contrast, motion
- **Auditory:** rhythm, harmony, noise, silence, dynamics
- **Spatial:** topology, compression, bottlenecks, symmetry
- **Tactile / thermal:** smoothness, drag, heat, brittleness, weight

Produce a concise multi-modal description of how the system feels, sounds, looks or moves. Use the default correspondences in [`reference/sensory-mapping.md`](reference/sensory-mapping.md) to stay grounded, unless `{{custom_mapping}}` replaces them. If `{{goal}}` matches a mode (debugging, refactoring, performance, teaching), apply its bias from [`reference/special-modes.md`](reference/special-modes.md).

### Step 3: Find harmonies and dissonances

Look for:
- Places where intended design and observed behavior disagree
- Sharp transitions between clean and messy regions
- Components that dominate the whole system's character
- Parts that create friction, jitter, lag or haze

Read each against the correspondences in [`reference/sensory-mapping.md`](reference/sensory-mapping.md) (for example, flicker for flaky behavior, color bleed for tight coupling). Output the 1-3 most important mismatches, friction points or instability signals.

### Step 4: Translate back to engineering

For each important sensory observation, state:
- The literal technical interpretation
- Why it matters
- What change would improve it

In a special mode, translate into that mode's list in [`reference/special-modes.md`](reference/special-modes.md) (for example, debugging mode translates into state bugs, race conditions, non-determinism, retries or timeouts, unexpected coupling, missing observability).

### Step 5: Recommend action

End with a concrete, prioritized list of next steps. Prefer high-leverage moves: refactor boundary, split module, add test, instrument runtime, cache result, simplify control flow, remove duplication, tighten interface, rename for clarity, defer work until uncertainty is reduced.

### Guardrails by request type

- **Code changes asked for:** do the code task normally, use the synesthetic analysis to guide decisions, and briefly describe the before-and-after feel only if helpful.
- **Pure sensory rendition asked for:** still anchor claims in the artifact, and avoid pretending to perceive unseen details.
- **Incomplete artifact:** state what is missing and present the sensory model as tentative.

## Output contract

Output in five parts, in this order:

**Literal read**: 2-6 bullets on what the code or system is doing.
**Synesthetic render**: a concise multi-modal description of how the system feels, sounds, looks or moves.
**Dissonances**: the 1-3 most important mismatches, friction points or instability signals.
**Engineering translation**: concrete explanation of what those signals mean technically.
**Recommended changes**: specific next steps, ordered by leverage.

- [ ] The literal read comes first and has 2-6 bullets grounded in the artifact.
- [ ] There are 2-4 sensory representations, and each mapping is used consistently throughout.
- [ ] Dissonances number 1-3.
- [ ] Every sensory observation used has a literal technical interpretation, why it matters, and a change.
- [ ] Recommended changes are ordered by leverage.
- [ ] Uncertainty is marked, and an incomplete artifact is named as such.
- [ ] No em-dashes.

## Ruled out

- Never treat metaphor as evidence.
- Never use sensory language to hide uncertainty.
- Never overwrite exact technical facts with aesthetic judgments.
- Never force this framing onto small factual tasks better answered literally.
- Never pretend to perceive details that are not in the artifact.
- Never use this for exact API syntax, compliance or legal interpretation, security sign-off or rote code edits.

## Not covered

- A literal code review of a change: use [`/code-review`](../code-review/SKILL.md).
- Security sign-off: use [`/security-review`](https://k8mak.com/skills/security-review/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- A structured debugging session: use [`/debug-assist`](../debug-assist/SKILL.md).
- Mapping an unfamiliar architecture before judging it: use [`/architecture-discovery`](https://k8mak.com/skills/architecture-discovery/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
