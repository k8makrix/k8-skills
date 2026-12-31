---
name: design-critique
description: 'Plan and run a structured design critique: roles, ground rules, time-boxed rounds, an async option and a synthesis with owned action items. Use when a team needs to review a design together and you want useful feedback, not a free-for-all of opinions. Triggers: "design critique", "design crit", "feedback session on this design", "review this design with the team".'
status: stable
updated: 2026-12-25
category: Design
version: 1.0.0
license: MIT
distribution: public
tags: [design, feedback, facilitation]
---

# /design-critique -- Facilitate a structured design critique session [Stable]

Use this when a team needs to review designs collaboratively and you want to facilitate a productive critique, not a free-for-all of opinions. You walk away with a facilitation plan with roles and time-boxed rounds (or an async template), and an actionable synthesis of the feedback. For one person evaluating a design without a session, use [`/design-review`](https://k8mak.com/skills/design-review/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

> **Related skills:** Use [`/design-review`](https://k8mak.com/skills/design-review/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for individual (non-facilitated) design evaluation. Pair with [`/facilitation-guide`](https://k8mak.com/skills/facilitation-guide/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for general facilitation techniques. Follow up with [`/usability-findings`](../usability-findings/SKILL.md) if the critique surfaces testable hypotheses.

## You provide

- `{{design}}`: what's being critiqued: design mockups, prototype, or live product feature, with a link.
- `{{designer_intent}}`: what problem the design solves and what constraints shaped it.
- `{{feedback_requested}}`: what the designer wants help with: layout, flow, copy, accessibility, visual hierarchy, interaction model.
- `{{participants}}`: who's in the room: designers, engineers, PMs, stakeholders.
- `{{time_available}}`: how long the session is. Recommended: 30-45 minutes per design.
- `{{format}}`: synchronous (live session) or asynchronous (written feedback).

## Process

The plan, async and synthesis templates are in [`reference/templates.md`](reference/templates.md), word for word.

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing.

### Step 2: Set up the critique structure

**For synchronous sessions,** build the plan with the template in [`reference/templates.md`](reference/templates.md#step-2-set-up-the-critique-structure):

- **Roles:** presenter (the designer: presents, states intent and constraints, listens during feedback rounds), facilitator (keeps time, enforces rules, synthesizes at the end), critics (everyone else, structured feedback).
- **Ground rules:** feedback is about the design, not the designer; start with the designer's question; observations before solutions; one speaker at a time; "I like / I wish / What if" for individual comments.
- **Agenda:** context (3 min), silent review (3 min), clarifying questions only (3 min), round 1 observations, "I notice..." (8 min), round 2 suggestions, "What if..." and "I wish..." (8 min), designer response (3 min), synthesis (2 min).

**For asynchronous critiques,** use the async template in the same file: design link, the designer's question, constraints, a feedback block (what works well, where I see friction, suggestions with reasoning, questions) and a deadline.

### Step 3: Synthesize feedback

After the critique (or after async feedback is collected), produce the synthesis with the template in [`reference/templates.md`](reference/templates.md#step-3-synthesize-feedback): consensus feedback (raised by several people) with suggested direction, divergent feedback with each view and the designer's call, action items with owner and priority (Must-do / Should-do / Consider), and a parking lot for ideas that belong in a different discussion.

### Step 4: Close

Ask the presenter:
- Does this synthesis capture what you heard?
- Are the action items clear enough to act on?
- Do you need a follow-up critique after revisions?

## Output contract

Present the critique plan and synthesis as formatted text in the conversation. The synthesis can be attached to the design file or story in the project tracker.

- [ ] The plan names the presenter, facilitator and critics, and lists all five ground rules.
- [ ] Every agenda item has a time box, and the total fits `{{time_available}}`.
- [ ] Observation and suggestion rounds are separate.
- [ ] The first feedback responds to `{{feedback_requested}}`.
- [ ] The synthesis separates consensus from divergent feedback, and every divergent topic records the designer's call.
- [ ] Every action item has an owner and a priority.
- [ ] Every piece of feedback is specific: it names the element, the problem and why.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Writing guidelines

- **Structure prevents pile-on.** The rounds exist to separate observation from prescription. Enforce them.
- **The designer decides.** A critique produces input, not decisions. The designer owns the outcome.
- **Specificity is kindness.** "The visual hierarchy on the settings page makes the save button hard to find because it blends with secondary actions" is more helpful than "the settings page needs work."
- **Praise is data too.** "I like how the empty state guides the user to their first action" tells the designer what to protect.
- **Time-box strictly.** Critiques expand to fill available time. Use a timer.

## Ruled out

- Never let feedback target the designer instead of the design. "This layout might confuse users because..." not "You should have..."
- Never let critics answer a different question from the one the designer asked.
- Never jump to solutions before describing the problem.
- Never let the critique make decisions; the designer owns the outcome.
- Never run a round without a timer.

## Not covered

- Evaluating a design on your own, without a session: use [`/design-review`](https://k8mak.com/skills/design-review/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- General facilitation techniques: use [`/facilitation-guide`](https://k8mak.com/skills/facilitation-guide/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Turning testable hypotheses from the critique into findings: use [`/usability-findings`](../usability-findings/SKILL.md).
- Feedback left on a Miro board: use [`/miro-review`](../miro-review/SKILL.md).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
