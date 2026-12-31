---
name: change-readiness-assessment
description: 'Score an organization''s readiness for a specific change across five dimensions, map where resistance sits, name the critical blockers and recommend a path. Use when an organization is about to attempt a big change (new operating model, tool migration, reorg) and you need to know what will block it. Triggers: "are we ready for this change", "change readiness", "will this rollout stick".'
status: stable
updated: 2026-12-25
category: Assessment & Diagnostics
version: 1.0.0
license: MIT
distribution: public
tags: [product-management, change-management, assessment]
---

# /change-readiness-assessment -- Assess organizational readiness for a specific change initiative [Stable]

Use this when an organization is about to attempt a significant change (product model adoption, agile transformation, tool migration, org restructure, new process rollout) and you need to surface the cultural, structural and capability blockers that will kill adoption before they do. You walk away with a readiness assessment: five scored dimensions, a resistance map, a composite score, the critical blockers and a recommended path. It is a diagnostic skill, not an intervention skill. It tells you where resistance lives and how severe it is.

> **Related skills:** Feeds [`/adoption-resistance-playbook`](../adoption-resistance-playbook/SKILL.md) for intervention design.

## You provide

- `{{Organization}}`: name, size, industry, and relevant history (how long it has operated the current way).
- `{{change}}`: precisely what is being attempted. "Agile transformation" is too vague; "Shifting 12 product teams from project-based delivery to outcome-based product teams with dedicated PMs" is useful.
- `{{sponsor}}`: who sponsors the change, their level, and how much organizational capital they have.
- `{{timeline}}`: when leadership expects this to be "done".
- `{{previous_attempts}}`: whether the org has tried this or similar before, and what happened.
- `{{known_resistance}}`: where pushback is already visible, who's vocal, who's quietly disengaging.
- `{{available_data}}` (optional): engagement scores, attrition data, recent surveys, retro themes, exit interview patterns.

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing.

### Step 2: Assess the five readiness dimensions

Rate each dimension 1 to 5 with specific evidence and a risk level, in the table in [`reference/templates.md`](reference/templates.md).

**Leadership alignment:** do leaders agree on what the change is, why it matters, and what success looks like?
- 5: unified vision, sponsor has authority and budget, leaders model the change.
- 3: leaders agree in principle but haven't aligned on specifics or trade-offs.
- 1: leaders disagree on the need for change, or the sponsor lacks authority.

**Middle management capacity:** can the people who run day-to-day operations absorb and drive this change?
- 5: managers have the bandwidth, skills and motivation to coach their teams through change.
- 3: managers are willing but already at capacity; the change is "one more thing".
- 1: managers are the primary source of resistance, or too stretched to lead anything new.

**Team capability:** do the people doing the work have the skills the change requires?
- 5: teams have the skills or clear access to training, and they're motivated to learn.
- 3: skill gaps exist but are addressable with targeted coaching (weeks, not months).
- 1: the change requires fundamentally new skills the org has never built.

**Cultural compatibility:** does the org's actual culture (not the stated one) support this change?
- 5: the change aligns with how people already want to work; it removes friction.
- 3: the change is neutral to culture; it doesn't fight existing norms but doesn't ride them either.
- 1: the change directly contradicts deeply held norms (for example, "move to autonomous teams" in a command-and-control culture).

**Infrastructure readiness:** are the tools, processes and systems in place for the new way of working?
- 5: infrastructure already exists or is trivially adoptable.
- 3: infrastructure needs moderate investment but is achievable within the timeline.
- 1: the change requires infrastructure that doesn't exist and can't be built in time.

### Step 3: Identify resistance patterns

Classify observed and predicted resistance with the resistance map in [`reference/templates.md`](reference/templates.md): rational skepticism, loss aversion, change fatigue, capacity overload, trust deficit, identity threat, silent compliance. For each pattern rated Medium or High, note **who** (which roles, teams or individuals), **why** (the legitimate concern underneath) and **signal** (how you would detect it getting worse).

### Step 4: Calculate the readiness score

Sum the five dimensions into a composite out of 25, showing the addition, and place it in the band from [`reference/templates.md`](reference/templates.md): 20 to 25 ready to proceed, 15 to 19 proceed with targeted investment, 10 to 14 significant risk, 5 to 9 not ready.

### Step 5: Surface the critical blockers

Identify the 2 to 3 blockers that, if unaddressed, will cause the change to fail regardless of execution quality. For each: what it is, why it's fatal, the evidence, and whether it's addressable (yes with investment, yes but timeline risk, or no: redesign the change). Template in [`reference/templates.md`](reference/templates.md).

### Step 6: Recommend a path forward

Recommend one path from the score and blockers:

| Path | When to choose | What it involves |
|------|---------------|-----------------|
| **Launch** | Score 20+ and no fatal blockers | Proceed with the change; build readiness interventions into the rollout plan |
| **Invest then launch** | Score 15-19 or addressable blockers | Spend 4-8 weeks building readiness before formal launch; pilot with a willing team |
| **Redesign** | Score 10-14 or blockers that require redesign | The change as currently conceived won't work; adjust scope, sequence, or approach |
| **Foundation first** | Score 5-9 or foundational trust/culture issues | Build trust and capability before attempting this change; forcing it now will make future changes harder |

Include the immediate next steps (what happens this week), who needs to be in the room for the readiness conversation, and what to tell the sponsor: a direct, honest framing of the situation. Assemble the document from the output template in [`reference/templates.md`](reference/templates.md).

## Output contract

- [ ] The executive summary gives the readiness verdict and what should happen next in 2 to 3 sentences.
- [ ] All five dimensions have a 1 to 5 score, specific evidence and a risk level.
- [ ] Every Medium or High resistance pattern names who, why and the signal.
- [ ] The composite score shows the addition and its band.
- [ ] There are 2 to 3 critical blockers, each with what, why fatal, evidence and addressability.
- [ ] One path is recommended, with next steps, who needs to be in the room, and what to tell the sponsor.
- [ ] A "Risks to This Assessment" table lists assumptions and what follows if each is wrong.
- [ ] Uncertain assessments carry `[REVIEW: need more data on X]`.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Ruled out

- Never sugarcoat a readiness assessment. A sugarcoated assessment hides the risks that sink the change. Do not cite the familiar "70% of transformations fail" figure either: a review of its five published sources found no empirical evidence behind it ([Hughes, 2011, *Journal of Change Management*](https://research.brighton.ac.uk/en/publications/do-70-per-cent-of-all-organizational-change-initiatives-really-fa/)).
- Never blame individuals for resistance. "Middle management is at capacity" is a system observation, not a character judgment.
- Never dismiss rational resistance. Skepticism after three failed initiatives is pattern recognition, not resistance.
- Never hide how the score was reached. Show the math.
- Never design the intervention here. This skill diagnoses; intervention design belongs to [`/adoption-resistance-playbook`](../adoption-resistance-playbook/SKILL.md).

## Not covered

- Designing interventions for the resistance found: use [`/adoption-resistance-playbook`](../adoption-resistance-playbook/SKILL.md).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.

Invented example, not a real run: [`examples/illustration.md`](examples/illustration.md).
