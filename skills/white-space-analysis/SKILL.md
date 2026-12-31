---
name: white-space-analysis
description: >-
  Identify invisible queue time between active work steps in multi-handoff
  processes, with a white-space ratio, a heat map and prioritized fixes. Use
  when a process takes far longer end to end than anyone actually works on it.
  Triggers: "white space analysis", "where does the time go", "queue time
  between handoffs", "why does this take so long".
status: experimental
updated: 2026-12-24
category: Assessment & Diagnostics
version: 1.0.0
license: MIT
distribution: public
tags: [strategy, market-analysis, opportunities]
---

# /white-space-analysis -- Identify invisible queue time between active work steps in multi-handoff processes [Experimental]

Use this when a process has total elapsed time far exceeding total active effort: the gap between "how long this takes" and "how long someone is actually working on it" reveals the optimization opportunity. It works across any domain with multi-party handoffs: clinical trials, government approvals, insurance claims, legal review, enterprise procurement, onboarding. The white-space ratio is the single most powerful diagnostic for process improvement because it shows where time disappears without anyone noticing. You walk away with the ratio, a step-by-step heat map, a friction catalog for each hotspot, prioritized interventions, and a list of the queues you are deliberately not changing.

> **Related skills:** Pairs with `/trial-startup-map` for clinical trial startup pipelines. Extends `/current-vs-future-state` with quantitative handoff analysis.

## You provide

- `{{process}}`: the process being analyzed (e.g., site activation, insurance claim processing, vendor onboarding).
- `{{elapsed_time}}`: how long it takes end to end: best case, typical, worst case.
- `{{active_effort}}`: if you added up all the hours someone is actually working on it, how many hours.
- `{{handoffs}}`: how many times work passes from one person or team to another.
- `{{systems}}`: how many different systems or tools the work touches.
- `{{waiting_points}}`: where work sits idle, and what people are waiting for.

A figure the user cannot give stays a gap marked `[ASSUMPTION: ...]`, never an invented number.

## Process

### Step 1: Scope the process

Ask for anything in **You provide** that is missing. If the user can give elapsed time and active effort, calculate the initial white-space ratio immediately, in the same units (working hours):

**White-space ratio** = (Elapsed time - Active effort) / Elapsed time

| Ratio | Interpretation |
|-------|---------------|
| < 0.50 | Active process -- most elapsed time is productive work |
| 0.50-0.70 | Moderate white space -- some optimization opportunities |
| 0.70-0.85 | High white space -- significant time lost to handoffs, waiting, and queues |
| > 0.85 | Extreme white space -- the process is mostly waiting, not working |

These bands, and the 0.80 hotspot threshold in Step 3, are a practitioner rule of thumb from the original skill, not a published benchmark.

**Example:** Clinical trial site activation takes ~167 days elapsed (the median for cancer centers, AACI benchmarking survey 2018) but only ~20-40 hours of active effort (a practitioner estimate). Math: 167 days x 8 working hours = 1,336 hours; (1,336 - 40) / 1,336 = 0.97. White-space ratio: 0.97+. Nearly all the time is waiting.

### Step 2: Map the handoff chain

For each handoff, capture:

| Element | What to document |
|---------|-----------------|
| **From** | Who/what completes the upstream step? (role, not name) |
| **To** | Who/what receives the work? (role, not name) |
| **Trigger** | What signals the handoff? (email, system notification, meeting, nothing -- it just sits) |
| **Format** | How does work arrive? (email attachment, system update, verbal, shared drive, portal upload) |
| **Queue time** | How long does work typically sit before the next person picks it up? |
| **Queue cause** | Why does it sit? (competing priorities, batch processing, missing information, no visibility, approval bottleneck) |
| **Visibility** | Can anyone see that work is waiting? Or is it invisible until someone asks? |
| **Escalation** | Is there a mechanism to escalate if work sits too long? What's the threshold? |

