---
name: data-narrative-builder
description: >-
  Turn raw metrics (dashboards, OKR scores, velocity, adoption, survey results)
  into a decision-ready narrative with a headline, evidence, trend and
  recommendation. Use when leaders need to make a decision from data, not read
  a chart. Triggers: "turn this data into a story", "data narrative", "what do
  these numbers mean", "metrics for leadership", "data storytelling".
status: stable
updated: 2026-12-24
category: Content & Communication
version: 1.0.0
license: MIT
distribution: public
tags: [data, storytelling, communication]
---

# /data-narrative-builder -- Transform raw metrics into a decision-ready narrative [Stable]

Use this when you have data (dashboards, OKR scores, velocity charts, adoption metrics, survey results) and you need to turn it into a story that helps leaders make decisions. You walk away with a narrative, not a chart: here's what the numbers mean, here's the trend that matters, and here's what to do about it.

> **Related skills:** Pairs with [`/metrics-dashboard`](https://k8mak.com/skills/metrics-dashboard/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for dashboard design. Feeds `/exec-briefing` for leadership communication. Uses [`/objective-kr-coach`](https://k8mak.com/skills/objective-kr-coach/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) (cascade mode) when the metrics connect to enterprise OKRs.

## You provide

- `{{data}}`: raw numbers, dashboard screenshots, spreadsheet exports, OKR scores, survey results or any quantitative input.
- `{{audience}}`: who will read this (executive sponsor, product leadership team, board, the team itself).
- `{{decision_context}}`: the decision the data must inform ("Should we continue investing in this initiative?", "Where should we allocate next quarter's capacity?", "Is this team healthy?").
- `{{comparison_frame}}`: what the data is compared against (previous quarter, target, industry benchmark, baseline from before the change).
- `{{known_context}}` (optional): anything that explains anomalies ("We lost two engineers in week 3", "Q2 had a company-wide freeze").

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing: the data, audience, decision context, comparison frame and known context.

### Step 2: Find the signal

Before writing, identify the narrative arc. Every dataset tells one of these stories:

| Story type | Signal | Example |
|-----------|--------|---------|
| **Momentum** | Metric is trending in the desired direction | "Adoption grew 15% month-over-month for 3 consecutive months" |
| **Stall** | Metric was improving but has plateaued | "Velocity improved through Q1 but has been flat for 6 weeks" |
| **Regression** | Metric is moving in the wrong direction | "Customer satisfaction dropped 12 points since the redesign" |
| **Divergence** | Two related metrics are moving in opposite directions | "We're shipping more features but NPS is declining" |
| **Threshold** | Metric has crossed a meaningful boundary | "Churn exceeded 5% for the first time in 18 months" |
| **Correlation** | Two metrics are moving together, which suggests a link worth testing, not a cause | "Teams that adopted the new process show 2x the velocity of teams that didn't" |

Identify which story type fits the data. If multiple types are present, lead with the one most relevant to the decision context.

### Step 3: Build the narrative

Fill the narrative in [`reference/narrative-template.md`](reference/narrative-template.md), leading with the headline, not the methodology: a title that is a sentence, not a label; the headline (1-2 sentences, plain language, bad news said directly); the evidence (3-5 data points maximum, in the metric table); the context (within control vs. external, known factors, flagged unknowns); the trend (specific: "At current trajectory, we'll miss the Q3 target by [X]"); the implication for the decision; and the recommendation (1-3 specific actions, or the additional data that would resolve an ambiguous read).

### Step 4: Calibrate for the audience

Adjust the narrative based on who's reading:

| Audience | Adjust |
|----------|--------|
| **Executive / board** | Lead with business impact. One page maximum. Use currency, percentages, and time -- not points or abstract scores. |
| **Product leadership** | Include the "why" behind the trend. They need enough detail to act, not just to be aware. |
| **The team itself** | Be candid but constructive. They need to see themselves in the data without feeling blamed. |
| **External stakeholders (clients)** | Frame progress against commitments. Lead with what was delivered, then what's at risk. |

### Step 5: Add visual guidance (optional)

If the narrative will be presented alongside charts, recommend the visualization with the table in `reference/narrative-template.md` (line chart for trend, bar for comparison across groups, gauge or progress bar for current vs. target, histogram for distribution).

**Visualization rules:**
- Every chart needs a title that states the insight, not the metric. "Adoption is accelerating" not "Monthly adoption rate."
- Annotate inflection points. Don't make the reader guess why the line changed direction.
- Remove chart junk. No 3D effects, no unnecessary gridlines, no legends when there's only one series.

### Step 6: Review with the user

Present the narrative and ask:
- Does the headline match your read of the situation?
- Is there context I'm missing that would change the story?
- Is the recommendation actionable given your constraints?
- Is the tone appropriate for this audience?

## Output contract

Deliver the narrative as a standalone document that can be shared directly with the stated audience. Format depends on audience:

- **Executive:** Single page with headline, evidence table, and recommendation
- **Leadership team:** Full narrative with all sections
- **Team:** Conversational format, suitable for reading aloud in a retro or standup

Before handing it over, check:

- [ ] The title is a sentence that states the finding, not a label.
- [ ] The headline comes first, in 1-2 plain sentences; bad news is said directly.
- [ ] The evidence shows 3-5 data points, no more, each against `{{comparison_frame}}`.
- [ ] One story type from Step 2 leads; any others appear only as supporting context.
- [ ] The trend states a specific projection, and any calculated trend or projection shows its math.
- [ ] The recommendation has 1-3 specific actions, or names the data that would resolve an ambiguous read.
- [ ] What the data does not tell you is stated.
- [ ] Numbers replace weasel words ("12% below target", not "slightly below target").
- [ ] The format matches `{{audience}}` per Step 4 and the format list above.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Writing guidelines

- Lead with the story, not the data. "Revenue grew 18%" is data. "The pricing change is working: revenue grew 18% in the first full quarter" is a narrative.
- Be honest about what the data doesn't tell you. Overinterpreting weak signals erodes trust faster than admitting uncertainty.
- No weasel words. "Slightly below target" is hedging. "12% below target" is honest.
- Show the math. If you calculated a trend or projection, show how. Don't hide the methodology.
- One narrative per document. If the data tells multiple stories, pick the one that matters most for the decision and mention the others as supporting context.
- Use a client-facing voice: compressed, verb-forward, outcome-oriented.

## Ruled out

- Never lead with methodology; lead with the headline.
- Never show more than 5 data points in the evidence. More than that and you're presenting data, not telling a story.
- Never hedge with weasel words where a number exists.
- Never hide the methodology behind a trend or projection.
- Never overinterpret weak signals.
- Never put more than one narrative in a document.
- Never write a vague trend ("This could be a problem"); state the specific trajectory.

## Not covered

- Designing the dashboard the numbers come from: use [`/metrics-dashboard`](https://k8mak.com/skills/metrics-dashboard/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- The full leadership briefing around the narrative: use `/exec-briefing`.
- Connecting metrics to enterprise OKRs: use [`/objective-kr-coach`](https://k8mak.com/skills/objective-kr-coach/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) (cascade mode).
- Designing the chart itself in depth: use `/data-visualization-design`.

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
