---
name: incident-postmortem
description: 'Write a blameless postmortem for a production incident or a finished project: timeline, contributing factors, response assessment and action items with owners and dates. Use when an incident is resolved and the team needs to learn from it, or a project has ended and you want its lessons written down. Triggers: "postmortem", "incident review", "what went wrong", "lessons learned".'
status: experimental
updated: 2026-12-25
category: Engineering
version: 1.0.0
license: MIT
distribution: public
tags: [incident-management, engineering, retrospectives]
---

# /incident-postmortem -- Run a structured blameless postmortem for incidents or projects [Experimental]

Use this when a production incident has been resolved and the team needs to learn from it, or when you're facilitating a postmortem for another team. Also use it proactively to establish postmortem culture before the first incident hits, or as a project postmortem that captures lessons learned without incident-specific framing. You walk away with a postmortem document: timeline, contributing factors, severity classification (or goal assessment), detection and response assessment, and tracked action items, plus an optional meeting agenda.

> **Related skills:** Use [`/delivery-diagnose`](../delivery-diagnose/SKILL.md) when the problem is chronic delivery issues rather than a discrete incident. Pair with [`/instrumentation-plan`](https://k8mak.com/skills/instrumentation-plan/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) to improve detection for future incidents. Use [`/observability-plan`](https://k8mak.com/skills/observability-plan/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) if the incident revealed blind spots in product-level monitoring.

## You provide

- `{{postmortem_type}}`: incident (default) or project. Project mode replaces severity classification and incident timeline with outcome reflection and goal achievement assessment.
- `{{incident_summary}}`: what happened, in plain language.
- `{{severity}}`: how bad it was, in the team's existing severity levels, or classified with the default scale in Step 1.
- `{{timeline_data}}`: alerts, Slack messages, on-call pages, deploy logs, status page updates, customer reports. Raw is fine.
- `{{resolution}}`: what fixed it, and who was involved.
- `{{impact}}`: users affected, revenue impact, data loss, SLA breach, reputational cost.
- `{{team_context}}`: who was on call, and the team's postmortem experience level.
- `{{project_inputs}}` (project mode only): original goals and success criteria; what was delivered vs. planned (scope, timeline, quality); stakeholder feedback; team composition and dynamics; planned vs. actual milestones.

## Process

Steps 2-5 fill the templates in [`reference/postmortem-templates.md`](reference/postmortem-templates.md).

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing. If severity levels don't exist yet, use this default scale:

| Level | Label | Definition |
|-------|-------|-----------|
| SEV-1 | Critical | Service down for all users, data loss, or security breach |
| SEV-2 | Major | Significant degradation, large subset of users affected |
| SEV-3 | Minor | Limited impact, workaround available, small user subset |
| SEV-4 | Low | Cosmetic or edge case, no user-facing impact |

**If project postmortem:** skip the severity table and gather `{{project_inputs}}` instead.

### Step 2: Reconstruct the timeline

Build a chronological timeline from the raw data in the Timeline table in `reference/postmortem-templates.md`: time (UTC), event, source, actor. Mark the key timestamps (detection, escalation, mitigation, resolution, communication) and compute the time gaps visibly: detection to escalation, escalation to mitigation, in minutes. Flag any gaps where "we don't know what happened": those are learning opportunities, not failures.

### Step 3: Identify contributing factors

Use a contributing factors analysis, not "root cause analysis." Incidents rarely have a single root cause: they emerge from the interaction of multiple contributing factors. Categorize them as process, technical, human and organizational factors, using the block in `reference/postmortem-templates.md`.

**Blameless framing rules:**
- Name roles, not people. "The on-call engineer" not "Alex."
- Describe what happened, not what someone should have done. "The alert was not actionable" not "They ignored the alert."
- Ask "what made this outcome likely?" not "who caused this?"
- Treat every human action as reasonable given what they knew at the time.

### Step 4: Assess detection and response

Evaluate how well the system and team responded, phase by phase (detection, triage, communication, mitigation, resolution): what happened, what worked, what didn't. Use the table in `reference/postmortem-templates.md`.

### Step 5: Generate the postmortem document

For an incident, fill the incident postmortem document in `reference/postmortem-templates.md`: header, summary, impact, timeline, contributing factors, detection and response assessment, what went well, action items typed Prevent / Detect / Mitigate / Process, and the follow-up schedule (action item review 2 weeks after the postmortem, retro check-in at the next retro).

For a project, use the project postmortem template there instead: goals vs. outcomes, what went well, what we would do differently, lessons learned (process, technical, people, stakeholders), recommendations for future projects, and action items.

### Step 6: Facilitate the postmortem meeting (optional)

If the user is facilitating a live postmortem, provide this agenda:

1. **Set the tone** (2 min): "This is a blameless postmortem. We're here to learn, not to assign blame. Every action taken during the incident was reasonable given what people knew at the time."
2. **Walk through the timeline** (10 min): present the timeline, ask for corrections and additions.
3. **Discuss contributing factors** (15 min): present the factors, ask "what else made this outcome likely?"
4. **Identify action items** (10 min): for each contributing factor, ask "what would reduce the likelihood or impact of this factor?"
5. **Prioritize actions** (5 min): rank by leverage (prevent > detect > mitigate > process) and effort.
6. **Assign owners and dates** (5 min): every action item gets an owner and a due date. No orphan items.
7. **Close** (3 min): confirm follow-up schedule, thank the team.

**Facilitation tips:**
- If someone starts blaming, redirect: "Let's focus on what made that outcome likely, not who did what."
- If the group fixates on a single root cause, ask: "What else had to be true for this to happen?"
- If action items are vague, push for specificity: "What does 'improve monitoring' mean concretely? What metric, what threshold, what alert?"

### Step 7: Discuss

Ask the user:
- Does this capture the incident accurately?
- Are there contributing factors we missed?
- Are the action items concrete enough to execute?
- Should I draft a customer-facing summary or internal announcement? (It stays a draft for the user to approve; never send it.)
- Want me to set up a follow-up action item review prompt?

## Output contract

Present the postmortem document as formatted text in the conversation, or save it to a file if requested.

- [ ] The document names roles, not people, and contains no blame language.
- [ ] The timeline is in UTC, with detection, escalation, mitigation, resolution and communication timestamps and the gaps computed in minutes.
- [ ] Unknown stretches of the timeline are flagged, not filled in.
- [ ] Contributing factors cover process, technical, human and organizational categories; the document never names a single "root cause".
- [ ] Every finding is specific ("Connection pool hit 100% at 14:23 UTC", not "database was overloaded").
- [ ] "What went well" is filled, not skipped.
- [ ] Every action item has a type, an owner and a due date.
- [ ] A follow-up schedule is set.
- [ ] Project mode replaces severity and incident timeline with goals vs. outcomes and lessons learned.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Writing guidelines

- **Blameless, always.** The document should be safe to share with anyone in the organization without anyone feeling attacked.
- **Specific over vague.** "Connection pool hit 100% at 14:23 UTC" beats "database was overloaded."
- **Contributing factors, not root cause.** The phrase "root cause" implies a single point of failure. Complex systems fail for multiple interacting reasons.
- **Action items are commitments.** Every action item needs an owner and a date. "We should probably look into this" is not an action item.
- **Celebrate what worked.** Postmortems that only catalog failures miss the chance to reinforce good practices.

## Ruled out

- Never name a person where a role will do, and never write what someone should have done.
- Never frame the analysis as a single root cause.
- Never leave an action item without an owner and a due date; "We should probably look into this" is not an action item.
- Never write vague action items such as "improve monitoring" without a metric, threshold and alert.
- Never catalog only failures; call out what worked.
- Never send a customer-facing summary or announcement; draft it for the user to approve.

## Not covered

- Chronic delivery issues rather than a discrete incident: use [`/delivery-diagnose`](../delivery-diagnose/SKILL.md).
- Improving detection with system instrumentation: use [`/instrumentation-plan`](https://k8mak.com/skills/instrumentation-plan/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Product-level monitoring blind spots: use [`/observability-plan`](https://k8mak.com/skills/observability-plan/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Planning how to respond to the next incident: use [`/incident-response-plan`](../incident-response-plan/SKILL.md).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
