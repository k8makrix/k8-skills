---
name: card-sort-plan
description: 'Plan a card sort from objectives to IA recommendations: sort type, card list, facilitation, analysis method and how results become a structure. Use when you need to learn how users group and label content before deciding navigation or taxonomy. Triggers: "card sort", "how should we organize the navigation", "taxonomy", "information architecture".'
status: stable
updated: 2026-12-25
category: UX Research
version: 1.0.0
license: MIT
distribution: public
tags: [ux-research, information-architecture, methodology]
---

# /card-sort-plan -- Plan a card sort from objectives to IA recommendations [Stable]

Use this when you need to understand how users organize, categorize, or label content, typically to inform information architecture, navigation design, or taxonomy decisions. You walk away with a complete plan: sort type selection, card list, facilitation approach, analysis method, and an IA recommendations framework. Card sorts answer "how do users think about this content?" For testing whether an existing IA works, use tree testing or usability testing instead.

> **Related skills:** Feeds into [`/information-architecture`](https://k8mak.com/skills/information-architecture/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for IA design decisions. Use [`/usability-test-plan`](../usability-test-plan/SKILL.md) to validate the resulting IA with real tasks. Pair with [`/research-readout`](https://k8mak.com/skills/research-readout/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for stakeholder presentation of findings.

## You provide

- `{{ia_challenge}}`: the information architecture problem you are solving (e.g., "Users can't find settings", "We're restructuring the help center", "New product area needs navigation").
- `{{content_inventory}}`: the content, features or items to organize, as a list or a pointer to an existing sitemap or feature list.
- `{{user_segments}}`: who should participate. Different roles may organize content differently, and that's valuable data.
- `{{current_ia}}` (optional): the structure that exists today and what's broken about it. This determines open or closed sort.
- `{{decisions}}`: the navigation, menu or taxonomy that will change based on results.
- `{{constraints}}`: remote or in person, moderated or unmoderated, budget, tools available (Optimal Workshop, UserZoom, Miro, physical cards).

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing.

### Step 2: Choose sort type

Fill the sort type selection block in [`reference/card-sort-plan-template.md`](reference/card-sort-plan-template.md): **open** (no existing IA; discover how users naturally group content; richer, harder to analyze), **closed** (existing categories; validate placement; faster, but won't reveal alternative mental models) or **hybrid** (proposed categories users may add to, merge or rename; moderate analysis effort). State the selected type and why it fits the research question.

### Step 3: Design the card list

Build the card list block in [`reference/card-sort-plan-template.md`](reference/card-sort-plan-template.md) (target 30-50 cards, which [NN/g recommends](https://www.nngroup.com/articles/card-sorting-definition/) to prevent fatigue; past 50, participants tend to dump cards into a large Miscellaneous group. Under 20 is too few for meaningful patterns, a rule of thumb rather than a measured floor), with a label, an optional description and a source for each card. Card list design rules:

- **Use user language, not product language.** "Change my password" not "Authentication settings." If unsure, test the labels.
- **Keep labels concise.** 2-5 words per card. Participants scan, they don't read essays.
- **Add descriptions only when labels are ambiguous.** Descriptions should clarify, not lead.
- **Include edge cases.** Add 3-5 items that don't fit neatly -- these reveal where your IA has gaps.
- **Exclude obvious outliers.** Don't include "Contact us" alongside 40 feature cards. Keep cards at the same conceptual level.
- **Randomize card order.** Never present cards in your proposed IA order -- it anchors participants.

For closed and hybrid sorts, also define the proposed categories and the rules: whether participants can create or rename categories (hybrid only), and whether a card can go into multiple categories (typically no).

### Step 4: Plan facilitation

Fill the facilitation approach block in [`reference/card-sort-plan-template.md`](reference/card-sort-plan-template.md): format, setting, tool (Optimal Workshop, UserZoom, Miro, Figma, physical index cards), participants (at least 15 for a qualitative open sort, where [Nielsen's analysis](https://www.nngroup.com/articles/card-sorting-how-many-users-to-test/) found 15 users reach a 0.90 correlation with final results; at least 30 for a closed sort or any sort you will report as percentages, per [NN/g's guidance for quantitative card sorts](https://www.nngroup.com/articles/card-sorting-definition/)), session length (moderated 30-45 min, unmoderated 15-25 min) and incentive. For moderated sessions, include the session guide: a 3-minute introduction worded per sort type, 20-30 minutes of sorting (let the participant work silently at first, prompt when they pause or struggle, note cards that take long to place and cards placed confidently), and 5-10 minutes of follow-up questions.

### Step 5: Define analysis method

Fill the analysis plan block in [`reference/card-sort-plan-template.md`](reference/card-sort-plan-template.md) for the chosen sort type:
- **Open:** standardize group labels, build a similarity matrix, generate a dendrogram and cut it at different levels, identify outlier cards.
- **Closed:** calculate placement rates (as a rule of thumb, not a published cut-off: 70%+ agreement is a strong signal, under 50% means the card or category needs work), identify mismatches, find confused pairs.
- **Hybrid:** analyze both dimensions, evaluate new categories participants created, look at category rename patterns.

Add the confidence assessment table that maps agreement levels to IA decisions.

### Step 6: Plan IA recommendations

Plan what the results become: a proposed category structure (from cluster analysis or validated placement), labeling recommendations in participant language, problem areas (low agreement, overlapping categories, content participants couldn't place), and next steps: tree test the proposed IA before building, A/B test navigation labels if two strong candidates emerged, and use [`/usability-test-plan`](../usability-test-plan/SKILL.md) to test the full IA with realistic tasks.

### Step 7: Review and validate

Ask the user:
- Are the card labels written in user language? (Test 5 labels with a non-expert.)
- Is the card count manageable? (30-50 is the target. Over 50 causes fatigue and a large Miscellaneous pile.)
- For closed sorts: are the proposed categories genuinely debatable? (If placement is obvious, the sort won't teach you anything.)
- Do you have enough participants for reliable analysis? (At least 15 for an open sort, at least 30 for a closed sort or anything reported as percentages.)
- What will you do with the results? (Card sorts inform IA, but the IA still needs validation through tree testing or usability testing.)

Present the card sort plan as formatted text in the conversation. The user adapts it to their tool of choice and shares it with the research team.

## Output contract

- [ ] The plan names one sort type with a rationale tied to the research question.
- [ ] The card list has 30-50 cards at the same conceptual level, in user language, 2-5 words each, with 3-5 edge cases.
- [ ] Descriptions appear only where a label is ambiguous, and they clarify without leading.
- [ ] Closed and hybrid plans define the categories and the rules for creating, renaming and multi-placing.
- [ ] Facilitation names format, setting, tool, participant count, session length and incentive.
- [ ] The analysis method matches the sort type and includes the confidence assessment.
- [ ] Next steps include validating the IA by tree testing or usability testing.
- [ ] No em-dashes.

## Card sort design rules

- **Card sorts reveal mental models, not usability.** They show how users think about content, not whether they can find it. Validate with tree testing or usability testing.
- **Open sorts discover. Closed sorts validate.** If you don't know how to organize the content, run an open sort first. If you have a proposal, validate with closed.
- **Card labels make or break the study.** If participants don't understand a card, their placement is noise. Pilot with 3-5 people before launching.
- **More participants = more reliable patterns.** Open sorts need at least 15. Closed sorts, read as percentages, need at least 30. Unmoderated remote sorts make larger samples feasible.
- **The dendrogram is a starting point, not an answer.** It shows what clusters naturally: you still need judgment about what makes a good IA.
- **Don't card sort what you can analytics.** If you have click data showing where users go, use that. Card sorts are for when you don't have behavioral data or are designing something new.

## Ruled out

- Never present cards in your proposed IA order; randomize it, because it anchors participants.
- Never use product language or internal jargon on cards ("Authentication settings"); use user language ("Change my password").
- Never mix obvious outliers like "Contact us" in with 40 feature cards.
- Never treat a card sort as a usability test; it reveals mental models, not findability.
- Never treat the dendrogram as the answer; it is a starting point for judgment.
- Never card sort what you can learn from analytics.

## Not covered

- Designing the IA from the results: use [`/information-architecture`](https://k8mak.com/skills/information-architecture/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Testing whether the IA works with real tasks: use [`/usability-test-plan`](../usability-test-plan/SKILL.md).
- Presenting findings to stakeholders: use [`/research-readout`](https://k8mak.com/skills/research-readout/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Recruiting the right participants: use [`/screener-design`](../screener-design/SKILL.md).

## Examples

**Evidence:** Not run with real people. Four plans were written for the author's own sites in October 2026, with simulated participants.
