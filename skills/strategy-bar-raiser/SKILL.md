---
name: strategy-bar-raiser
description: >-
  Challenge a set of product strategy documents: test the assumptions,
  benchmark against the best products in the market, check the documents agree,
  and give a verdict with fixes. Use when a round of strategy work is done and
  you want it stress-tested before prioritizing or building. Triggers:
  "stress-test my strategy", "poke holes in this strategy", "is this strategy
  ready".
status: stable
updated: 2026-12-27
category: Assessment & Diagnostics
version: 1.0.0
license: MIT
distribution: public
tags: [strategy, quality, review]
---

# /strategy-bar-raiser -- Challenge, benchmark, and stress-test product strategy work [Stable]

Use this when you've completed a round of strategy work (personas, market research, competitive analysis, metrics, OKRs, feature ideation) and want a structured quality gate before moving to prioritization or delivery. Also use it at the end of a round of strategy work, to check that the documents agree with each other before the full package ships. You walk away with a one-word verdict, tables of challenged assumptions, benchmark gaps and coherence issues, and recommendations you can approve, modify or reject one by one.

> **Related skills:** Typically follows [`/opportunity-solution-tree`](https://k8mak.com/skills/opportunity-solution-tree/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) or [`/objective-kr-coach`](https://k8mak.com/skills/objective-kr-coach/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) (workshop mode). Feeds into [`/rice-score`](../rice-score/SKILL.md) for prioritization. Borrows challenge patterns from [`/bias-spotter`](../bias-spotter/SKILL.md) and [`/pre-mortem`](https://k8mak.com/skills/pre-mortem/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

## You provide

- `{{mode}}`: **Challenge mode**, a quality gate partway through the strategy work (you have strategy artifacts and want them stress-tested before prioritization), or **Coherence mode**, an audit at the end of a round of strategy work (you have a full strategy package and want to ensure cross-artifact consistency before shipping).
- `{{artifacts}}`: the strategy documents or outputs produced so far (personas, market sizing, competitive analysis, NSM, OKRs, OST, roadmap, PRD, stories, etc.).
- `{{product_context}}`: one paragraph on what the product is, who it serves, and its current stage (idea, MVP, growth, mature).
- `{{known_concerns}}` (optional): anything you already suspect is weak or inconsistent.

If the artifacts are too thin to review, the verdict in Step 6 is **Not enough evidence**, naming what is missing.

## Process

### Step 1: Gather inputs

Ask the user which mode to run, then ask for the artifacts, the product context and any known concerns (see **You provide**). Both modes need all three.

### Step 2: Devil's advocate

Review each artifact and challenge, borrowing challenge patterns from [`/bias-spotter`](../bias-spotter/SKILL.md) and [`/pre-mortem`](https://k8mak.com/skills/pre-mortem/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills):

- **Assumption check**: what assumptions does this artifact rest on? Which are validated vs. gut feel? Flag assumptions with no supporting evidence.
- **Evidence quality**: is the data real (interviews, analytics, market reports) or inferred? Rate each major claim: strong evidence, moderate evidence, or speculation.
- **Bias scan**: check for confirmation bias (only seeing what supports the thesis), survivorship bias (ignoring failed competitors), anchoring (over-indexing on one data point), and availability bias (recent events weighted too heavily).
- **Missing perspectives**: whose voice is absent? Which personas, segments, or stakeholders aren't represented?

**Output:** Table of challenged assumptions with evidence rating and recommended action (validate, accept risk, or revise).

### Step 3: Benchmark

Compare strategy outputs against best-in-class products in and adjacent to the target market:

- **Feature bar**: are table-stakes features accounted for? What do the best competitors do that this strategy doesn't address?
- **Metrics bar**: are the NSM and OKRs ambitious relative to market benchmarks? Are they measurable with available instrumentation?
- **Experience bar**: does the proposed journey meet or exceed the experience standard users expect in this category?
- **Positioning bar**: is the differentiation real and defensible, or does it collapse under competitive pressure?

**Output:** Benchmark gaps table with severity (critical gap, notable gap, stretch goal) and recommended response.

### Step 4: Innovation catalyst

Think beyond the current strategy artifacts. Propose 5-10 genuinely innovative ideas that:

- Are informed by the research (not random brainstorming)
- Address gaps found in steps 2-3
- Include at least 2 ideas that challenge the current product boundaries
- Include at least 1 idea from an adjacent market or analogous product

For each idea: one-line description, which gap it addresses, estimated value (high/medium/low), and feasibility (high/medium/low).

**Skip this step in Coherence mode**: new ideas belong partway through the work, not at the end.

### Step 5: Coherence check

**Run in both modes, but this is the primary focus of Coherence mode.**

Audit all artifacts for internal consistency:

- **Traceability**: every story traces to an OKR, every OKR traces to the NSM, every feature traces to a JTBD, every JTBD maps to a persona. Flag orphans.
- **Terminology**: are the same concepts named the same way across all artifacts? Flag inconsistent naming.
- **Decision consistency**: if the roadmap deprioritized something, is it still prominent in the PRD? If a persona was refined in later steps, did earlier artifacts get updated?
- **Completeness**: anything decided but not captured? Anything referenced but not defined?
- **Quality**: spelling, formatting consistency, and tone alignment across the package.

**Output:** Coherence issues table with artifact name, issue description, severity (blocking, should-fix, nit), and fix recommendation.

### Step 6: Recommend

Open with a one-word verdict, then the reason in one sentence:

| Verdict | Meaning |
|---|---|
| **Clear** | Ready to move to prioritization or delivery as is |
| **Defend** | The author must answer the blocking findings first |
| **Escalate** | A finding needs a decision from someone above the author |
| **Not enough evidence** | The artifacts supplied are too thin to review; name what is missing |

The verdict is about the quality of the work, not whether the strategy's answer is yes. A sound "do not build this" can be Clear. The four verdicts come from the `/challenge` command in [EdgeCaser/shipwright](https://github.com/EdgeCaser/shipwright).

Then synthesize findings into actionable recommendations:

**In Challenge mode:**
- Top 3 assumptions to validate before proceeding
- Top 3 benchmark gaps to close
- Ranked innovative ideas worth adding to the feature pool
- Suggested next step (which skill to run next, for example [`/rice-score`](../rice-score/SKILL.md) for prioritization)

**In Coherence mode:**
- Prioritized list of artifacts needing updates (with specific fixes)
- Cross-artifact issues that require a decision (present options)
- Confirmation of what's ready to ship as-is

Ask the person to choose between the options, showing each option's draft, so they can approve, modify, or reject each recommendation.

## Output contract

Present the full bar-raiser output as formatted text in the conversation. Tables are designed to copy into strategy documents or issue trackers.

- [ ] It opens with one verdict (Clear, Defend, Escalate or Not enough evidence) and a one-sentence reason.
- [ ] The verdict judges the quality of the work, not whether the strategy's answer is yes.
- [ ] Every challenged assumption has an evidence rating (strong, moderate, speculation) and an action (validate, accept risk, or revise).
- [ ] Every benchmark gap has a severity (critical gap, notable gap, stretch goal) and a recommended response.
- [ ] Challenge mode has 5-10 innovation ideas, at least 2 that challenge the product boundaries and at least 1 from an adjacent market, each with the gap it addresses, value and feasibility. Coherence mode has none.
- [ ] Every coherence issue names the artifact, the issue, a severity (blocking, should-fix, nit) and a fix.
- [ ] Every finding cites a specific line or artifact, not "there may be a mismatch".
- [ ] Assessments resting on incomplete information carry `[REVIEW: explanation]`.
- [ ] Recommendations are offered as options with drafts, so each can be approved, modified or rejected.
- [ ] No em-dashes. Use en-dashes, commas, or colons instead.

## Writing guidelines

- **Be direct, not diplomatic.** "This assumption has no evidence" is more useful than "You might want to consider validating this."
- **Cite specifics.** "The persona says 'enterprise buyers' but the pricing model targets SMBs": not "there may be a mismatch."
- **Distinguish severity.** Not everything is critical. Use the severity ratings honestly.
- **Innovation ideas must be grounded.** "AI-powered X" is not an idea. Connect each innovation to a specific gap or finding.
- **Coherence mode is thorough, not nitpicky.** Focus on issues that would confuse a reader or create downstream problems, not stylistic preferences.
- **No em-dashes.** Use en-dashes, commas, or colons instead.
- **Mark uncertainty.** Use `[REVIEW: explanation]` for assessments that rest on incomplete information.

## Ruled out

- Never soften a finding into diplomacy: "This assumption has no evidence", not "You might want to consider validating this."
- Never inflate severity. Not everything is critical.
- Never offer an ungrounded idea ("AI-powered X"). Connect each innovation to a specific gap or finding.
- Never propose new ideas in Coherence mode: they belong partway through the work, not at the end.
- Never nitpick in Coherence mode. Focus on issues that would confuse a reader or create downstream problems, not stylistic preferences.

## Not covered

- Prioritizing the surviving ideas: use [`/rice-score`](../rice-score/SKILL.md).
- A deeper bias review of one document: use [`/bias-spotter`](../bias-spotter/SKILL.md).
- Imagining how the plan fails before launch: use [`/pre-mortem`](https://k8mak.com/skills/pre-mortem/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Building the opportunity map the strategy should trace to: use [`/opportunity-solution-tree`](https://k8mak.com/skills/opportunity-solution-tree/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

## Examples

**Evidence:** Run more than once (seven of the author's own products, March to June 2026). Limit: no outside reader, and the skill was rewritten in December 2026, after these runs.
