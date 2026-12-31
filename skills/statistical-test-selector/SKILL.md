---
name: statistical-test-selector
description: >-
  Choose the right statistical test, check its assumptions, size the sample and
  interpret results correctly. Use when a team needs a data-informed decision
  and isn't sure which method to apply: comparing variants, checking a metric
  after launch, or testing a segment difference. Triggers: "statistical test",
  "p-value", "confidence interval", "effect size", "power analysis".
status: experimental
updated: 2026-12-24
category: Product Management
version: 1.0.0
license: MIT
distribution: public
tags: [research, statistics, methodology]
---

# /statistical-test-selector -- Choose the right statistical test and interpret results correctly [Experimental]

Use this when a team needs to make a data-informed decision but isn't sure which statistical method to apply. Common situations: comparing two variants, testing whether a metric changed after a launch, determining if a difference between segments is real or noise, or validating whether a correlation is meaningful. You walk away with a test selection, an assumptions check, sample size and power guidance, and an interpretation framework that leads with effect size and confidence intervals. When the question is causal, not just "is this different?", use [`/causal-inference-guide`](../causal-inference-guide/SKILL.md).

> **Related skills:** Complements [`/experiment-design`](https://k8mak.com/skills/experiment-design/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) and [`/ab-test-planner`](https://k8mak.com/skills/ab-test-planner/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for experiment analysis. Use [`/causal-inference-guide`](../causal-inference-guide/SKILL.md) instead when the question is causal. Pairs with [`/data-quality-assessment`](https://k8mak.com/skills/data-quality-assessment/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) to verify data before testing.

## You provide

- `{{question}}`: what you are trying to determine, e.g. "Is variant B better than A?", "Did churn change after the pricing update?", "Is there a relationship between usage frequency and NPS?"
- `{{data_type}}`: proportions or rates, continuous measurements, counts, time-to-event, or ordinal/ranked.
- `{{comparison_structure}}`: two groups, more than two groups, paired or repeated measurements, or a relationship.
- `{{sample_sizes}}`: how much data you have for each group.
- `{{practical_significance}}`: what size difference would actually matter for a decision. Business significance, not statistical significance.

## Process

All tables for Steps 2-6 are in [`reference/templates.md`](reference/templates.md), word for word.

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing.

### Step 2: Select the statistical test

Match the question to a test with the decision matrix in [`reference/templates.md`](./reference/templates.md#step-2-decision-matrix) and state the rationale. In short: two proportions, z-test for proportions (or chi-square); two means, Welch's t-test (not Student's, because product data almost always has unequal variances); two medians or skewed data, Mann-Whitney U; more than two groups, ANOVA or Kruskal-Wallis with pairwise follow-ups; paired or before-after, paired t-test or Wilcoxon signed-rank; two continuous variables, Pearson or Spearman; multiple factors, linear or logistic regression; distributions, Kolmogorov-Smirnov; time-to-event, log-rank or Cox regression; counts, Poisson or negative binomial regression.

### Step 3: Check assumptions

Every test has assumptions, and violating them can make results misleading. Check independence, normality, equal variances, sufficient sample size and extreme outliers with the assumptions table in [`reference/templates.md`](./reference/templates.md#step-3-assumptions-check), marking each Met, Violated or Partial.

If assumptions are violated:
- Non-normal data with small n: use the non-parametric alternative (Mann-Whitney, Kruskal-Wallis, Wilcoxon).
- Clustered data (users within accounts): use clustered standard errors or mixed-effects models.
- Multiple comparisons: apply Benjamini-Hochberg (FDR) correction, not just Bonferroni (which is too conservative for most product work).

### Step 4: Calculate sample size and power

Fill in the power analysis in [`reference/templates.md`](./reference/templates.md#step-4-power-analysis): alpha (0.05 standard, or adjusted for multiple comparisons), power (0.80 standard, 0.90 for high-stakes decisions), the minimum detectable effect (a business choice, not a statistical one), the baseline, and required and available sample size per group. Do not compute achieved power from the observed effect (see Step 5). Show the formula or tool used for the required sample size.

- If underpowered (power < 0.80), a non-significant result does NOT mean "no effect". It means you can't tell.
- If overpowered (n >> required), even trivially small differences will be "significant". Focus on effect size, not p-value.

### Step 5: Interpret results

Report effect size with units, the 95% confidence interval, the p-value and whether it crosses the threshold, practical significance, and sample size with the power the test was planned for, using the interpretation framework in [`reference/templates.md`](./reference/templates.md#step-5-results-interpretation-framework).

Common interpretation mistakes to avoid:
- "Not significant" does NOT mean "no effect". It means you can't rule out noise with this sample.
- "Significant" does NOT mean "important". A p < 0.001 result with a 0.01% improvement is noise in business terms.
- Never compare p-values across tests ("this one is more significant"). Compare effect sizes and confidence intervals.
- Confidence intervals that include zero mean the true effect could be positive, negative, or zero.
- Post-hoc power analysis (after seeing the data) is circular. Use it only to plan the next test.

### Step 6: Handle multiple comparisons

If you are running more than one test, pick the correction with the multiple comparisons table in [`reference/templates.md`](./reference/templates.md#step-6-multiple-comparisons-correction): Bonferroni for 2-5 pre-planned comparisons where false positives are costly, Benjamini-Hochberg for 5-20, uncorrected but flagged as exploratory for 20+, and no correction on one primary metric with secondaries corrected or labelled exploratory.

**Rule of thumb:** if you test 20 metrics at alpha = 0.05, expect 1 false positive by chance alone (20 x 0.05 = 1). Correct for this or be explicit about the risk.

### Step 7: Review

Ask the user:
- Is the question framed as a comparison, a relationship, or a prediction? (This determines the test family.)
- What decision does this test inform? (If no decision hinges on the result, the test may not be worth running.)
- What would you do if the result is significant? What if it's not? (If the answer is "nothing changes", reconsider the test.)
- Are you testing a pre-planned hypothesis or exploring data? (Exploratory analysis needs different correction and communication.)
- Who will see these results? (A data scientist wants the CI; a PM wants the business impact; an executive wants the decision.)

## Output contract

Present the test selection and interpretation as formatted text in the conversation. The results framework can be exported for team documentation or stakeholder presentation.

- [ ] The selected test is named with a rationale tied to the data type and comparison structure.
- [ ] Every assumption is marked Met, Violated or Partial, and any violation names the switch it caused.
- [ ] The power analysis states alpha, power, MDE, baseline and required vs. available sample size, with the calculation shown.
- [ ] Results lead with effect size in units and a confidence interval, then the p-value.
- [ ] Practical significance is judged against `{{practical_significance}}`.
- [ ] An underpowered test says so, with the smallest effect it could have detected.
- [ ] Multiple tests carry a named correction, or are labelled exploratory.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Writing guidelines

- **Effect sizes over p-values.** Always report the magnitude of the difference, not just whether it's "significant".
- **Confidence intervals are mandatory.** A point estimate without a CI is incomplete. The width of the CI tells you how much uncertainty remains.
- **Practical significance is the decision criterion.** Statistical significance tells you the signal is real. Practical significance tells you it matters.
- **Be honest about power.** "We didn't have enough data to detect an effect smaller than X%" is better than "no significant difference".
- **Name the assumptions.** Every result is conditional on its assumptions. If one is violated, the result may be unreliable: say so.

## Ruled out

- Never treat "not significant" as "no effect".
- Never treat "significant" as "important".
- Never compare p-values across tests; compare effect sizes and confidence intervals.
- Never report a point estimate without a confidence interval.
- Never use post-hoc power for anything but planning the next test.
- Never use Student's t-test on product data with unequal variances; use Welch's.

## Not covered

- Causal questions (did X cause Y?): use [`/causal-inference-guide`](../causal-inference-guide/SKILL.md).
- Designing the experiment before data exists: use [`/experiment-design`](https://k8mak.com/skills/experiment-design/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) or [`/ab-test-planner`](https://k8mak.com/skills/ab-test-planner/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Checking whether the data is fit to test: use [`/data-quality-assessment`](https://k8mak.com/skills/data-quality-assessment/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
