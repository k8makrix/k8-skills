---
name: 2x2-prioritize
description: 'Sort features, tasks or ideas onto a 2x2 matrix on the axis pair you pick (impact and effort, impact and feasibility, importance and urgency, or others), with a reason for each placement, an action order and a kill list. Use when there is more to do than capacity and the team needs a visual way to choose. Triggers: "2x2 matrix", "effort vs impact", "quick wins", "big bets", "Eisenhower matrix".'
status: stable
updated: 2026-12-25
category: Product Management
version: 1.0.0
license: MIT
distribution: public
tags: [prioritization, product-management, frameworks]
---

# /2x2-prioritize -- Prioritize items on a 2x2 matrix [Stable]

Use this when you have a set of features, initiatives, tasks, or ideas that need prioritization and want a visual 2x2 matrix framework. You pick the axis pair at the start: Impact / Effort, Impact / Feasibility, Importance / Urgency, Pain / Frequency, Value / Confidence, or your own. You walk away with a scored table, a categorized placement with rationale for every item, and a recommended action sequence with what to kill. A 2x2 is a conversation tool: the value is in the discussion, not just the diagram.

> **Related resources:** [`2x2-prioritization-guide.md`](reference/2x2-prioritization-guide.md): a 4-step Quick Start Guide for running a 2x2 prioritization exercise (standalone, printable).
>
> **Related skills:** Use [`/rice-score`](../rice-score/SKILL.md) instead for quantitative RICE scoring, or [`/moscow`](../moscow/SKILL.md) for a MoSCoW categorization (Must/Should/Could/Won't). Feeds [`/now-next-later-roadmap`](https://k8mak.com/skills/now-next-later-roadmap/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills), which turns the result into a stakeholder-ready roadmap, and [`/experiment-design`](https://k8mak.com/skills/experiment-design/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for items flagged as uncertain bets. Builds on personas from [`/persona-create`](https://k8mak.com/skills/persona-create/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

## You provide

- `{{items}}`: the features, initiatives, stories or ideas, each with a brief description and any known context (size estimate, user demand, strategic alignment).
- `{{axes}}`: one axis pair, picked from this list. The first-named consideration always goes on the vertical axis.
  - **Impact / Effort** (default; features and initiatives): vertical is expected impact on users or the business, horizontal is effort or cost to deliver, low on the left.
  - **Impact / Feasibility** (the same decision, read as "how ready are we?"): vertical is impact, horizontal is how easy it is to start and build, low on the left.
  - **Importance / Urgency** (Eisenhower; competing tasks and requests): vertical is importance to long-term goals, horizontal is time sensitivity.
  - **Pain / Frequency** (bug triage, UX problems): vertical is how painful the problem is, horizontal is how often users hit it.
  - **Value / Confidence** (uncertain ideas and bets): vertical is expected value if it works, horizontal is how confident you are in the idea.
  - **Custom**: your own two axes and what high and low mean for each. Whichever you name first goes vertical.

  **Effort and Feasibility are the same axis read in opposite directions:** high feasibility means low effort. So Quick Wins sit on the left of an Impact / Effort board and on the right of an Impact / Feasibility board. The four corners mean the same thing on both; only the side changes. Pick the wording the team already uses.
- `{{decision_context}}`: what decision this informs: next sprint, quarterly roadmap, resource allocation, feature cuts.
- `{{constraints}}` (optional): fixed commitments, deadlines, dependencies or capacity limits.
- `{{personas}}` (optional): the user personas each item serves, for example from [`/persona-create`](https://k8mak.com/skills/persona-create/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills). Without them, describe the key user types briefly.

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing. If no axis pair was named, show the list under `{{axes}}` and ask the person to pick one before any scoring; say that Impact / Effort is the default.

### Step 2: Identify which personas are affected

The same 4-step method, for running the exercise with a team, is in [`reference/2x2-prioritization-guide.md`](reference/2x2-prioritization-guide.md).

Before prioritizing, prompt the user:

> **Persona check:** Which user persona(s) does each item serve? If you have defined personas (e.g., from [`/persona-create`](https://k8mak.com/skills/persona-create/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills)), name them. If not, describe the key user types briefly.
>
> This grounds your prioritization in real user impact and prevents the matrix from reflecting only internal priorities.

### Step 3: Score each item

For each item, assess placement on both axes using a 3-point scale (High / Medium / Low), and present the reasoning in the item scoring table in [`reference/2x2-output-template.md`](reference/2x2-output-template.md): item, both axis scores with a brief rationale, quadrant and persona(s) served.

**Medium is not a quadrant.** A 2x2 has no middle, so place every Medium on the side it leans toward, mark the item with `*` as borderline, and say what would move it across. If more than half the items are borderline, the axes are not separating them: compare items in pairs, or pick different axes.

**Effort or Feasibility:** score whichever one the person picked and do not mix them. An item with High effort has Low feasibility, so on an Impact / Effort board the easy items sit on the left and on an Impact / Feasibility board they sit on the right. The quadrant names mean the same thing on both.

### Step 4: Generate the 2x2 matrix

Produce the matrix with quadrant labels and item placement, using the layout in [`reference/2x2-output-template.md`](reference/2x2-output-template.md). For Impact / Effort, the default, the quadrants are **Quick Wins** (high impact, low effort: do first), **Big Bets** (high impact, high effort: plan and invest), **Fill-Ins** (low impact, low effort: do if capacity allows) and **Money Pit** (low impact, high effort: kill). Impact / Feasibility uses the same four names with the sides swapped: Quick Wins are high impact and high feasibility, on the right. Give a 1-line rationale for every placement.

**The weak corner: kill it.** An item that lands low on both counts (Money Pit, Eliminate, Skip, on ice) comes off the backlog. Do not defer it and do not revisit it next quarter. Defer applies in one case only: a named condition with a date would move the item out of the corner (a dependency that resolves, a sign-off, a cost that drops). Then write the condition and the revisit date next to the item, and kill it if the date passes with nothing changed. The kill decision is what makes the other choices possible, so name every killed item and get the team to agree out loud.

For the other pairs, adjust the quadrant labels:
- **Importance / Urgency:** Do Now (important and urgent), Schedule (important, not urgent), Delegate (urgent, not important), Eliminate (neither).
- **Value / Confidence:** Proven Wins (high value, high confidence), High-Value Bets (high value, low confidence: test before committing), Safe Bets (low value, high confidence), Skip (neither).
- **Pain / Frequency:** use the neutral corner names **do first** (painful and frequent), **explore/plan** (painful, rare), **do next** (mild, frequent) and **on ice** (mild and rare), because value names like "Quick Win" read wrong on this board. On ice is a no, not a later.
- **Custom:** user-defined labels. Say which corner is the weak one.

### Step 5: Recommend an action sequence

Based on the matrix, produce a prioritized action list with the template in [`reference/2x2-output-template.md`](reference/2x2-output-template.md): a numbered recommended sequence with each item's quadrant and why it goes in that order (e.g., "Quick win that unblocks 2 downstream items."), the items killed and why, any item deferred with its condition and revisit date, and uncertainty flags naming the unknown factor and the investigation or experiment to run before committing.

### Step 6: Review and validate

Ask the user:
- Do the axis scores feel right? Any items you'd move?
- Does the action sequence match your capacity and timeline?
- Are there dependencies between items that change the order?
- Any items where the team would disagree on placement?

Adjust as needed. Present the scored table, 2x2 matrix and action sequence as formatted text in the conversation; the user copies the matrix into their planning documentation or shares it in team discussions.

## Output contract

- [ ] The header names the date, the axis pair the person picked and the decision context.
- [ ] Every item has a High, Medium or Low score on both axes with a brief rationale, a quadrant and the persona(s) it serves.
- [ ] No item sits in a middle: every Medium is placed on the side it leans toward, marked `*`, with what would move it across.
- [ ] If more than half the items are borderline, the output says the axes are not separating them and proposes pairwise comparison or different axes.
- [ ] The matrix uses named quadrants, and every placement has a 1-line rationale.
- [ ] The action sequence is short, with killed items and uncertainty flags listed separately. Every weak-corner item is named as killed, or deferred with a named condition and a revisit date.
- [ ] Estimates are labeled as estimates; cited evidence is named.
- [ ] No em-dashes.

## Writing guidelines

- **Score with evidence, not gut feel.** If you can cite user demand, data, or a technical assessment, do so. If you're estimating, say so.
- **Name the quadrants clearly.** On an Impact board, the default labels (Quick Wins, Big Bets, Fill-Ins, Money Pit) are more memorable than abstract terms.
- **Include rationale for every placement.** A matrix without reasoning is a random scatter plot.
- **Flag uncertainty explicitly.** If an item could be in two quadrants depending on unknowns, say so and recommend how to resolve it.
- **Keep the action sequence short.** The point is focus. If everything is priority 1, nothing is.
- **Persona grounding prevents internal bias.** Without persona tags, teams prioritize what's visible internally rather than what users need.

## Ruled out

- Never treat Medium as a quadrant; a 2x2 has no middle.
- Never place an item without a rationale.
- Never present an estimate as evidence; say when you are estimating.
- Never make everything priority 1.
- Never park a weak-corner item as "later" with no condition and no date. Kill it.
- Never prioritize without the persona check; the matrix would reflect only internal priorities.

## Not covered

- Quantitative scoring: use [`/rice-score`](../rice-score/SKILL.md).
- Must, Should, Could, Won't categories: use [`/moscow`](../moscow/SKILL.md).
- Ongoing backlog health and ordering: use [`/backlog-refine`](https://k8mak.com/skills/backlog-refine/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- A stakeholder-ready roadmap from the result: use [`/now-next-later-roadmap`](https://k8mak.com/skills/now-next-later-roadmap/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Validating an uncertain bet: use [`/experiment-design`](https://k8mak.com/skills/experiment-design/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
