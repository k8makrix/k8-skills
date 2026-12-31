---
name: interaction-pattern-library
description: 'Catalog and specify the interaction patterns a product uses (loading, feedback, disclosure, navigation), with behavior, timing, states, accessibility and a consistency report. Use when designers and engineers need one reference so the same interaction behaves the same everywhere. Triggers: "interaction patterns", "pattern library", "loading states", "inconsistent interactions".'
status: stable
updated: 2026-12-25
category: Design
version: 1.0.0
license: MIT
distribution: public
tags: [design, patterns, documentation]
---

# /interaction-pattern-library -- Catalog and specify interaction patterns [Stable]

Use this when you need to document the interaction patterns a product uses (or should use): loading behaviors, state transitions, feedback mechanisms, progressive disclosure and microinteractions. You walk away with a pattern catalog that designers and engineers reference for consistency: an inventory of what is in use, a specification for each standard pattern, and a consistency report. For one component's documentation, use [`/component-spec`](../component-spec/SKILL.md).

> **Related skills:** Use [`/component-spec`](../component-spec/SKILL.md) for individual component documentation. Pair with [`/design-review`](https://k8mak.com/skills/design-review/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) to evaluate pattern usage in designs. Use [`/style-guide`](https://k8mak.com/skills/style-guide/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for foundational design tokens.

## You provide

- `{{product_area}}`: the product or feature area we are cataloging patterns for.
- `{{scope}}`: full product audit or specific flows.
- `{{existing_patterns}}`: whether the team has documented patterns, and what's inconsistent.
- `{{design_system}}`: the component library these patterns should align with, if any.
- `{{platform}}`: web, mobile, or both. Interaction patterns differ by platform.

## Process

The inventory, specification and consistency templates are in [`reference/templates.md`](reference/templates.md).

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing.

### Step 2: Identify patterns in use

Walk through the product or designs and catalog every distinct interaction pattern with the inventory in [`reference/templates.md`](reference/templates.md#step-2-identify-patterns-in-use). For each pattern: where it is used, how it is implemented, and whether it is consistent.

- **Loading:** spinner (blocking), skeleton screen, progressive loading, optimistic update, background refresh.
- **Feedback:** toast notification, inline validation, success confirmation, error display, progress indicator.
- **Disclosure:** accordion/expand, tooltip, popover, modal/dialog, drawer/panel.
- **Navigation:** tab switching, pagination, back/undo, search/filter.

### Step 3: Specify standard patterns

For each pattern category, define the standard behavior the product should follow with the specification template in [`reference/templates.md`](reference/templates.md#step-3-specify-standard-patterns): when to use and when not to use; why it works and where it breaks down; behavior (trigger, duration in ms if animated, transition, dismissal); entering, active and exiting states; accessibility (keyboard, screen reader, prefers-reduced-motion); and platform variations (for example, a bottom sheet instead of a dropdown on mobile).

### Step 4: Identify inconsistencies

Write the consistency report with the template in [`reference/templates.md`](reference/templates.md#step-4-identify-inconsistencies): every pattern implemented differently in two places, how they differ, and which version to standardize to. List missing patterns: interactions that have no defined pattern (e.g., "no standard for bulk selection").

### Step 5: Review

Ask the user:
- Are these the right standard patterns for your product?
- Any patterns I missed or miscategorized?
- Does the team prefer any of the inconsistent implementations over others?
- Should I spec individual components from these patterns using [`/component-spec`](../component-spec/SKILL.md)?

## Output contract

Present the pattern library as formatted text in the conversation. For design system documentation, export to Notion, Storybook, or the team's pattern docs.

- [ ] The inventory covers loading, feedback, disclosure and navigation, and every pattern says where it is used and whether it is consistent.
- [ ] Every standard pattern has when to use, when not to use, trigger, duration, transition and dismissal.
- [ ] Every standard pattern says why it works and where it breaks down, naming the condition and the warning sign to look for.
- [ ] Every animated pattern gives timing in ms and easing, specific enough to build.
- [ ] Every pattern has keyboard, screen reader and reduced-motion behavior.
- [ ] Every pattern notes its platform differences.
- [ ] Where the product uses two versions of a pattern, both are documented with when each applies, or one is chosen in the consistency report.
- [ ] Every inconsistency has a recommendation; missing patterns are listed.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Writing guidelines

- **Patterns are reusable decisions.** Each pattern should be specific enough that a designer or engineer can apply it without asking "but how?"
- **Platform-aware.** Desktop hover patterns don't work on mobile. Always note platform differences.
- **Timing matters.** "The toast appears" is incomplete. "The toast slides in from top-right over 200ms ease-out, stays for 5 seconds, auto-dismisses with fade-out over 150ms" is buildable.
- **One pattern, one behavior.** If your product uses two different loading patterns, document both and specify when each applies.
- **Say where it breaks down.** "When not to use" stops someone choosing the wrong pattern. "Where it breaks down" warns someone who chose the right one: a card grid suits browsing, until people need to compare numbers across cards. The pairing is borrowed from [Library Of Slopandria](https://github.com/Sulphix/Library-Of-Slopandria).
- **Accessibility is in every pattern.** Keyboard behavior, screen reader announcements, and motion preferences are not optional sections.

## Ruled out

- Never specify a pattern without timing; "the toast appears" is incomplete.
- Never treat accessibility as an optional section of a pattern.
- Never assume a desktop hover pattern works on mobile.
- Never leave a pattern vague enough that a designer or engineer has to ask "but how?"

## Not covered

- Documenting one component: use [`/component-spec`](../component-spec/SKILL.md).
- Foundational design tokens: use [`/style-guide`](https://k8mak.com/skills/style-guide/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Evaluating pattern usage in a specific design: use [`/design-review`](https://k8mak.com/skills/design-review/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Designing a single microinteraction in depth: use `/microinteraction-design`.
- Motion principles and animation specs: use `/motion-design` or `/animation-spec`.
- A full design system from tokens through components: use [`/ux-system`](https://k8mak.com/skills/ux-system/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

## Examples

**Evidence:** Run more than once (audits of two of the author's own sites, October 2026). Limit: no outside reader, and the skill was rewritten in December 2026, after these runs.
