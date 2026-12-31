---
name: causal-inference-guide
description: >-
  Select and design a causal inference approach for a product question:
  method selection, assumptions audit, analysis plan and how to communicate
  the result. Use when you need to know whether X caused Y and can't run a
  randomized experiment. Triggers: "causal inference", "diff-in-diff",
  "propensity score", "regression discontinuity", "observational study".
status: experimental
updated: 2026-12-24
category: Product Management
version: 1.0.0
license: MIT
distribution: public
tags: [research, statistics, causal-inference]
---

# /causal-inference-guide -- Select and design a causal inference approach for a product question [Experimental]

Use this when you need to answer "did X cause Y?" and can't run a randomized experiment. Common situations: evaluating a feature that already launched without a holdout, measuring the impact of a policy change, understanding whether a marketing campaign drove conversions or just correlated with a seasonal trend. You walk away with a causal inference design: method selection, an assumptions audit, an analysis plan and a communication plan. When randomization is possible, use [`/experiment-design`](https://k8mak.com/skills/experiment-design/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) instead.

> **Related skills:** Complements [`/experiment-design`](https://k8mak.com/skills/experiment-design/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) (use that when randomization is possible; use this when it isn't). Upstream: [`/north-star-metric`](https://k8mak.com/skills/north-star-metric/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) identifies the outcome to measure. Downstream: findings feed into `/decision-brief` for stakeholder communication. Pair with [`/data-quality-assessment`](https://k8mak.com/skills/data-quality-assessment/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) to verify data before analysis.

## You provide

- `{{question}}`: the causal question: what treatment or intervention you are measuring the effect of, and what outcome you care about.
- `{{why_no_randomization}}`: why you can't run (or didn't run) an A/B test: already launched, ethical constraints, too few units, management decision, retroactive analysis.
- `{{treatment_assignment}}`: how users or units were assigned to the treatment: self-selected, rule-based cutoff, geographic rollout, time-based rollout, management decision.
- `{{available_data}}`: what data you have on the treatment group, control group and outcome, how far back it goes, and what covariates are available.
- `{{confounders}}`: what else might explain the outcome besides the treatment: seasonality, concurrent launches, user self-selection, external events.
- `{{decision_context}}`: what you will do with the answer, and how precise the estimate needs to be.

## Process

Every template for Steps 2-5 is in [`reference/templates.md`](reference/templates.md), word for word.

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing.

### Step 2: Select the causal method

