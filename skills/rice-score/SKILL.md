---
name: rice-score
description: 'Rank features, initiatives or backlog items with RICE (Reach, Impact, Confidence, Effort) in a table that shows the math and the reason behind every score. Use when items compete for one roadmap and stakeholders need to see how the order was reached. Triggers: "RICE score", "prioritize features", "rank the backlog", "which feature first".'
status: stable
updated: 2026-12-25
category: Product Management
version: 1.0.0
license: MIT
distribution: public
tags: [prioritization, product-management, frameworks]
---

# /rice-score -- Prioritize features using RICE scoring [Stable]

Use this when you need to prioritize a set of features, initiatives or backlog items using the RICE framework (Reach, Impact, Confidence, Effort). You walk away with a ranked priority table with transparent scoring, a rationale for every score, and recommendations on what to do first, what needs more data and what to cut. It is not a substitute for knowing the problem: if the team cannot say what it is solving, for whom, and how success is measured, the skill stops at the gate in Step 1.

> **Related skills:** Feeds [`/backlog-refine`](https://k8mak.com/skills/backlog-refine/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills), which shapes the top-priority items into stories, and [`/story-write`](https://k8mak.com/skills/story-write/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for the features that score highest. Follow with [`/pre-mortem`](https://k8mak.com/skills/pre-mortem/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) on the plan that emerges. Uses personas from [`/persona-create`](https://k8mak.com/skills/persona-create/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) when they exist.

**Related resources:** [`rice-scoresheet.md`](reference/rice-scoresheet.md), the scoring guide and the formula, and [`rice-scoresheet.csv`](reference/rice-scoresheet.csv), a scoresheet with two filled-in example rows. The CSV holds typed-in values, not a live formula: the guide gives the formula to enter once the file is open in a spreadsheet.

**Framework attribution:** RICE scoring was popularized by [Intercom](https://www.intercom.com/blog/rice-simple-prioritization-for-product-managers/) as a lightweight prioritization method for product teams. The Impact and Confidence scales in Step 4 are the ones in that post.

## You provide

- `{{feature_list}}`: the features, initiatives or backlog items to prioritize, with names and brief descriptions. Any format works: tracker exports, bullet points, spreadsheet data.
- `{{time_horizon}}`: the period you are scoring for (this quarter, next 6 months).
- `{{user_base}}`: total active users, user segments or customer count. Reach estimates depend on it.
- `{{team_capacity}}`: team size and available engineering time. Effort estimates depend on it.
- `{{existing_data}}` (optional): usage metrics, research findings or stakeholder input that should inform scoring.
- `{{personas}}` (optional): the user personas each feature serves, or a brief description of the key user types.

If the team cannot answer the three gate questions in Step 1, stop there. A missing estimate is scored at low Confidence (50%) and named under "Needs more data", never filled with a confident guess.

## Process

### Step 1: Pre-prioritization gate

Before scoring anything, confirm the team can answer three foundational questions:

1. **What problem are we solving?** If the team cannot articulate the problem, they are not ready to prioritize solutions.
2. **Who are we solving it for?** A ranked list without a named audience is just opinions.
3. **How are we measuring success?** Without a success metric, RICE scores are theater: precise numbers disconnected from outcomes.

If the team cannot answer all three, stop. Prioritization is premature. Help them articulate these first; this is the context that makes scoring meaningful, not busy work that precedes it.

If the team presents an unranked bullet list and says "these are all important," push back. Unordered lists are a symptom of avoiding hard prioritization decisions. Any first stab at ranking is better than no ranking: treat prioritization like brainstorming, not legislation.

### Step 2: Gather inputs

Ask for anything in **You provide** that is missing. The user can paste items in any format.

### Step 3: Identify which personas are affected

Before scoring, prompt the user:

> **Persona check:** Which user persona(s) does each feature serve? If you have defined personas (e.g., from [`/persona-create`](https://k8mak.com/skills/persona-create/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills)), name them. If not, describe the key user types briefly: their role, goals, and what makes them distinct.
>
> Which persona is currently most underserved? Features that serve underserved personas may deserve higher Impact scores.

This grounds your Reach and Impact estimates in real user segments rather than abstract numbers.

### Step 4: Score each feature

For each feature, assign scores across the four RICE dimensions:

| Dimension | What it measures | How to score |
|---|---|---|
| **Reach** | How many users will this affect per quarter? | Estimate a number (e.g., 500 users/quarter). Use data when available; estimate conservatively when not. |
| **Impact** | How much will this move the needle per user? | Use the standard scale: 3 = massive, 2 = high, 1 = medium, 0.5 = low, 0.25 = minimal |
| **Confidence** | How sure are you about these estimates? | Percentage, three levels only: 100% = high confidence, 80% = medium, 50% = low |
| **Effort** | How many person-months will this take? | Estimate in person-months. Include design, engineering, and QA. |

The same three Confidence levels (100, 80 and 50%) are in [`reference/rice-scoresheet.md`](reference/rice-scoresheet.md). They are Intercom's: its post says "100% is 'high confidence', 80% is 'medium', 50% is 'low'. Anything below that is 'total moonshot'" ([Intercom, RICE prioritization post, 2018](https://www.intercom.com/blog/rice-simple-prioritization-for-product-managers/)). If the honest answer is below 50%, the item is a moonshot: do not type a lower number to make it fit. Leave it out of the ranked table and list it under "Needs more data" with what would raise it to 50%.

**RICE Score** = (Reach x Impact x Confidence) / Effort. Show the calculation for every feature.

When estimating **Reach**, consider which persona segments are affected: a feature that reaches 500 power users may score differently than one reaching 500 casual visitors. When estimating **Impact**, weight features that serve underserved or strategically important personas higher.

### Step 5: Generate the priority table

Fill in [`reference/rice-output-template.md`](reference/rice-output-template.md): the header (date, time horizon, team capacity), the ranked priority table, scoring notes for every feature with notable assumptions or low Confidence, and four recommendations (top priority, quick wins, needs more data, candidates for cutting).

### Step 6: Review and adjust

Ask the user:
- Do the Reach estimates feel right? This is the most commonly mis-estimated dimension.
- Any features where Impact should be higher or lower based on strategic context?
- Any Confidence scores that should change based on data you have that I don't?
- Want me to run sensitivity analysis: what happens if we adjust the most uncertain scores?

Adjust scores based on feedback and regenerate the table. Present the analysis as formatted text in the conversation, for the user to share with stakeholders or paste into their planning tool.

## Output contract

- [ ] The three gate questions (problem, audience, success metric) were answered before any score was given.
- [ ] Every ranked feature has Reach, Impact, Confidence, Effort and a RICE score, with the calculation shown.
- [ ] Impact uses only 3, 2, 1, 0.5 or 0.25, and Confidence uses only 100%, 80% or 50%.
- [ ] Reach uses one unit across all features, and Effort uses one unit (person-weeks or person-months, not both).
- [ ] Scores are rounded to whole numbers.
- [ ] Every Reach and Impact estimate has a visible rationale ("500 users/quarter based on current signup rate", not "500").
- [ ] Every feature at 50% Confidence, and every moonshot (below 50%, left unranked), is called out under "Needs more data", with what would raise it.
- [ ] Dependencies between features are noted, not scored as independent items.
- [ ] The recommendations name a top priority, quick wins, needs more data and candidates for cutting, and say where strategic context may override the rank.
- [ ] Prose is plain and direct, with no em-dashes.

## Writing guidelines

- **Don't fake precision.** RICE scores are relative, not absolute. Round to whole numbers. The ranking matters more than the exact score.
- **Note assumptions explicitly.** Every Reach and Impact estimate should have a visible rationale.
- **Flag low-confidence items.** 50% is the floor of the scale and already means limited data. Anything the team trusts less than that is a moonshot: gather more data before it gets a rank.
- **Separate score from strategy.** RICE gives you a data-informed starting point, not the final answer. Strategic context, dependencies, and team expertise may override the ranking. Say so when relevant.
- **Use consistent units.** Reach uses the same unit across all features (users/quarter, customers/month). Effort uses the same unit.

## Ruled out

- Never score before the team can say what problem it is solving, for whom, and how success is measured. Stop and help them answer first.
- Never accept an unranked "these are all important" list. Push back and get a first ranking.
- Never fake precision: no decimal scores, and no presenting the score as the final answer.
- Never score a prerequisite independently. If Feature B depends on Feature A, note the dependency instead.
- Never mix units: not users/quarter for one feature and customers/month for another, not person-weeks beside person-months.

## Not covered

- Shaping the top items into well-formed stories: use [`/backlog-refine`](https://k8mak.com/skills/backlog-refine/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Writing the stories: use [`/story-write`](https://k8mak.com/skills/story-write/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Stress-testing the resulting plan: use [`/pre-mortem`](https://k8mak.com/skills/pre-mortem/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- A quick two-axis sort instead of a formula: use [`/2x2-prioritize`](../2x2-prioritize/SKILL.md).
- Sorting scope into must, should, could and won't: use [`/moscow`](../moscow/SKILL.md).

## Examples

**Evidence:** Run more than once (nine of the author's own products, March to June 2026). Limit: no outside reader, and the skill was rewritten in December 2026, after these runs.

**From a real roadmap, not a run of this skill**. A product leader used RICE to rank 8 competing features. The top item scored 1400 (Reach 3500, Impact 4, Confidence 40%, Effort 4) because its audience was nearly the whole customer base. A data-accuracy bug fix ranked second (666): Confidence 60%, Effort 1. The team's numbers sit outside this skill's scales in two places, and the example keeps them as the team wrote them: Impact 4 is above the top of the 3-point scale, and Confidence 40% and 60% are not on the 100/80/50 scale (60% falls between low and medium, and 40% would be a moonshot here). The PM documented every assumption in footnotes that explained each proxy, for example public headcount as a proxy for internal user reach.
