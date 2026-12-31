---
name: deal-qualification-framework
description: >-
  Qualify a deal with MEDDPICC, BANT or a lightweight consulting framework,
  evidence-based scoring and a go/no-go recommendation. Use when a discovery
  call is done and you must decide on proposal work, or when triaging which
  pipeline deals deserve attention. Triggers: "deal qualification", "MEDDPICC", "BANT",
  "pipeline scoring", "go no-go", "sales qualification".
status: experimental
updated: 2026-12-25
category: Sales & Business Development
version: 1.0.0
license: MIT
distribution: public
tags: [sales, qualification, frameworks]
---

# /deal-qualification-framework -- Qualify a deal with structured scoring and go/no-go recommendation [Experimental]

Use this when you've completed a discovery call and need to decide whether to invest in proposal work, or when reviewing pipeline health to triage which deals deserve attention. You walk away with a qualification scorecard with evidence-based scoring and a clear go/no-go recommendation. The point is to prevent you from investing proposal time in deals that won't close.

> **Related skills:** Takes output from `/discovery-debrief` as primary input. Feeds recommendations into `/engagement-proposal` and `/prospect-pipeline-tracker`.

## You provide

- `{{DEBRIEF}}`: output from `/discovery-debrief`, or a pasted summary of the call. If no debrief is available, give: prospect name, what they need, who was on the call, budget signals, timeline signals and competition signals.
- `{{DEAL_SIZE}}` (optional): contract value, if known or estimated.
- `{{FRAMEWORK}}` (optional): MEDDPICC, BANT or Lightweight. If not specified, Step 2 auto-selects from deal complexity.

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing. The primary input is the output of `/discovery-debrief`. If the data is insufficient for a confident assessment, say so and recommend a follow-up conversation to fill the gaps before scoring.

### Step 2: Select the qualification framework

Choose based on deal complexity:

| Framework | When to use | Best for |
|-----------|------------|----------|
| **MEDDPICC** | Multi-stakeholder, long sales cycle, $100K+ deals | Enterprise consulting, multi-phase engagements |
| **BANT** | Single decision-maker, shorter cycle, clear budget, $50K-$100K deals | SMB, fixed-scope projects |
| **Lightweight** | Solo consulting, relationship-driven, referral-based | Typical for solo consultants |

If not specified, default to **Lightweight** for consulting engagements under $50K with a single decision-maker, and **BANT** for single-decision-maker deals from $50K to $100K. Use **MEDDPICC** for enterprise, multi-stakeholder or $100K+ deals. Record the framework in the output template in [`reference/scorecard.md`](reference/scorecard.md).

### Step 3: Score each dimension

Score every dimension of the chosen framework as **Green** (strong evidence), **Yellow** (partial evidence or mixed signals) or **Red** (no evidence or negative signals), using the dimension tables in [`reference/scorecard.md`](reference/scorecard.md). Cite specific evidence from the debrief for each score. If a dimension has no evidence, score it Red and flag the gap.

### Step 4: Generate the go/no-go recommendation

Based on the scorecard:

- **Go:** majority Green, no Red on Pain, Budget or Authority. Proceed to proposal.
- **Conditional Go:** a mix of Green and Yellow, or one Red in a dimension you can influence. Proceed with a specific de-risk action first.
- **No-Go:** multiple Reds, especially on Pain, Budget or Decision-maker access. Decline gracefully or pause.

For each recommendation, provide:
- **Deal score:** count of Green / Yellow / Red.
- **Confidence level:** High (clear signals), Medium (mixed signals) or Low (insufficient data).
- **Biggest risk:** the single dimension most likely to kill the deal.
- **De-risk action:** one specific action to improve the weakest dimension.
- **Expected close timeline:** based on the decision process and timeline signals.
- **Pipeline recommendation:** what stage the prospect should be in, cross-referenced to `/prospect-pipeline-tracker` stages.

### Step 5: Surface deal strategy notes

If the recommendation is Go or Conditional Go, add brief notes:
- **Pricing leverage:** what gives you pricing power in this deal? (urgency, unique expertise, referral trust, no competition)
- **Expansion potential:** if this engagement goes well, what's the likely next engagement?
- **Negotiation watch:** what is the prospect most likely to push back on? (rate, scope, timeline)

These go in the Deal Strategy Notes section of the template in [`reference/scorecard.md`](reference/scorecard.md).

## Output contract

Use the output template in [`reference/scorecard.md`](reference/scorecard.md).

- [ ] The framework is named, with the reason if it was auto-selected.
- [ ] Every dimension has a Green, Yellow or Red score and specific evidence from the debrief or conversation; a dimension with no evidence is Red with the gap flagged.
- [ ] The recommendation is exactly one of GO, CONDITIONAL GO or NO-GO, and matches the Step 4 rules.
- [ ] The deal score, confidence, biggest risk, de-risk action, close timeline and pipeline stage are all present.
- [ ] Deal strategy notes appear for Go and Conditional Go only.
- [ ] The scorecard is scannable in under 2 minutes.
- [ ] No em-dashes. No filler. No hedging on the recommendation.

## Ruled out

- Never soften a Red. Be honest about Reds.
- Never score from assumptions. Evidence comes from the debrief or conversation.
- Never hedge on the recommendation.
- Never score with insufficient data without saying so and recommending a follow-up conversation.

## Not covered

- Running or debriefing the discovery call: use `/discovery-debrief`.
- Writing the proposal once the deal is a Go: use `/engagement-proposal`.
- Tracking the deal through the pipeline: use `/prospect-pipeline-tracker`.

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
