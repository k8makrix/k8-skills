---
name: usability-findings
description: 'Synthesize usability test sessions into task success metrics, severity-scored findings, patterns and a stakeholder-ready summary. Use when moderated or unmoderated sessions are done and the raw observations need to become findings the team can act on. Triggers: "usability findings", "usability test results", "synthesize user testing notes", "task success".'
status: stable
updated: 2026-12-25
category: Design
version: 1.0.0
license: MIT
distribution: public
tags: [ux-research, synthesis, findings]
---

# /usability-findings -- Synthesize usability test sessions into actionable findings [Stable]

Use this when you've completed usability test sessions (moderated, unmoderated or guerrilla) and need to synthesize the raw observations into severity-scored findings, task success metrics and a stakeholder-ready summary. You walk away with a task success table, structured findings with evidence and recommendations, a pattern analysis and an executive summary. It completes the loop started by [`/usability-test-plan`](../usability-test-plan/SKILL.md).

> **Related skills:** Follows [`/usability-test-plan`](../usability-test-plan/SKILL.md), which sets the tasks and success criteria. Use [`/research-synthesize`](https://k8mak.com/skills/research-synthesize/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for broader research synthesis. Feeds [`/ux-audit`](https://k8mak.com/skills/ux-audit/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for a full product assessment and [`/story-write`](https://k8mak.com/skills/story-write/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for stories from the top findings. Pair with [`/design-review`](https://k8mak.com/skills/design-review/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) to evaluate proposed fixes.

## You provide

- `{{session_data}}`: observation notes, recording timestamps, task completion logs or transcripts from the sessions.
- `{{test_plan}}`: the original task list, success criteria and participant profiles, if they came from a prior test plan.
- `{{participant_count}}`: how many people completed each task.
- `{{test_method}}`: moderated (live), unmoderated (recorded) or guerrilla (informal).
- `{{product_context}}`: what was tested and at what fidelity (prototype, staging, production).

Without `{{session_data}}` there is nothing to synthesize: stop and ask for it. A finding with no observed evidence is left out, not written up from memory.

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing.

### Step 2: Task success analysis

Score each task across all participants with the table in [`reference/findings-templates.md`](reference/findings-templates.md#step-2-task-success-analysis): direct success, indirect success, failure and abandonment as counts and percentages, plus average and target time.

- **Direct success:** completed without errors or backtracking.
- **Indirect success:** completed but with errors, confusion or assistance.
- **Failure:** could not complete the task.
- **Abandonment:** gave up before completing.

### Step 3: Finding extraction

For each usability problem observed, write a structured finding with the template in [`reference/findings-templates.md`](reference/findings-templates.md#step-3-finding): severity, frequency (X of Y participants), tasks affected, what happened, why it matters, evidence (quotes, timestamps, behaviour) and a recommendation specific enough to act on.

### Step 4: Severity scoring

Apply consistent severity criteria:

| Severity | Definition | Action |
|----------|-----------|--------|
| **Critical** | Prevents task completion. Multiple participants failed. | Fix before release |
| **Major** | Causes significant delay or confusion. Users complete with difficulty. | Fix in current cycle |
| **Minor** | Noticeable friction but users recover quickly. | Plan for next cycle |
| **Cosmetic** | Aesthetic or preference issue. No impact on task success. | Backlog |

Cross-check severity against frequency. These two checks are rules of thumb to adjust, not a published scale; [Nielsen, "Severity Ratings for Usability Problems", Nielsen Norman Group, 1994](https://www.nngroup.com/articles/how-to-rate-the-severity-of-usability-problems/) treats frequency, impact and persistence as separate factors of severity:
- A problem 1 participant hit is likely Minor unless it blocked task completion.
- A problem 4+ participants hit (in a 5-person test) is at least Major.

### Step 5: Pattern analysis

Group findings into themes with the table in [`reference/findings-templates.md`](reference/findings-templates.md#step-5-pattern-analysis): pattern, the findings in it, frequency and a root cause hypothesis.

### Step 6: Stakeholder summary

Produce a concise summary for stakeholders who won't read the full report, with the template in [`reference/findings-templates.md`](reference/findings-templates.md#step-6-executive-summary): what was tested, participants, three key findings, an overall assessment (Ready for launch / Needs iteration / Major rework needed) and the top 3 recommendations.

### Step 7: Review

Ask the user:
- Do the severity ratings match what you observed in sessions?
- Are there findings I missed from your notes?
- Do the recommendations feel actionable for your team?
- Should I create stories from the top findings using [`/story-write`](https://k8mak.com/skills/story-write/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills)?

Present the findings as formatted text in the conversation. The executive summary can be shared directly with stakeholders; individual findings can be converted to backlog items.

## Output contract

- [ ] Every task has direct success, indirect success, failure and abandonment counts, and average against target time.
- [ ] Every finding states its frequency as X of Y participants; N=1 findings are marked lower confidence.
- [ ] Every finding has a severity from the four-level table, cross-checked against frequency (4+ of 5 is at least Major).
- [ ] Every finding leads with observed behaviour ("3 of 5 users clicked the wrong button"), not interpretation ("users are confused").
- [ ] Every major finding carries 1-2 participant quotes.
- [ ] Every recommendation is specific enough to act on ("Move the Settings link from the profile dropdown to the main sidebar").
- [ ] A "What worked well" section names what the team should protect.
- [ ] The executive summary has three key findings, an overall assessment and the top 3 recommendations.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Writing guidelines

- **Observations, not interpretations.** Lead with what happened.
- **Frequency matters.** Always note how many participants encountered each issue. N=1 findings are lower confidence.
- **Severity is about impact, not effort.** A one-line CSS fix can address a Critical finding. A Major refactor might fix a Minor issue.
- **Quotes bring findings to life.** Include 1-2 participant quotes per major finding.
- **Recommendations are specific.** "Improve the navigation" is not actionable.
- **Acknowledge what worked.** Include a "What worked well" section so the team knows what to protect.

## Ruled out

- Never present an interpretation as a finding. "Users are confused" is not a finding; what they did is.
- Never score severity by the effort of the fix. Severity is about impact.
- Never write a vague recommendation like "Improve the navigation".
- Never drop the frequency from a finding.
- No em-dashes, no hedging, no filler.

## Not covered

- Planning the test itself: use [`/usability-test-plan`](../usability-test-plan/SKILL.md).
- Broader research synthesis across methods: use [`/research-synthesize`](https://k8mak.com/skills/research-synthesize/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- A full heuristic product assessment: use [`/ux-audit`](https://k8mak.com/skills/ux-audit/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Evaluating the proposed fixes: use [`/design-review`](https://k8mak.com/skills/design-review/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Writing stories from the findings: use [`/story-write`](https://k8mak.com/skills/story-write/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
