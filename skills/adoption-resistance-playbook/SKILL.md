---
name: adoption-resistance-playbook
description: 'Turn a diagnosis of resistance to a change into a phased intervention plan for each stakeholder group, with a champion network, tripwires and a sponsor briefing. Use when you know which groups are resisting a change and need concrete steps to move them to adoption. Triggers: "people won''t adopt this", "the team is resisting the change", "how do I get buy-in", "change resistance plan".'
status: stable
updated: 2026-12-25
category: Engagement Management
version: 1.0.0
license: MIT
distribution: public
tags: [product-management, change-management, adoption]
---

# /adoption-resistance-playbook -- Generate a phased intervention plan for diagnosed resistance patterns [Stable]

Use this when you've diagnosed resistance to a change initiative (via `/change-readiness-assessment`, retro themes, stakeholder interviews or your own observation) and you need a concrete plan to move specific groups from resistance to adoption. You walk away with a resistance classification, a phased intervention plan per group, a champion network, tripwires and a sponsor briefing. This is the intervention skill: it takes a diagnosis and produces tactics. It does not diagnose.

> **Related skills:** Follows [`/change-readiness-assessment`](../change-readiness-assessment/SKILL.md), which produces the diagnosis.

## You provide

- `{{change}}`: what the organization is adopting, specifically ("outcome-based roadmapping", not "agile").
- `{{diagnosis}}`: the patterns observed, as the resistance map from [`/change-readiness-assessment`](../change-readiness-assessment/SKILL.md) or a plain description of what you're seeing.
- `{{groups}}`: the distinct stakeholder groups affected (for example senior leaders, middle managers, individual contributors, partner teams).
- `{{champions}}`: who is already on board and willing to advocate.
- `{{timeline}}`: how quickly the sponsor expects progress.
- `{{failed_approaches}}`: what has already been tried to address resistance, and what didn't work.
- `{{organization}}`: the organization's name, for the playbook header.

## Process

### Step 1: Confirm the inputs

Ask for anything in **You provide** that is missing. If there is no diagnosis yet, run [`/change-readiness-assessment`](../change-readiness-assessment/SKILL.md) first.

### Step 2: Classify resistance by group

For each stakeholder group, map the dominant resistance pattern from the catalog, the legitimate concern underneath it, and the current posture (Champion, Neutral, Skeptical, Resistant, Actively blocking). Use the classification table in [`reference/templates.md`](reference/templates.md).

**Resistance pattern catalog:**

| Pattern | Looks like | Underneath it | Wrong response | Right response |
|---------|-----------|---------------|----------------|----------------|
| **Rational skepticism** | "Where's the evidence?" | They've seen initiatives fail before | Dismissing their concerns as negativity | Provide evidence, acknowledge past failures, earn trust through small wins |
| **Loss aversion** | Protecting turf, slowing decisions | They'll lose status, autonomy, or expertise they've built | Forcing compliance | Name what they keep, show what they gain, involve them in design |
| **Change fatigue** | Eye-rolling, disengagement | Too many initiatives, none completed | Adding another initiative | Retire something before adding something; show this one is different by finishing it |
| **Capacity overload** | "I'm too busy" | They literally are too busy | Telling them to "make time" | Remove something from their plate first; provide support, not more mandates |
| **Trust deficit** | Cynicism, "leadership won't follow through" | Leadership has a track record of starting and abandoning | Motivational speeches | Sponsor does something visible and costly (cancels a conflicting initiative, reallocates budget) |
| **Identity threat** | "That's not my job" / "I wasn't hired for this" | The change redefines their professional identity | Training on the new way | Coaching that honors their existing expertise while expanding their identity |
| **Silent compliance** | Nodding in meetings, no behavior change | Disagreement without psychological safety to voice it | Assuming alignment because nobody objected | Create safe channels for dissent; watch behavior, not words |

### Step 3: Design interventions by phase

For each group with a Skeptical, Resistant or Actively blocking posture, fill the intervention plan in [`reference/templates.md`](reference/templates.md): current and target posture, pattern, and four phases, each with an action, a message, an owner and a success signal.

1. **Listen and validate** (Week 1-2)
2. **Co-design and pilot** (Week 3-6)
3. **Demonstrate and expand** (Week 7-12)
4. **Sustain** (Ongoing)

### Step 4: Design the champion network

Champions are how change spreads. For each champion, record role, which skeptics they have credibility with, and an activation plan (table in [`reference/templates.md`](reference/templates.md)).

**Champion activation rules:**
- Champions must be volunteers, not voluntold. Forced advocacy is transparent and counterproductive.
- Equip them with stories, not slides. "Here's what I tried and what happened" beats "here's the corporate deck."
- Protect them. If a champion sticks their neck out and leadership doesn't back them, you've lost that person permanently.
- Recognize them, publicly and specifically.

### Step 5: Define tripwires and escalation

Set a threshold and a response for each of the five tripwires in [`reference/templates.md`](reference/templates.md): adoption metrics flat, champion burnout, active sabotage, sponsor disengagement, and silent compliance spreading.

### Step 6: Summarize for the sponsor

Write the sponsor briefing in [`reference/templates.md`](reference/templates.md): bottom line, what's working, what's at risk, 2-3 concrete asks of the sponsor, and what happens if we don't act. Compile the full playbook in the order given there.

## Output contract

- [ ] Every stakeholder group has one dominant pattern from the catalog, a named legitimate concern and a posture.
- [ ] Every Skeptical, Resistant or Actively blocking group has all four phases, each with action, message, owner and success signal.
- [ ] Every action is concrete enough to schedule (who, what, where, when).
- [ ] For each pattern used, the plan names the wrong response to avoid as well as the right one.
- [ ] Phases run in order: listen before prescribing, co-design before mandating, demonstrate before scaling.
- [ ] Every champion is a volunteer with a named activation plan.
- [ ] All five tripwires have a threshold and a response.
- [ ] The sponsor briefing has 2-3 specific asks, none of them "support the change".
- [ ] Judgment calls are `{{handlebars}}`; uncertain recommendations carry `[REVIEW: rationale]`.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Ruled out

- Never write "Improve communication" as an intervention. "Post weekly change update in #product-transformation Slack channel every Monday by 10am" is one.
- Never design an intervention before naming the legitimate concern under the resistance.
- Never prescribe before listening, mandate before co-designing, or scale before demonstrating.
- Never voluntell a champion. Forced advocacy is transparent and counterproductive.
- Never rely on self-reports of adoption. Observe practices.
- Never ask the sponsor to "support the change". Make the ask concrete.

## Not covered

- Diagnosing where resistance lives: use [`/change-readiness-assessment`](../change-readiness-assessment/SKILL.md).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.

Invented example, not a real run: [`examples/illustration.md`](examples/illustration.md).
