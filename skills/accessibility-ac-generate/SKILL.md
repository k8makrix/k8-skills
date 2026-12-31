---
name: accessibility-ac-generate
description: >-
  Generate testable, WCAG-mapped accessibility acceptance criteria for a user
  story, each with a test method and optional Gherkin. Use when you have a
  story for a user-facing feature and the team needs to know exactly what
  "accessible" means for it. Triggers: "accessibility acceptance criteria",
  "a11y AC", "WCAG criteria for this story", "make this story accessible".
version: 1.0.0
license: MIT
distribution: public
tags: [accessibility, engineering, acceptance-criteria]
status: stable
updated: 2026-12-27
category: Product Management
---

# /accessibility-ac-generate -- Generate accessibility acceptance criteria from a user story [Stable]

Use this when you have a user story for a user-facing feature and need testable accessibility acceptance criteria. You walk away with a short table of criteria prefixed A1, A2, A3, each mapped to a WCAG success criterion with a specific test method, plus Gherkin scenarios for teams that write Given/When/Then. It specifies what to build; checking what shipped is [`/accessibility-audit`](https://k8mak.com/skills/accessibility-audit/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

> **Related skills:** Feeds into [`/story-write`](https://k8mak.com/skills/story-write/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) and [`/story-review`](https://k8mak.com/skills/story-review/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) as a companion step. Complements [`/accessibility-audit`](https://k8mak.com/skills/accessibility-audit/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) (audit checks what shipped; this skill specifies what to build). References the accessibility persona variant in [`/persona-create`](https://k8mak.com/skills/persona-create/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for user context. Step 2 of the `/a11y-build-in` skillset.

## You provide

- `{{story}}`: the full user story with title and any existing acceptance criteria. Accessibility criteria supplement existing ones, never replace them.
- `{{ui_type}}`: form, data table, navigation, modal, notification, dashboard, search, media player or other.
- `{{platform}}`: web, iOS, Android or all.
- `{{at_users}}` (optional): known assistive technology users (screen readers, keyboard-only, voice control, magnification). It improves specificity.

## Process

### Step 1: Gather inputs

Ask the user for anything in **You provide** that is missing. If the team has an accessibility persona variant from [`/persona-create`](https://k8mak.com/skills/persona-create/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills), use it for user context. If `{{story}}` already has acceptance criteria, the accessibility criteria supplement them.

### Step 2: Identify accessibility surfaces

Before generating criteria, identify which accessibility dimensions the story touches:

- **Keyboard interaction:** does the story add or change interactive elements?
- **Screen reader announcements:** does it change content, state or structure?
- **Visual presentation:** does it change colors, typography, layout or icons?
- **Dynamic content:** does it add loading states, error messages, live updates or notifications?
- **Form behavior:** does it involve inputs, validation or submission?
- **Navigation:** does it change page structure, routing or focus flow?
- **Motion:** does it add animation, transitions or auto-playing media?
- **Touch targets:** does it add or change tap or click targets on mobile?

List only the dimensions that apply. Skip dimensions the story does not touch.

### Step 3: Generate accessibility acceptance criteria

For each relevant dimension, generate 1-3 specific, testable criteria, in this format:

```markdown
## Accessibility Acceptance Criteria: {{story title}}

**Applicable dimensions:** (list from Step 2)

| # | Criterion | WCAG Reference | Test method |
|---|-----------|---------------|-------------|
| A1 | (Specific testable behavior) | (Criterion ID and name) | (Keyboard / Screen reader / Automated tool / Visual inspection) |
| A2 | (Specific testable behavior) | (Criterion ID and name) | (Test method) |
| A3 | (Specific testable behavior) | (Criterion ID and name) | (Test method) |

### Gherkin format (for stories using Given/When/Then)

Scenario: Keyboard user completes (task)
  Given the user navigates using only a keyboard
  When they (specific interaction)
  Then (expected accessible behavior)

Scenario: Screen reader announces (state change)
  Given a screen reader is active
  When (trigger event)
  Then the screen reader announces "(expected announcement)"
```

Use the Microsoft accessibility spectrum: consider permanent, temporary and situational disabilities. A broken arm (temporary) and a one-handed parent (situational) both need keyboard-only support.

### Step 4: Review

Ask the user:
- Do these criteria cover the interactions in your story, or did I miss a flow?
- Does the team have access to screen readers and keyboard testing, or should I flag criteria that need those tools?
- Are any of these criteria already covered by your design system or component library?
- Should I generate criteria for additional personas (e.g., low vision, motor impairment, cognitive load)?

Present the criteria as formatted text in the conversation; the user copies the relevant ones into their story tracker, alongside the story from [`/story-write`](https://k8mak.com/skills/story-write/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

## Output contract

- [ ] Only the dimensions the story touches are listed, and each has 1-3 criteria.
- [ ] Every criterion is testable: it names an observable behavior, e.g. "Focus moves to the error summary after form submission fails".
- [ ] Every criterion maps to a WCAG success criterion by ID and name.
- [ ] Every criterion names its test method: keyboard, screen reader, automated tool or visual inspection.
- [ ] Criteria are prefixed A1, A2, A3 so they sit beside functional criteria without a separate document.
- [ ] The total is typically 3-8 per story; fewer than 3 or more than 8 is called out.
- [ ] No criterion repeats a functional criterion; each adds the accessibility layer only.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Ruled out

- Never write "must be accessible" as a criterion. It is not testable.
- Never leave an orphan requirement. Every criterion maps to a WCAG success criterion.
- Never repeat functional AC. If the story says "user sees an error message", the accessibility criterion adds "error message is programmatically associated with the input via aria-describedby", not the error itself.
- Never replace existing acceptance criteria. Accessibility criteria supplement them.
- Never accept fewer than 3 criteria without question (it suggests a surface-level review), or more than 8 (it suggests the story is too big).

## Not covered

- Auditing what already shipped against WCAG 2.2: use [`/accessibility-audit`](https://k8mak.com/skills/accessibility-audit/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Full assistive technology test scenarios split into automated and manual checks: use [`/accessibility-test-plan`](../accessibility-test-plan/SKILL.md).
- Writing the story itself: use [`/story-write`](https://k8mak.com/skills/story-write/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Building accessibility into a whole feature cycle: use the `/a11y-build-in` skillset.

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