Common handoff friction patterns:
- **Invisible queue:** work arrives via email or shared drive with no tracking; nobody knows it's waiting until someone asks.
- **Batch processing:** the recipient accumulates items and processes them in batches (weekly review, monthly cycle) instead of continuously.
- **Missing information loop:** work arrives incomplete, gets sent back, waits again; each round-trip adds days.
- **Approval bottleneck:** one person must approve but has 50 other things competing for attention.
- **System re-entry:** the recipient must manually enter information from the handoff into their own system before they can act.
- **Timezone/availability gap:** the handoff crosses timezones or part-time availability windows, adding calendar days.
- **Format mismatch:** work arrives in a format the recipient can't use directly (PDF when they need structured data, email when they need a system record).
- **No-trigger handoff:** there is no explicit signal that work is ready; the next person just "knows" to check periodically.

### Step 3: Build the white-space heat map

Produce a step-by-step analysis showing where white space accumulates:

```
## White-Space Heat Map: {{process name}}

| Step | Active Effort | Queue Before | Queue After | Elapsed | White Space | Cause |
|------|--------------|-------------|-------------|---------|-------------|-------|
| {{step 1}} | {{hrs}} | -- | {{days}} | {{days}} | {{ratio}} | {{cause}} |
| {{step 2}} | {{hrs}} | {{days}} | {{days}} | {{days}} | {{ratio}} | {{cause}} |
| ... | | | | | | |
| **Total** | **{{hrs}}** | | | **{{days}}** | **{{ratio}}** | |

### Hotspots (white-space ratio > 0.80)
1. **{{step/handoff}}** -- {{ratio}}, caused by {{root cause}}
2. **{{step/handoff}}** -- {{ratio}}, caused by {{root cause}}
```

### Step 4: Catalog handoff friction

For each hotspot, diagnose the root cause and classify the intervention type using [`reference/interventions.md`](reference/interventions.md): make visible, add trigger, set SLA, eliminate handoff, parallelize, pre-populate, standardize, or batch-break.

### Step 5: Produce the analysis

Assemble [`reference/output-template.md`](reference/output-template.md): the summary (elapsed, active, ratio, handoffs, hotspot count), the headline, the heat map, the handoff friction catalog, prioritized interventions, and "What we're NOT changing".

## Output contract

- [ ] The white-space ratio is the first thing stakeholders see, in the summary and the headline.
- [ ] The math is shown: elapsed and active effort in the same units, and the ratio worked out.
- [ ] Every handoff names its actors by role ("Site Navigator hands off to Budget Analyst via email"), never "work is passed along", and never by personal name.
- [ ] Every hotspot (ratio > 0.80) has a root cause, an intervention type, estimated time savings and feasibility.
- [ ] Interventions are ranked, each with a target step, savings, feasibility and dependencies.
- [ ] "What we're NOT changing" lists the legitimate white space (regulatory requirements, necessary review periods, appropriate approval gates).
- [ ] Assumptions are flagged `[ASSUMPTION: ...]` and judgment calls `[REVIEW: ...]`.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Ruled out

- Never bury the ratio behind vague language. "20 hours of work across 167 days" lands harder than "significant delays."
- Never treat every queue as broken. Distinguish fixable white space (process problems) from legitimate white space (regulatory review periods, necessary cooling-off times).
- Never skip "What we're NOT changing"; it shows you understand constraints, not just inefficiencies.
- Never optimize the work itself when the time is in the waiting.

## Not covered

- Mapping a clinical trial startup pipeline end to end: use `/trial-startup-map`.
- Mapping current and future state workflows qualitatively: use `/current-vs-future-state`.
- Turning a value stream mapping engagement into a case-study visual: use `/value-stream-story`.

## Origin

This pattern has turned up in several unrelated fields. The pattern is always the same: the work itself is fast, but the spaces between the work are where time disappears. This skill makes those spaces visible and quantifiable so teams stop optimizing the work (which is already fast) and start optimizing the waiting (which is where the time actually goes).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
