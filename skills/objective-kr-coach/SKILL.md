---
name: objective-kr-coach
description: >-
  Coach a team to one objective and 3-5 measurable KRs, prepare a quarterly OKR
  workshop with three options, or design an L1-L4 cascade from strategy to squad
  KRs. Use when setting or fixing OKRs for one team, a workshop or a whole org.
  Triggers: "OKRs", "key results", "OKR workshop", "set team OKRs", "OKR
  cascade", "OKRs don't connect", "align team OKRs to strategy".
status: stable
updated: 2026-12-25
category: Product Management
license: MIT
distribution: public
tags: [product-management, okrs, planning]
---

# /objective-kr-coach -- Build motivational objectives with meaningful key results [Stable]

Use this when a team needs OKRs that are outcome-based, measurable, realistic and decision-useful. It has three modes. **Coach** (the default) writes one team's objective and 3-5 KRs with baselines, a guardrail, an alignment map and a review cadence, after a readiness check. **Workshop** prepares a quarterly OKR workshop for one team: three credible OKR set options, a 60-minute deck outline, facilitator notes and a rough financial lens; it is a prep doc for the facilitator, not a finished deliverable. **Cascade** designs an L1-L4 cascade from enterprise strategy to squad KRs, with measurement definitions, data sources, validation checks and a review rhythm, for when OKRs don't roll up or there is no measurement system.

