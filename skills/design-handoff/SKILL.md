---
name: design-handoff
description: 'Write annotated design handoff documentation for engineering: component inventory, behavior specs, responsive rules, accessibility requirements and copy specs. Use when a design is approved and engineers need specs precise enough to build from. Triggers: "design handoff", "dev handoff", "design specs for engineering", "redlines".'
status: stable
updated: 2026-12-25
category: Design
version: 1.0.0
license: MIT
distribution: public
tags: [design, engineering, handoff]
---

# /design-handoff -- Generate annotated design handoff documentation [Stable]

Use this when a design is approved and engineers need clear specifications to build it. You walk away with one annotated handoff document covering the component inventory, behavior specs, responsive rules, accessibility requirements and copy specs, ready to map onto acceptance criteria. It bridges the gap between "looks good in Figma" and "built correctly in code". It is for a design that is already approved: review comes first.

> **Related skills:** Follows [`/design-review`](https://k8mak.com/skills/design-review/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills), which catches issues before handoff. Use [`/component-spec`](../component-spec/SKILL.md) instead for reusable component documentation. Feeds acceptance criteria into [`/story-write`](https://k8mak.com/skills/story-write/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

## You provide

- `{{design}}`: the approved design, as a Figma link, screenshots or a prototype URL.
- `{{feature_spec}}`: the story or feature spec: acceptance criteria, a PRD section or a feature description.
- `{{design_system}}` (optional): the component library or style guide the team uses, if any.
- `{{platforms}}`: target platforms: web (responsive?), iOS, Android, or all.
- `{{breakpoints}}` (optional): the team's responsive breakpoint definitions. Defaults: 320, 768, 1024, 1440.

If the design leaves something out (a hover state, an error state, a mobile layout), carry on and mark it `[NEEDS DESIGN DECISION]`. Never fill the gap with a guess.

## Process

### Step 1: Gather inputs

Ask the user for anything in **You provide** that is missing: the approved design, the story or feature spec, the design system, target platforms and breakpoints (or use the defaults: 320, 768, 1024, 1440).

### Step 2: Component inventory

List every distinct component visible in the design, using the component inventory table in [`reference/handoff-templates.md`](reference/handoff-templates.md) (component, existing in DS?, variant, notes). Flag components that don't exist in the design system: these need new component specs or custom implementation.

### Step 3: Behavior specifications

For each interactive element, document what happens, using the behavior spec template in [`reference/handoff-templates.md`](reference/handoff-templates.md): trigger (what the user does: click, hover, focus, swipe, type), action (what the system does in response), feedback (what the user sees or hears: animation, state change, message, sound), duration (animation timing if applicable, e.g. 200ms ease-out) and reversibility (can the user undo this, and how). Add a state transition table covering default to hover, focus and active or loading, and loading to success and error.

### Step 4: Responsive behavior

Fill the responsive specifications table in [`reference/handoff-templates.md`](reference/handoff-templates.md) for each breakpoint: below 320px (minimum supported: what breaks?), 320-767px mobile, 768-1023px tablet, 1024-1439px desktop and 1440px+ wide (max-width or fluid?). For each, give the layout change, the components affected and notes (stack, hide, reorder). Use `{{breakpoints}}` in place of these ranges when the team has its own.

### Step 5: Accessibility notes

Fill the accessibility requirements table in [`reference/handoff-templates.md`](reference/handoff-templates.md): keyboard operability and tab order for interactive elements, screen reader announcements (`aria-live="polite"`) for dynamic content, error association (`aria-describedby`) for form fields, focus management for modals and dialogs (trap focus, return to trigger on close), and alt text for images (or `aria-hidden` if decorative).

### Step 6: Content and copy specifications

Fill the copy specs table in [`reference/handoff-templates.md`](reference/handoff-templates.md): for each heading, CTA and error message, the exact text, the character limit, whether it is dynamic, and the truncation rule (ellipsis, wrap, tooltip).

### Step 7: Compile and present

Combine all sections into a single handoff document. Ask the user:
- Are there interactions I missed?
- Does the team need more detail on any component?
- Should I generate stories from these specs using [`/story-write`](https://k8mak.com/skills/story-write/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills)?
- Any platform-specific considerations I should add?

## Output contract

Present the handoff document as formatted text in the conversation. For team use, the user exports it to Notion or Confluence, or attaches it to the relevant stories in the project tracker.

- [ ] The document has all five sections: component inventory, behavior specs, responsive specifications, accessibility requirements and copy specs.
- [ ] Every component not in the design system is flagged as needing a new component spec or custom implementation.
- [ ] Every interactive element has a trigger, action, feedback, duration (where it animates) and reversibility, plus a state transition table.
- [ ] Every breakpoint row names its layout change and the components affected.
- [ ] Every specification is precise enough to build from: colours as values, timings in milliseconds with an easing.
- [ ] Component names match the design system everywhere, or one set of names is established and used throughout.
- [ ] Every spec links to its source: a Figma frame, screen number or prototype URL.
- [ ] Every gap in the design is marked `[NEEDS DESIGN DECISION]`.
- [ ] It reads for an engineer who hasn't seen the design meetings.
- [ ] No em-dashes, no hedging, no filler.

## Writing guidelines

- **Be precise enough to build from.** "The button changes color" is insufficient. "The button background transitions from `#2563EB` to `#1D4ED8` on hover over 150ms ease-in-out" is buildable.
- **Name things consistently.** Use the design system's component names. If no design system exists, establish names and use them everywhere.
- **Engineers read this, not designers.** Write for someone who hasn't seen the design meetings.
- **Flag ambiguity.** If the design doesn't specify something (hover state, error state, mobile layout), call it out as `[NEEDS DESIGN DECISION]` rather than guessing.
- **Link to source.** Reference specific Figma frames, screen numbers, or prototype URLs.

## Ruled out

- Never guess at something the design doesn't specify. Mark it `[NEEDS DESIGN DECISION]`.
- Never write a spec too vague to build from, such as "the button changes color".
- Never mix component names: use the design system's names, or establish one set and keep it.
- Never use em-dashes, hedging or filler.

## Not covered

- Catching design issues before handoff: use [`/design-review`](https://k8mak.com/skills/design-review/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Documenting a reusable component on its own: use [`/component-spec`](../component-spec/SKILL.md).
- Turning the specs into stories with acceptance criteria: use [`/story-write`](https://k8mak.com/skills/story-write/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
