---
name: inclusive-research-plan
description: >-
  Plan user research that includes participants with disabilities:
  representation targets, an accommodation checklist, recruitment sources and
  session adjustments. Use when you are planning research and want disabled
  participants included from the start. Triggers: "inclusive research",
  "recruit participants with disabilities", "accessibility research", "test
  with screen reader users".
status: stable
updated: 2026-12-27
category: UX Research
version: 1.0.0
license: MIT
distribution: public
tags: [ux-research, accessibility, inclusion]
---

# /inclusive-research-plan -- Plan user research that includes participants with disabilities [Stable]

Use this when you're planning user research and want to include participants with disabilities. Most teams exclude disabled users by default, not intentionally, but because they don't know how to recruit, accommodate or compensate them. This skill fixes that upstream, before sessions are scheduled. You walk away with a plan: representation targets, an accommodation checklist, recruitment sources, session adjustments and analysis guidance.

> **Related skills:** Feeds into [`/interview-plan`](https://k8mak.com/skills/interview-plan/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for the full research plan. Use [`/persona-create`](https://k8mak.com/skills/persona-create/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) with the accessibility variant to build personas from research findings. Pair with [`/accessibility-audit`](https://k8mak.com/skills/accessibility-audit/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) to test the product with the same populations you researched.

## You provide

- `{{research objective}}`: what you're trying to learn (usability of a new feature, discovery of unmet needs, evaluation of accessibility improvements).
- `{{product name}}`: the product or feature participants will interact with.
- `{{current_participant_plan}}`: who is already in the recruitment plan, and how many sessions in total.
- `{{known_accessibility_gaps}}`: accessibility issues the team knows of in the product. These affect whether participants will hit barriers during research.
- `{{accommodation_budget}}`: budget for sign language interpreters, captioning, extended session times or specialized recruiting. Be honest; this shapes what's feasible.
- `{{research method}}`: moderated interviews, unmoderated testing, surveys, diary studies, or mixed.

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing.

### Step 2: Define representation targets

Recommend disability representation based on the research objective, using the representation plan in [`reference/plan-templates.md`](reference/plan-templates.md): the participant mix, priority disability types for this study (each with why it's relevant and the assistive technology to support), and who to prioritize if budget is limited (the 1-2 disability types most likely to surface issues with this product).

The 20-30% of sessions with disabled participants is a rule of thumb, not a published target; adjust it to your user base and budget. For scale, the CDC says more than 1 in 4 U.S. adults have some type of disability ([CDC, "Disability Impacts All of Us" infographic, 2026](https://www.cdc.gov/disability-and-health/articles-documents/disability-impacts-all-of-us-infographic.html)).

Use the Persona Spectrum from Microsoft's Inclusive Design toolkit ([Microsoft, "Inclusive 101"](https://inclusive.microsoft.design/articles/inclusive-101-guidebook)): consider permanent (born blind), temporary (post-surgery vision loss) and situational (using phone in bright sunlight) when selecting participant types.

### Step 3: Plan accommodations

Fill the accommodation checklist in [`reference/plan-templates.md`](reference/plan-templates.md), in four stages: before recruitment, before sessions, during sessions and after sessions. It includes extra time for participants using assistive technology: at least 25% more than a standard session, and at least 30 extra minutes for screen reader users.

### Step 4: Recruitment guidance

Choose sources from the recruitment list in [`reference/plan-templates.md`](reference/plan-templates.md): specialized recruitment panels, community channels and screening best practices. Screen for assistive technology use, never for diagnosis.

### Step 5: Generate the plan

Assemble the plan in the format in **Output contract**.

### Step 6: Review

Ask:
- Does the representation mix match your user base, or is it aspirational?
- Is the accommodation budget realistic for this timeline?
- Has the moderator worked with disabled participants before? If not, should we plan a briefing?
- Do you need to test the product with assistive technology before sessions to ensure participants can complete the tasks?

## Output contract

Present the plan as formatted text in the conversation.

```
## Inclusive Research Plan: {{research objective}}

**Product:** {{product name}}
**Method:** {{research method}}
**Total sessions:** {{count}}
**Sessions with disabled participants:** {{count}}

### Representation targets
(Table from Step 2)

### Accommodation checklist
(Checklist from Step 3)

### Recruitment approach
(Key sources and screening approach from Step 4)

### Session adjustments
- Session length: {{standard length}} for general participants, {{extended length}} for AT users
- Moderator briefing: {{date or "before first session"}}
- Technology check: {{date or "48 hours before each session"}}

### Analysis guidance
- Tag all findings with participant type (sighted, screen reader, keyboard-only, etc.)
- Separate accessibility barriers from usability issues
- Note severity: did the barrier block task completion, or was it friction?
```

- [ ] Every priority disability type says why it's relevant to this study and which assistive technology to support.
- [ ] The extended session length is at least 25% longer than standard, and at least 30 minutes longer for screen reader users.
- [ ] Every screener question asks about assistive technology use, never diagnosis.
- [ ] Recommendations fit `{{accommodation_budget}}`; what's ideal but unfunded is flagged, not recommended.
- [ ] Recruitment lead time is extended for specialized channels.
- [ ] Analysis guidance separates accessibility barriers from usability issues.
- [ ] Every figure carries its source or is labelled a rule of thumb.
- [ ] No em-dashes, no hedging, no filler.

## Writing guidelines

- **Ask about technology, not diagnosis:** "Do you use a screen reader?" is appropriate. "Are you blind?" is not. Frame questions around how people interact with technology.
- **Be realistic about budget:** if there's no budget for interpreters, don't recommend Deaf participants. Suggest what's feasible and flag what's ideal.
- **Separate a11y findings from usability findings:** a screen reader user who can't find the submit button has an accessibility problem. A sighted user who can't find the submit button has a usability problem. Both matter, but they have different fixes.
- **Extended session time is not optional:** plan at least 25% more time than a standard session for setup and logistics ([Section508.gov, "Tips for Usability Testing with People with Disabilities", 2026](https://www.section508.gov/test/usability-testing-with-people-with-disabilities/)), and at least 30 extra minutes for screen reader users: NN/g found a 90-minute slot yields about 60 productive minutes ([Kohler, "Conducting Mobile Accessibility Research with Screen-Reader Users", Nielsen Norman Group, 2023](https://www.nngroup.com/articles/mobile-accessibility-research/)). Scheduling standard-length sessions and rushing through is worse than not including them.
- **Recruitment takes longer:** screen reader users are not well represented in common recruiting databases (NN/g, same article), so add lead time for specialized channels. 2-3 extra weeks is a rule of thumb to adjust, not a measured figure.
- No em-dashes in output. No hedging. No filler.

## Ruled out

- Never ask "Do you have a disability?" or "What is your diagnosis?" in a screener.
- Never recommend Deaf participants when there is no budget for interpreters; suggest what's feasible and flag what's ideal.
- Never schedule standard-length sessions for assistive technology users and rush through; that is worse than not including them.
- Never merge accessibility barriers and usability issues in the findings.
- Never assume a participant's limitations; let them lead the pace.

## Not covered

- The full research plan around this: use [`/interview-plan`](https://k8mak.com/skills/interview-plan/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Personas built from the findings: use [`/persona-create`](https://k8mak.com/skills/persona-create/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) with the accessibility variant.
- Testing the product itself against WCAG: use [`/accessibility-audit`](https://k8mak.com/skills/accessibility-audit/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