> **Related skills:** Follows [`/north-star-metric`](https://k8mak.com/skills/north-star-metric/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills), which defines the metric that anchors these OKRs. Feeds [`/instrumentation-plan`](https://k8mak.com/skills/instrumentation-plan/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) when a KR has no signal yet, and [`/metrics-dashboard`](https://k8mak.com/skills/metrics-dashboard/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for tracking.
>
> **Related resources:** [`okr-baseline-worksheet.md`](reference/okr-baseline-worksheet.md), a team worksheet for KR baselines before setting targets. [`okr-priority-scoresheet.md`](reference/okr-priority-scoresheet.md) and [`okr-priority-scoresheet.csv`](reference/okr-priority-scoresheet.csv), for prioritizing which OKRs to pursue.

## You provide

Ask for anything missing for the chosen mode. A missing baseline gets a fast proxy with confidence marked; a missing data source gets a `[REVIEW]` marker, never an invented one.

- **Coach mode:** `{{time_horizon}}` (e.g., Q2, next 12 weeks); `{{outcome_area}}`, the user or business problem that must improve; `{{baseline}}`, metrics that exist today, or a fast proxy (last month, last release, sampled data); `{{constraints}}`, team size, dependencies, deadlines or platform limits; `{{strategic_intent}}`, why this matters now; `{{non_goals}}`; `{{alignment_context}}`, the higher-level OKR(s) this supports; `{{dependency_context}}`, which teams must contribute, and by when.
- **Workshop mode:** `{{CLIENT}}`, the company or organisation name; `{{TEAM}}`, the team setting OKRs; `{{COMPANY_OBJECTIVES}}`, top-level goals for the period; `{{QUARTER}}` (e.g., Q3 2026); `{{CONTEXT}}` (optional): industry, maturity stage, previous OKRs, team dynamics.
- **Cascade mode:** `{{organization}}`, name, size and number of teams; `{{strategic_priorities}}`, the 2-4 things leadership says matter most this year; `{{current_measurement}}`, what teams measure today and how fragmented it is; `{{org_structure}}`, business units, product lines, squads, chapters; `{{cadence}}`, the planning rhythm; `{{known_problems}}`, e.g. "Every team has OKRs but they don't connect", "We measure output not outcomes", "Leadership can't see portfolio-level progress"; `{{data_maturity}}`, what data sources exist and how reliable they are.

## Process

### Step 1: Choose a mode

- **Coach** (default): one team, one objective, 3-5 KRs. Run Steps 2-11.
- **Workshop**: "OKR workshop", "quarterly planning", "set team OKRs" for a team you will facilitate. Run Steps 12-14.
- **Cascade**: several levels must roll up, "OKRs don't connect", "enterprise OKRs". Run Steps 15-20, and use coach mode or workshop mode for a single team's session inside it.

### Step 2: Coach: confirm readiness before drafting OKRs

Check: Is strategy clear enough to explain **why this outcome matters now**? Is there at least directional instrumentation for baseline metrics? Is the team trying to use OKRs for everything instead of priority outcomes? Is a cross-functional group ready to own and review progress? If readiness is weak, output `Readiness gaps`, `Fast fixes this cycle` and `What to defer to next cycle`. Use [`reference/okr-readiness-and-anti-patterns.md`](reference/okr-readiness-and-anti-patterns.md).

Without it, use the strategy the team already plans by to answer "why this outcome, why now".

### Step 3: Coach: gather context before writing goals

Ask for any coach-mode input that is missing. If baseline data is missing, ask for a fast proxy (last month, last release, sampled data) and mark confidence.

### Step 4: Coach: draft objective candidates (motivation first)

Generate 2-3 objective options, then help the user choose one, using the calibration pairs in [`reference/okr-example-pack-good-vs-weak.md`](reference/okr-example-pack-good-vs-weak.md). Each objective starts with an action verb (`Delight`, `Reduce`, `Enable`, `Increase`, `Simplify`), describes an outcome not a deliverable, connects user value and business value, is short enough to remember and repeat, and is challenging but plausible. Check: Would this still make sense if specific features changed? Would the team feel energized reading this every week? Is it specific enough to guide decisions?

### Step 5: Coach: draft key results (measurement discipline)

Create 3-5 KRs, each as `(Metric verb) (metric name) from (baseline) to (target) by (date/timebox).`, e.g. `Increase weekly activated teams from 38% to 52% by June 30.` KR mix rules: keep the set to 2-5 KRs; at least one user outcome KR; at least one business or system impact KR; prefer a leading + lagging balance; no task completion as a KR (`launch`, `ship`, `build`, `write`); at least one counter-measure ("do not harm" guardrail); label each KR `Committed` or `Aspirational`. If ideal metrics are expensive or unavailable, use a temporary proxy and state why it is valid. When examples are requested, reuse formats from the example pack.

### Step 6: Coach: stress-test realism and controllability

For each KR, validate: **Measurable** (metric, baseline, target, timebox); **Realistic stretch**; **Controllable** (team actions can materially move it); **Evidence-backed** (historical trend, benchmark, experiment); **Data availability** (source and owner known). Score with [`reference/kr-quality-rubric.md`](reference/kr-quality-rubric.md) and rewrite low scorers. Then run [`reference/okr-health-checklist.md`](reference/okr-health-checklist.md) for red flags in `Well defined`, `Well aligned` and `Well tracked`.

### Step 7: Coach: produce the final OKR package

Return the structure in [`reference/okr-package-template.md`](reference/okr-package-template.md): the selected objective; a KR table (KR, Committed or Aspirational, baseline, target, timebox, metric source, confidence High/Med/Low); the counter-measure (guardrail metric and threshold); why these KRs matter; the alignment map (parent OKRs, peer dependencies with contribution and due date); initiatives (not KRs); risks and dependencies; and the review cadence (weekly leading indicators, monthly lagging indicators and a decision checkpoint, quarterly target reset, scope shifts or KR retirement). Always separate **initiatives** from **KRs**.

### Step 8: Coach: set operating cadence (track, learn, adjust)

Run monthly progress reviews with PM, design, engineering and key stakeholders, using the RCAR loop: `Report` the latest measure (fresh data, clear owner); `Compare` against prior period and trend; `Assess` direction vs. target (positive/flat/negative); `Respond` with an explicit next decision (ramp up, pivot, pause, or retire). Use [`reference/okr-operating-cadence.md`](reference/okr-operating-cadence.md).

### Step 9: Coach: plan sequencing across quarters (optional, when requested)

For annual or multi-quarter planning, build an outcome sequence across problem discovery, solution discovery and delivery with [`reference/okr-sequencing-and-levels.md`](reference/okr-sequencing-and-levels.md).

### Step 10: Coach: facilitate a 60-minute OKR workshop (optional, when requested)

For a live working session, follow [`reference/okr-workshop-60-min-script.md`](reference/okr-workshop-60-min-script.md). Use its minute-by-minute agenda and output template verbatim unless the user asks for a different duration.

### Step 11: Coach: review and tighten

Ask: Which KR feels hardest to influence, and why? Which might be a vanity metric? What decision would we make if KR progress stalls by week 4? Is anything important missing because it is hard to measure? Revise, then present the objective and KRs as formatted text the PM can copy into Jira, Notion, Productboard or planning docs.

### Step 12: Workshop: build the OKR framework foundation

Ask for any workshop-mode input that is missing.

Write for the facilitator: direct and opinionated, no em-dashes.
Use this format: each Objective qualitative, inspirational and time-bound; 3 quantitative Key Results with targets.
Ask which areas of impact are most worth pursuing before drafting.
Ground targets in any industry benchmark you have; a target with none gets `[REVIEW: target needs validation]`.
Write KRs that are precise and measurable, and that each name their data source.

Analyze the company objectives step by step: What is the company strategy? What are the 3-5 most impactful areas this team can influence? How do team efforts ladder up to company goals? What would success look like for customers and the business?

### Step 13: Workshop: draft three OKR set options

Generate three distinct, ambitious OKR sets, each from a different strategic angle, so the facilitator runs a real discussion, not a rubber stamp. Each set has one clear, inspiring Objective (qualitative, time-bound to the quarter); exactly 3 Key Results that are measurable, outcome-focused (not output-focused) and set at 60-70% confidence; and a brief rationale for why this angle matters and how it ladders to the company objectives. All three sets are equally credible; do not make one obviously better.

### Step 14: Workshop: build the deck outline

Use [`reference/okr-workshop-template.md`](reference/okr-workshop-template.md): seven sections totalling 60 minutes (context setting, OKR framework refresher, Options A, B and C, discussion and synthesis, commitment and next steps), the three option blocks, facilitator notes (key questions, pitfalls for this team, health metrics to pair with the chosen set) and financial impact sizing. The financial lens gives each option a revenue impact estimate (a range is fine), the resource cost and a relative ROI in one table. It is not a finance exercise; it is a forcing function so the discussion includes "what does this cost us and what do we get back" alongside "what inspires us." Give the team the worksheets under **Related resources** for baselines and prioritising.

### Step 15: Cascade: gather inputs

Ask for any cascade-mode input that is missing.

### Step 16: Cascade: design the cascade levels

Define the levels with the table in [`okr-cascade-design-templates.md`](reference/okr-cascade-design-templates.md#step-2-level-definitions): L1 Enterprise (annual, reviewed quarterly), L2 Business unit or product line (quarterly), L3 Team or squad (quarterly), L4 Individual or pair (per iteration, optional and lightweight). Apply the four design rules in [`okr-cascade-design-rules.md`](reference/okr-cascade-design-rules.md): L1 outcomes not outputs, every L2 visibly connects to an L1, L3 within the team's control, L4 optional.

### Step 17: Cascade: draft the L1-L2 cascade

Use the [L1-L2 template](reference/okr-cascade-design-templates.md#step-3-l1-l2-cascade). Every KR carries a baseline, a target and a data source; every L2 KR states its connection to an L1 KR and why. [`/north-star-metric`](https://k8mak.com/skills/north-star-metric/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) helps when the top-level metric is unclear.

### Step 18: Cascade: draft the L2-L3 cascade

Use the [L3 template](reference/okr-cascade-design-templates.md#step-4-l3-team-objectives). Each KR states its connection to an L2 KR, a leading indicator (what moves before the KR moves) and a measurement definition with all seven fields in [`okr-cascade-design-rules.md`](reference/okr-cascade-design-rules.md). Coach mode or workshop mode can run the team-level session.

### Step 19: Cascade: validate the cascade

Run the eight checks in the [validation table](reference/okr-cascade-design-templates.md#step-5-cascade-validation), each Pass/Fail with notes, and watch for the five common cascade failures in [`okr-cascade-design-rules.md`](reference/okr-cascade-design-rules.md) (waterfall OKRs, metric overload, output masquerading as outcome, missing the "so what", data source hand-waving).

### Step 20: Cascade: design the review rhythm

Use the [review rhythm table and meeting rules](reference/okr-cascade-design-templates.md#step-6-review-rhythm): L1 quarterly (executive team, 90 minutes), L2 monthly (VPs and PMs, 60 minutes), L3 bi-weekly or per iteration (15-minute add-on or async), and a quarterly half-day cascade refresh. Assemble the [full document](reference/okr-cascade-design-templates.md#output-full-document) with a data source inventory.

## Output contract

- [ ] **Coach:** readiness checked first (if weak: gaps, fast fixes, what to defer); one objective, action verb first, an outcome not a deliverable; 3-5 KRs in the `from (baseline) to (target) by (date)` form; at least one user outcome KR, one business or system impact KR and one counter-measure, each labelled Committed or Aspirational; every KR has a metric source and confidence, and any proxy says why it is valid; low rubric scores rewritten and health-checklist red flags named; initiatives listed apart from KRs.
- [ ] **Workshop:** three sets from different angles, each with one Objective, exactly 3 outcome-focused KRs (metric, operator, target at 60-70% confidence) and a rationale that ladders up; no set clearly better (if one is, rethink the others); the deck fits 60 minutes; the refresher covers the OKR/KPI/NSM relationship; facilitator notes cover questions, pitfalls and paired health metrics; the financial table covers all three options, with guesses flagged; framed as an internal prep doc.
- [ ] **Cascade:** every L2 traces to an L1 and every L3 to an L2, with a "This KR contributes to ... because ..." line; every KR has a baseline, target and data source, and every L3 KR a leading indicator and all seven measurement fields; L1 objectives are outcomes; no objective has more than 5 KRs; all eight checks marked Pass or Fail with offenders listed; the data source inventory lists reliability, owner and access per metric.
- [ ] Math is shown for any calculated target or baseline.
- [ ] Guessed targets carry `[REVIEW: target needs validation]` (cascade: `[REVIEW: target needs validation with <team or role>]`), guesswork numbers `[REVIEW: estimate needs validation]`, data assumptions a `[REVIEW: ...]` marker, and missing data sources `[REVIEW: no data source identified, needs instrumentation]`.
- [ ] Prose is plain and direct, with no em-dashes.

## Writing guidelines

- Keep one objective per objective set, KR wording plain and numeric, and an explicit time boundary (`by June 30`, `during Q3`) on every KR.
- Prefer rate/ratio metrics over raw counts when growth can mask quality issues.
- Mark confidence when baseline quality is weak or causality is uncertain. If no measurable signal exists, recommend a short discovery sprint to instrument first.
- Cascade mode adds the writing guidelines in [`okr-cascade-design-rules.md`](reference/okr-cascade-design-rules.md).

## Ruled out

- Never combine multiple themes in one objective, and never mix objectives and key results.
- Never count task completion, an output or an activity as a KR ("launch", "ship", "build", "write", "ship feature X", "conduct 10 interviews").
- Never use vague qualifiers like "improve significantly".
- Never treat OKRs as a to-do list; initiatives live below KRs. Never use OKRs for everything instead of priority outcomes.
- Never force strict top-down cascading; require bidirectional alignment conversations. Never pass L1 objectives down word-for-word; teams interpret, not copy.
- Never cascade to L4 by default; if teams are healthy, L3 is sufficient.
- Never assign a team a KR it can't influence.
- Never accept "we'll figure out how to measure it later"; mark the gap with a `[REVIEW]` marker.
- Never make one workshop OKR set obviously better than the others, and never present workshop materials as a final answer or a finished deliverable.
- Never leave a guessed target or estimate unflagged.

## Not covered

- Choosing the single metric the product steers by: use [`/north-star-metric`](https://k8mak.com/skills/north-star-metric/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Instrumenting a KR that has no signal: use [`/instrumentation-plan`](https://k8mak.com/skills/instrumentation-plan/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- The dashboard that tracks key results or a cascade: use [`/metrics-dashboard`](https://k8mak.com/skills/metrics-dashboard/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.

Invented example, not a real run: [`reference/okr-workshop-examples.md`](reference/okr-workshop-examples.md), [`reference/okr-example-pack-good-vs-weak.md`](reference/okr-example-pack-good-vs-weak.md).