Match the situation to the appropriate method with the method selection table in [`reference/templates.md`](reference/templates.md#step-2-select-the-causal-method). For each method, say whether it fits `{{treatment_assignment}}` and why:

- **Difference-in-Differences (DiD):** treatment applied to one group at a known time. Assumes parallel trends.
- **Regression Discontinuity (RDD):** treatment assigned by a threshold or cutoff. Assumes continuity at the cutoff.
- **Propensity Score Matching (PSM):** treatment is self-selected but you have rich covariates. Assumes no unmeasured confounders.
- **Instrumental Variables (IV):** a variable affects treatment assignment but not the outcome directly. Assumes the exclusion restriction.
- **Interrupted Time Series (ITS):** single group, treatment at a known time, long pre/post series. Assumes no concurrent events.
- **Synthetic Control:** one treated unit (a market or country) and multiple untreated units. Assumes good pre-treatment fit.

Name the selected method, the rationale (why it fits better than the alternatives) and the key risk (the biggest threat to validity in this context).

### Step 3: Audit assumptions

Every causal method requires assumptions. Make them explicit and testable where possible with the assumptions audit in [`reference/templates.md`](reference/templates.md#step-3-audit-assumptions): each assumption, the method that requires it, whether it is testable, the test or evidence, and Pass / Fail / Untested. Then list specific threats to validity and a mitigation for each: what you can do to reduce the risk or bound the bias.

### Step 4: Design the analysis plan

Write the plan with the template in [`reference/templates.md`](reference/templates.md#step-4-design-the-analysis-plan):

- **Treatment definition:** treatment group, control group, and timing (binary or staggered).
- **Outcome variable:** primary, plus secondary metrics to check consistency or mechanism.
- **Covariates:** every available and relevant variable to control for or match on.
- **Estimation approach:** the regression specification, matching algorithm or time series model, and the software (R/Python package, SQL approach).
- **Effect size and precision:** the minimum meaningful effect, how standard errors are computed (clustered, heteroscedasticity-robust, bootstrap), and a 95% confidence interval, not just p-values.
- **Robustness checks:** placebo test, sensitivity analysis (how large an unmeasured confounder would need to be to explain the result away), alternative control group, dose-response.

[`/statistical-test-selector`](../statistical-test-selector/SKILL.md) helps choose the test once the design is set.

### Step 5: Plan the communication

Plan two versions with the template in [`reference/templates.md`](reference/templates.md#step-5-plan-the-communication):

- **Technical audiences:** the point estimate with 95% CI, the method and key assumptions stated explicitly, robustness checks alongside the main result, and what would need to be true for the result to be wrong.
- **Non-technical stakeholders:** lead with the business question and the answer, state confidence in plain language ("We're reasonably confident that X caused a Y% increase in Z, with the caveat that [main limitation]"), use one visual, and be explicit about what this analysis can and cannot tell you.

### Step 6: Review

Ask the user:
- Is the treatment cleanly defined? (If users could partially adopt or if treatment leaked to the control group, estimates will be biased.)
- Is the control group a fair comparison? (If treated users are systematically different, the method needs to address selection.)
- What would change your mind? (If no robustness check could shake your confidence, you're not being rigorous enough.)
- Who needs to trust this analysis? (A data scientist will want robustness checks; an executive wants a clear bottom line.)
- Is a directional answer sufficient, or do you need a precise estimate? (This determines how much methodological investment is warranted.)

## Output contract

Present the causal inference design as formatted text in the conversation. The analysis plan can be exported for the data team to execute.

- [ ] Every method in the selection table has a fit verdict with a reason; one method is selected with a rationale and a key risk.
- [ ] Every assumption of the selected method is in the audit, with its test or evidence and a Pass / Fail / Untested status.
- [ ] Every untested assumption is flagged as a known unknown.
- [ ] Every threat to validity is specific and has a mitigation.
- [ ] The analysis plan defines treatment, control, timing, outcomes, covariates, estimation, precision and at least one robustness check.
- [ ] Effects are reported with a 95% confidence interval, not only a p-value.
- [ ] The communication plan has a technical and a non-technical version, and the non-technical one names the main limitation.
- [ ] Rigor matches the stakes in `{{decision_context}}`.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Writing guidelines

- **Causal claims require causal methods.** "Users who used the feature had higher retention" is correlation, not causation. Say so explicitly.
- **Assumptions are the analysis.** The method is only as good as its assumptions. An untested assumption is a known unknown; flag it.
- **Confidence intervals over p-values.** "The effect is 5% with a 95% CI of [2%, 8%]" is more useful than "p < 0.05."
- **Be honest about limitations.** Every observational study has threats to validity. Name them. Stakeholders respect candor more than false certainty.
- **Match rigor to stakes.** A $10M platform migration decision deserves a formal causal analysis. A minor feature rollout might just need a well-caveated trend comparison.

## Ruled out

- Never present correlation as causation; say so explicitly when a claim is only correlational.
- Never leave an assumption implicit or an untested assumption unflagged.
- Never report a p-value without a confidence interval.
- Never hide threats to validity behind false certainty.
- Never hedge beyond honest uncertainty, and never pad with filler.

## Not covered

- Designing a randomized experiment: use [`/experiment-design`](https://k8mak.com/skills/experiment-design/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) or [`/ab-test-planner`](https://k8mak.com/skills/ab-test-planner/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Choosing the outcome metric: use [`/north-star-metric`](https://k8mak.com/skills/north-star-metric/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Checking the data before analysis: use [`/data-quality-assessment`](https://k8mak.com/skills/data-quality-assessment/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Picking the statistical test: use [`/statistical-test-selector`](../statistical-test-selector/SKILL.md).
- Turning the finding into a stakeholder decision: use `/decision-brief`.

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
