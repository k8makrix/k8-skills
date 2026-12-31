---
name: accessibility-test-plan
description: >-
  Write an accessibility test plan with Gherkin scenarios for screen readers,
  keyboard and voice control, split into automated and manual checks by WCAG
  level. Use when a product needs accessibility verification beyond automated
  scanning. Triggers: "accessibility test plan", "a11y testing", "screen reader
  tests", "assistive technology scenarios", "keyboard testing".
status: experimental
updated: 2026-10-18
category: Engineering
version: 1.0.0
license: MIT
distribution: public
tags: [accessibility, testing, assistive-technology]
---

# /accessibility-test-plan -- Create an accessibility testing plan with assistive technology scenarios [Experimental]

Use this when a product needs accessibility verification beyond automated scanning. You walk away with Gherkin scenarios for assistive technology interactions (screen readers, keyboard navigation, voice control), a map of which tests are automated and which are manual, and a plan organized by WCAG conformance level. It plans verification of known flows; for a broad gap assessment, run an audit first.

> **Related skills:** Use [`/accessibility-audit`](https://k8mak.com/skills/accessibility-audit/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for a broader accessibility gap assessment. Use [`/test-strategy`](../test-strategy/SKILL.md) to place accessibility tests within the overall strategy. Use [`/test-case-design`](../test-case-design/SKILL.md) to expand scenarios with equivalence partitioning across assistive technologies. Feeds [`/story-write`](https://k8mak.com/skills/story-write/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) when the scenarios become story AC.

## You provide

- `{{product_or_feature}}`: what is being tested for accessibility, with its critical user flows.
- `{{level}}`: the WCAG target, A, AA or AAA. Default: AA for most products.
- `{{assistive_tech}}`: which assistive technologies to cover (VoiceOver, NVDA, JAWS, keyboard-only, voice control, switch access).
- `{{personas}}` (optional): known users with disabilities and their specific needs.
- `{{current_state}}` (optional): prior audits, known issues or automated scan results.

## Process

### Step 1: Confirm the inputs

Ask for anything in **You provide** that is missing. Default `{{level}}` to AA when the user has no requirement.

### Step 2: Write assistive technology scenarios

For each critical user flow, write Gherkin scenarios from the perspective of the assistive technology user, in three groups: screen reader, keyboard navigation, and dynamic content (live regions, modals, focus management). Use the patterns in [`reference/scenarios-and-plan.md`](reference/scenarios-and-plan.md). Tag each scenario `[A11y]`.

### Step 3: Map to automated vs. manual

| Scenario type | Automated? | Tool | Notes |
|---|---|---|---|
| Color contrast | Yes | axe-core, Lighthouse | Automatable, but measure on composited pixels, never from a declared hex or a design note |
| Alt text presence | Yes | axe-core | Can check presence, not quality |
| Heading hierarchy | Yes | axe-core | Structure only |
| Screen reader announcements | Manual | VoiceOver, NVDA | Must verify with real AT |
| Keyboard navigation order | Partially | Playwright tab simulation | Verify order, not usability |
| Focus management (modals, SPA) | Manual | Keyboard testing | Requires human judgment |

### Step 4: Generate the plan

Fill the plan template in [`reference/scenarios-and-plan.md`](reference/scenarios-and-plan.md): header (date, WCAG target, assistive technologies), automated checks to run in CI, manual Gherkin scenarios grouped by interaction type, and the testing schedule. Present it in the conversation. The user integrates the automated checks into CI and the manual scenarios into sprint testing.

### Step 5: Review

Ask:
- Does the WCAG level match your product's requirements?
- Are the right assistive technologies covered for your user base?
- Does the team have access to the assistive technologies listed?
- Want to add these scenarios to your story AC using [`/story-write`](https://k8mak.com/skills/story-write/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills)?

## Output contract

- [ ] Every critical user flow has screen reader, keyboard and (where the flow has them) dynamic content scenarios.
- [ ] Every scenario describes observable behavior ("VoiceOver announces ...") and says exactly what is announced.
- [ ] Scenarios cover what shouldn't happen as well as what works (focus does not get lost, content is not hidden).
- [ ] Every automated check names its tool and WCAG criterion.
- [ ] Contrast checks say they run on composited pixels.
- [ ] The testing schedule gives when, who and a time estimate for each test type.
- [ ] Only the assistive technologies in `{{assistive_tech}}` are assigned, and the team's access to them is confirmed in Step 5.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Ruled out

- Never write a scenario about the HTML implementation. "Element has aria-label" is implementation; "VoiceOver announces" is observable behavior.
- Never write "announces the label". Write "announces 'Email address, text field'".
- Never treat automated scanning as the whole plan. Automated tools catch about 30% of accessibility issues; manual testing with real AT is essential.
- Never copy a contrast ratio from a declared hex or a design note ([`/accessibility-audit`](https://k8mak.com/skills/accessibility-audit/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills)).

## Not covered

- A broad WCAG gap assessment of a product: use [`/accessibility-audit`](https://k8mak.com/skills/accessibility-audit/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Where accessibility testing sits in the overall test strategy: use [`/test-strategy`](../test-strategy/SKILL.md).
- Partitioning scenarios across many assistive technologies: use [`/test-case-design`](../test-case-design/SKILL.md).
- Accessibility acceptance criteria for a single story: use [`/accessibility-ac-generate`](../accessibility-ac-generate/SKILL.md).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
