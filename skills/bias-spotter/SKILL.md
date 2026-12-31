---
name: bias-spotter
description: 'Name the cognitive biases likely shaping a product decision, ranked by risk, with debiasing questions, alternative framings and process changes. Use when you are about to commit to a decision, prioritization or recommendation and want it stress-tested first. Triggers: "check this decision for bias", "are we fooling ourselves", "stress-test this decision", "play devil''s advocate".'
status: stable
updated: 2026-12-25
category: Assessment & Diagnostics
version: 1.0.0
license: MIT
distribution: public
tags: [facilitation, cognitive-bias, decision-making]
---

# /bias-spotter -- Surface cognitive biases in product decisions and prioritization [Stable]

Use this when you're reviewing a product decision, prioritization, or recommendation and want to surface cognitive biases that might be influencing it, often invisibly. You walk away with the likely biases ranked by risk, debiasing questions for each, alternative framings and process changes. The goal is not to declare decisions wrong, but to ensure they're being made with eyes open.

> **Related skills:** Feeds [`/pre-mortem`](https://k8mak.com/skills/pre-mortem/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for a structured pre-mortem after surfacing biases. Use [`/prioritize-backlog`](https://k8mak.com/skills/prioritize-backlog/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for evaluating the decision's scope and priority.

## You provide

- `{{decision}}`: the decision, recommendation, or prioritization being evaluated, stated as plainly as the team would state it.
- `{{context}}` (optional): who made it, what data it's based on, org dynamics.
- `{{rationale}}` (optional): why they think this is the right call, in their words.

## Process

### Step 1: Identify likely biases

Act as a cognitive bias analyst. Analyze `{{decision}}` for signs of these common product biases (and any others relevant):

- **Confirmation bias**: seeking or weighting data that supports the existing belief. Especially common when AI is used to tally feature requests that confirm a hypothesis.
- **Authority bias**: deferring to the highest-ranking person's opinion instead of the best evidence. Common in roadmap discussions.
- **Survivorship bias**: only looking at successful examples (customers who stayed, features that worked) and ignoring the ones that didn't.
- **Anchoring bias**: over-weighting the first piece of information encountered (e.g., a competitor's pricing, the first customer complaint).
- **Sunk cost fallacy**: continuing investment because of prior investment, not future value.
- **Bandwagon effect**: "Everyone is doing AI features, so we should too."
- **Availability bias**: over-weighting recent or vivid examples over base rates.
- **Status quo bias**: defaulting to "how we've always done it" because change feels risky.
- **Optimism bias**: underestimating time, cost, or risk.
- **IKEA effect**: overvaluing something because the team built it themselves.
- **Satisficing bias**: interview participants (and team members) give the easiest acceptable answer rather than their truest one. In user research, smooth generic answers are often satisficing. In team decisions, the first acceptable option ends deliberation prematurely. Counter: probe for specific examples, ask "walk me through the last time that happened."
- **Product harm blindness**: the team's enthusiasm for a feature prevents them from seeing who it could hurt. Expand beyond cognitive biases to include product-level discrimination: does this decision create or amplify bias for specific user groups? Counter: explicitly ask "who cannot use this?" and "who is disproportionately affected?"

For each identified bias: name it, explain how it might be operating in this specific decision, and rate the risk High, Medium or Low.

### Step 2: Generate debiasing questions

For each identified bias, provide 1-2 specific questions that would challenge it. These should be questions the decision-maker can ask themselves or that a colleague or coach can pose.

### Step 3: Offer alternative framings

Provide 2-3 alternative ways to look at the same decision. For each: the alternative framing, what it would change about the conclusion, and what evidence would support or refute it.

### Step 4: Generate output

Assemble the analysis in this order:

1. **Decision Under Review**: one sentence restating the decision.
2. **Identified Biases**, ordered by risk: bias name (Risk: High/Medium/Low), how it might be operating here, debiasing questions.
3. **Alternative Framings**: 2-3 alternative ways to evaluate this decision.
4. **Process Suggestions**: 2-3 process changes that would reduce bias in this type of decision going forward (e.g., "require a pre-mortem before committing", "assign a designated dissenter", "separate data collection from interpretation").
5. **Caveat**: a brief note acknowledging that identifying biases doesn't mean the decision is wrong; it means it should be stress-tested.

For a structured pre-mortem after surfacing biases, hand on to [`/pre-mortem`](https://k8mak.com/skills/pre-mortem/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

## Output contract

This is a working document for the people making the decision, or for whoever is coaching them.

- [ ] The output has all five sections in order: Decision Under Review, Identified Biases, Alternative Framings, Process Suggestions, Caveat.
- [ ] Every identified bias has a name, a risk rating (High, Medium or Low), how it operates in this specific decision, and 1-2 debiasing questions.
- [ ] Biases are ordered by risk.
- [ ] Every bias explanation names a specific element of the decision, not a generic definition.
- [ ] There are 2-3 alternative framings, each saying what it would change and what evidence would support or refute it.
- [ ] There are 2-3 process suggestions.
- [ ] If the decision looks sound, the output says so.
- [ ] Anything requiring the user's judgment carries a `[REVIEW: ...]` marker.
- [ ] The whole analysis is scannable in under 3 minutes, with no em-dashes.

## Ruled out

- Never declare a decision wrong. Surface the biases and let the decision-maker reconsider.
- Never write a vague bias. "You might have confirmation bias" is useless. "The feature request tally is only showing what existing users want, not what non-users need" is useful.
- Never assume every decision is biased. If the decision looks sound, say so.

## Not covered

- Running a structured pre-mortem on the decision: use [`/pre-mortem`](https://k8mak.com/skills/pre-mortem/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Evaluating the decision's scope and priority against the rest of the backlog: use [`/prioritize-backlog`](https://k8mak.com/skills/prioritize-backlog/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

## Examples

**Evidence:** Run once (2026-03-19). Limit: one run, checked by its author; its record was not kept.

- **A real prioritization decision (2026-03-19):** the skill was test-driven against real project data, a decision to prioritize one feature set over expansion. The recorded verdict: every bias referenced specific elements of the decision, the alternative framings were genuinely different lenses, and no changes were needed. The organisation is left out on purpose.

Invented example, not a real run: [`reference/worked-illustration.md`](reference/worked-illustration.md).
