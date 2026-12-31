---
name: ai-workflow-redesign
description: 'Redesign one workflow around AI: map the current steps, classify each for AI potential, and produce the new workflow, a human-AI operating model, an impact estimate and a phased transition plan. Use when a team is adopting AI tools and needs to rethink how the work gets done. Triggers: "redesign this workflow for AI", "where should AI fit in our process", "which steps can AI take over".'
status: stable
updated: 2026-12-25
category: AI & Agents
version: 1.0.0
license: MIT
distribution: public
tags: [ai, workflow, process-improvement]
---

# /ai-workflow-redesign -- Redesign a workflow around AI capabilities, not just bolt AI onto existing processes [Stable]

Use this when a team or organization is adopting AI tools and needs to rethink how work actually gets done, not just add a chatbot to the existing process. The difference between "we use AI" and "AI transformed our workflow" is whether someone redesigned the work or just added a tool. You walk away with the current workflow mapped, each step classified for AI potential, a redesigned workflow, a human-AI operating model, an impact estimate with visible assumptions, a team readiness check and a phased transition plan.

> **Related skills:** Follows [`/ai-adoption-evaluator`](https://k8mak.com/skills/ai-adoption-evaluator/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for tool selection. Feeds [`/ai-governance-framework`](../ai-governance-framework/SKILL.md) for policy guardrails.

> **Platform context:** Platform teams use this to redesign workflows at scale across multiple consuming teams, not just one. Run per team to surface common workflow patterns, then consolidate into platform-level capabilities that serve multiple teams simultaneously.

## You provide

- `{{workflow}}`: the specific workflow being redesigned (for example "quarterly business review preparation", "customer onboarding", "code review process", "content production pipeline").
- `{{current_pain}}`: what's slow, expensive, error-prone or unsatisfying about it today.
- `{{ai_tools}}`: the AI tools the team has or plans to use.
- `{{participants}}`: the humans involved today, by role.
- `{{volume}}`: how often the workflow runs (daily, weekly, per customer).
- `{{quality_requirements}}`: where accuracy matters most and what errors cost.
- `{{constraints}}`: regulatory, contractual, cultural or technical constraints on AI use.
- `{{organization}}`: the organization name for the document header.

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing.

### Step 2: Map the current workflow

Document every step of the current workflow, who does it, how long it takes and its pain level, using the Step 2 table in [`reference/templates.md`](reference/templates.md). For each step capture cognitive load, judgment required, data dependency, error rate and whether work piles up there.

### Step 3: Classify each step for AI potential

Classify each step with a rationale and the risk if AI handles it (table in [`reference/templates.md`](reference/templates.md)):

| Category | Description | Example |
|----------|-------------|---------|
| **Automate** | AI can do this end-to-end with minimal oversight | Data formatting, report generation, scheduling |
| **Augment** | AI does the heavy lifting, human reviews and refines | Draft writing, data analysis, code generation |
| **Accelerate** | AI speeds up a human-led step without replacing it | Research assistance, template generation, summarization |
| **Assist** | AI provides context or recommendations during a human-led step | Decision support, anomaly detection, next-best-action |
| **Avoid** | AI should not touch this step | Final approval on regulated decisions, empathetic conversations, high-stakes negotiations |

**Rules for classification:**
- If the step requires empathy, nuance or relationship, classify as Avoid or Assist.
- If the step has regulatory oversight requirements, classify as Augment at most (human in the loop).
- If errors in this step are costly or irreversible, add human review even if AI could do it.
- If the step is high-volume and low-judgment, Automate is likely correct.

### Step 4: Design the new workflow

Redesign the workflow with AI integrated, using the Step 4 table in [`reference/templates.md`](reference/templates.md): actor (human, AI or both), action, what AI does specifically, new time and what changed and why. Apply the design principles:
- **Eliminate steps, don't just speed them up.** If AI makes a step unnecessary, remove it.
- **Add quality gates where you removed humans.** If AI now handles a step a human used to review, add an explicit review checkpoint.
- **Design for the failure mode.** What happens when the AI produces bad output? Who catches it? How?
- **Preserve the human judgment layer.** The goal is to redirect human attention from routine to judgment, not to remove humans.

### Step 5: Define the human-AI operating model

Fill the operating model in [`reference/templates.md`](reference/templates.md): role changes (what each role stops and starts doing), quality assurance for every AI-handled step (review method, frequency, escalation trigger) and the feedback loop for AI output quality, process efficiency and user or customer impact.

### Step 6: Estimate the impact

Fill the impact estimate in [`reference/templates.md`](reference/templates.md): end-to-end time, human hours per cycle, error rate, cost per cycle and capacity, each current against projected with the improvement and a High, Med or Low confidence. List the assumptions behind the estimates so the user can evaluate confidence.

### Step 7: Assess team AI design readiness

Assess whether the team can design the AI-integrated workflow, not just use it. Fill the Step 7 table in [`reference/templates.md`](reference/templates.md): rate each of its four capabilities None, Basic or Strong, name the gap and give a recommendation. The table and the note under it say what to run for each gap and what to do when most capabilities are "None".

### Step 8: Plan the transition

Fill the transition plan in [`reference/templates.md`](reference/templates.md) in three phases: shadow mode (AI runs in parallel, output compared but not used, to validate quality), augmented mode (AI drafts, humans review and edit, measure edit distance to calibrate quality gates) and operational mode (AI handles classified steps, humans handle judgment and exceptions). Name the rollback trigger that would send the team back to the old workflow.

Assemble the deliverable from the output format in [`reference/templates.md`](reference/templates.md): current workflow, AI opportunity classification, redesigned workflow, human-AI operating model, impact estimate and transition plan.

## Output contract

- [ ] Every current workflow step has an actor, action, time and pain level.
- [ ] Every step has one of the five classifications, a rationale and a risk if AI handles it, and the classification rules from Step 3 hold.
- [ ] Every AI step in the redesign names which tool does what, specifically, and has a "what if this goes wrong" answer.
- [ ] Every step where AI replaced a human reviewer has an explicit quality gate.
- [ ] Every AI-handled step has a review method, a frequency and an escalation trigger.
- [ ] Time savings show the math (current, projected, difference), and every estimate has a confidence level and listed assumptions.
- [ ] The transition plan has all three phases and a named rollback trigger.
- [ ] Assumptions carry `[REVIEW: assumption]` and uncertain classifications carry `[REVIEW: needs testing]`.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Ruled out

- Never write "AI handles this". Name the tool and the human check: "Claude generates the first draft using the brief template; the PM reviews for accuracy and tone."
- Never leave an AI step without a named failure mode.
- Never say "faster" without quantifying it.
- Never oversell. If the confidence on an estimate is low, say so.
- Never remove the human judgment layer; redirect it.
- Never classify a step with regulatory oversight above Augment.

## Not covered

- Choosing which AI tool to adopt: use [`/ai-adoption-evaluator`](https://k8mak.com/skills/ai-adoption-evaluator/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Policy guardrails for AI use: use [`/ai-governance-framework`](../ai-governance-framework/SKILL.md).

## Examples

**Evidence:** Run once (2026-12-25, solo agent run, no human reviewer yet) on the workflow for reviewing skills before public release.

- [Reviewing skills before public release (2026-12-25)](examples/2026-12-25-skill-release-review.md)
