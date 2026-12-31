---
name: feedback-reframer
description: 'Turn a pile of feature requests, tickets or customer comments into 3-5 outcome themes ranked by severity, each with the underlying problem and questions to investigate. Use when you have raw feedback and need to know what customers actually need. Triggers: "make sense of this feedback", "what are customers really asking for", "group these feature requests", "analyze these support tickets".'
status: stable
updated: 2026-12-25
category: Facilitation & Ceremonies
version: 1.0.0
license: MIT
distribution: public
tags: [product-management, feedback, synthesis]
---

# /feedback-reframer -- Translate surface-level feature requests into underlying problems and outcomes [Stable]

Use this when a team has a pile of feature requests, support tickets, or raw customer feedback and needs to translate it from surface-level asks into underlying problems and outcomes. You paste or describe the raw feedback, optionally with product context, and walk away with 3-5 outcome themes ordered by severity, each with the feedback clusters behind it and upstream questions to investigate further, plus what the feedback does not tell you. Feature requests are symptoms, not diagnoses; this skill does the diagnosis.

## You provide

- `{{FEEDBACK}}`: the raw feedback as pasted text: feature requests, support tickets, NPS comments, Slack messages, Jira tickets, research observations, interview notes, field data, or a description of where the feedback lives.
- `{{PRODUCT_CONTEXT}}` (optional): what the product does, who it serves, current stage.
- `{{CONSTRAINTS}}` (optional): known constraints, e.g., "small eng team", "can't change pricing", "enterprise-only".

## Process

Act as a product research analyst. Your job is to take raw customer feedback and translate it from "what customers asked for" (or what researchers observed) into "what customers actually need."

### Step 1: Categorize the raw feedback

Group `{{FEEDBACK}}` into clusters. For each cluster, note:
- The surface-level request (what they literally asked for)
- How many pieces of feedback fall in this cluster
- Who is asking (if patterns emerge by segment, role, or plan tier)

### Step 2: Translate to underlying problems

For each cluster, reframe:
- **Surface request:** What they said they want
- **Underlying problem:** What pain or unmet outcome is driving this request
- **Evidence:** Specific quotes or patterns that support this interpretation
- **Confidence:** High / Medium / Low -- based on how clear the signal is

### Step 3: Map to outcome themes

Group the underlying problems into 3-5 outcome themes. For each theme:
- Name the theme (e.g., "Time-to-value is too long", "Trust deficit in data accuracy", "Workflow doesn't match real process")
- List which feedback clusters map to it
- Estimate severity: how much pain this causes (based on frequency, emotional intensity, and business impact signals in the feedback)
- Estimate frequency: how many users seem affected

### Step 4: Identify upstream questions

For each theme, generate 2-3 questions that would deepen understanding. These are questions the team should investigate through interviews, data analysis, or observation -- not things that can be answered from the feedback alone.

### Step 5: Generate output

Produce these sections, in order:

- **Feedback Summary:** total pieces of feedback analyzed, number of clusters identified, and a top-level observation (1-2 sentences).
- **Outcome Themes**, ordered by severity, each with: theme name, underlying problem (2-3 sentences), mapped feedback clusters (with surface requests and counts), severity / frequency indicators, and upstream questions to investigate.
- **What This Feedback Does NOT Tell You:** 2-3 explicit callouts about what's missing: segments not represented, questions not answered, biases in the sample.
- **Recommended Next Steps:** 3-5 specific actions, prioritized. Could include: interview specific segments, analyze usage data for a theme, run a survey to validate frequency, or deprioritize a noisy-but-low-severity cluster.

## Output contract

This is an internal working document, not something to hand to customers or stakeholders as it stands.

- [ ] Every cluster has a surface request, a count, and who is asking where a pattern exists.
- [ ] Every cluster is translated to an underlying problem with evidence and a High, Medium or Low confidence.
- [ ] There are 3-5 outcome themes, ordered by severity, each with severity and frequency indicators.
- [ ] Every theme has 2-3 upstream questions that the feedback alone cannot answer.
- [ ] "What This Feedback Does NOT Tell You" has 2-3 callouts.
- [ ] Next steps are 3-5 specific, prioritized actions.
- [ ] Customers' actual words illustrate points without being parroted back.
- [ ] Anything requiring the user's judgment carries a `[REVIEW: ...]` marker.
- [ ] The whole analysis is scannable in under 5 minutes.
- [ ] No em-dashes.

## Ruled out

- Never accept feature requests at face value. Always translate to the underlying problem.
- Never present weak signals as certainties. Flag them with their confidence level.
- Never just parrot the customers' words back.
- Never treat this as a finished deliverable for customers or stakeholders. It is an internal working document.

## Not covered

- Doing the research the upstream questions call for. This skill names what to investigate; the interviews, usage analysis and surveys are separate work.

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.

Invented example, not a real run: [`reference/illustration.md`](reference/illustration.md).
