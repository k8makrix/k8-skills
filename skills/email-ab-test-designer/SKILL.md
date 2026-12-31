---
name: email-ab-test-designer
description: >-
  Design a statistically rigorous email A/B test: hypothesis, isolated variants,
  sample size with the math shown, duration, a results framework with confidence
  intervals, and next tests. Use when you want to test a subject line, CTA, send
  time or layout without false confidence. Triggers: "email A/B test", "split
  test", "subject line test", "email optimization".
status: stable
updated: 2026-12-25
category: Content & Communication
version: 1.0.0
license: MIT
distribution: public
tags: [marketing, email, experimentation]
---

# /email-ab-test-designer -- Design statistically rigorous email A/B tests [Stable]

Use this when you need to design a rigorous A/B test for an email campaign: subject lines, CTAs, send times, content structure or design elements. You walk away with a hypothesis, variant designs, sample size calculations, a test duration estimate, a results interpretation framework with confidence intervals, and iteration recommendations. Use the plan to configure the test in your email platform, or hand it to an email marketer as a test brief. Bad A/B tests are worse than no test at all because they create false confidence, so the skill is rigorous by design.

> **Related skills:** Pairs with `/email-campaign-builder` for full campaign design. Uses testing principles from [`/experiment-design`](https://k8mak.com/skills/experiment-design/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills). Results can inform future tests via [`/ab-test-planner`](https://k8mak.com/skills/ab-test-planner/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

## You provide

- `{{CAMPAIGN_CONTEXT}}`: the campaign and its goal (for example "Monthly newsletter to SaaS product managers. Goal is to increase click-through rate to our latest blog post.").
- `{{TEST_ELEMENT}}`: what is being tested ("Subject line", "CTA button text", "Send time", "Email length").
- `{{BASELINE_METRICS}}`: current rates and how many sends they rest on ("Open rate: 32%, Click-through rate: 4.1%, Unsubscribe rate: 0.3%. Based on last 6 sends.").
- `{{LIST_SIZE}}`: active subscribers ("8,500 active subscribers").
- `{{PLATFORM}}` (optional): the email platform ("Mailchimp", "HubSpot"). Helps tailor implementation notes.
- `{{MDE}}` (optional): the minimum detectable effect ("Want to detect a 15% relative improvement in open rate"). If not provided, the skill recommends one.

## Process

The full template for every step is in [`reference/test-plan-templates.md`](reference/test-plan-templates.md). Fill it step by step.

### Step 1: Hypothesis formation

Frame the test as a clear, falsifiable hypothesis: test element, primary metric (the one that decides the winner), secondary metrics to monitor, the hypothesis statement ("If we {change}, then {primary metric} will {increase/decrease} by at least {MDE} because {reasoning}"), the null and alternative hypotheses, and why the test matters in 1-2 sentences. If the hypothesis is vague ("test if a better subject line works"), sharpen it with: `[REVIEW: hypothesis needs to be specific. What about the subject line are you changing, and why do you expect that change to improve the metric?]`

### Step 2: Variant design

Design the control and each variant with exact text or design, a rationale, and a confirmation that only one variable differs from control. Use the variant table that fits `{{TEST_ELEMENT}}`: subject lines (text, character count, tactic), CTAs (text, color or style, placement), send times (day, time with timezone, rationale) or content and design (description, key difference).

### Step 3: Sample size calculation

Calculate the required sample size and show the math: baseline, MDE in relative and absolute terms (for example 15% relative on a 32% open rate is 32% × 1.15 = 36.8%), alpha (typically 0.05), power (typically 0.80), number of variants, and one- or two-tailed (two-tailed unless you only care about improvement). Use the two-proportion z-test:

```
n = ((Z_alpha/2 + Z_beta)^2 * (p1(1-p1) + p2(1-p2))) / (p2 - p1)^2
```

with Z_alpha/2 = 1.96 for 95% confidence and Z_beta = 0.84 for 80% power. Give n per variant, the total, and a feasibility check against `{{LIST_SIZE}}`. If the list is too small for the MDE, flag it with the `[REVIEW: List size ... is insufficient ...]` block in the template and its four options: a larger MDE, 90% confidence, multiple sends aggregated, or accepting directional results.

### Step 4: Test duration and logistics

Recommend a single-send split or a multi-send test. For a single send: send to the full list simultaneously, randomly split, and wait 24-48 hours before declaring results (practitioner rule of thumb: most email opens happen within 24 hours, clicks within 48). For multi-send: give the number of sends, fresh randomization each send, and what to watch for (seasonal effects, list fatigue, external events). Include the implementation checklist from the template.

### Step 5: Results interpretation framework

Set the decision criteria before the test runs: adopt B only if it beats control by the MDE or more with p < alpha; keep control if neither wins significantly; keep control and investigate if B loses significantly. Give the results table, the absolute and relative difference, and the confidence interval:

```
Standard error = sqrt(p_control * (1 - p_control) / n_control + p_variant * (1 - p_variant) / n_variant)
Margin of error = Z_alpha/2 * standard error
95% confidence interval = (difference - margin of error, difference + margin of error)
```

If the interval excludes zero, the result is significant at alpha; if it includes zero, you cannot conclude there is a real difference. Include the interpretation mistakes to avoid and the reporting template.

### Step 6: Iteration recommendations

Give next steps for each outcome (variant wins, no significant difference, variant loses) and a testing roadmap of the next 3 tests with element, hypothesis and priority. Results can inform future tests via [`/ab-test-planner`](https://k8mak.com/skills/ab-test-planner/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

## Output contract

- [ ] The hypothesis names one primary metric, an MDE and a reason, with H0 and H1.
- [ ] Every variant shows exact copy or design and confirms a single variable changed.
- [ ] The sample size shows the inputs, the formula and the result per variant and in total, with a feasibility check against the list size.
- [ ] An undersized list is flagged with the `[REVIEW: ...]` block and its options.
- [ ] Duration waits at least 24 hours for opens and 48 for clicks.
- [ ] Decision criteria are stated before the test runs.
- [ ] Results interpretation includes confidence intervals, not just p-values.
- [ ] Non-significant results are called "directional", never "statistically significant".
- [ ] A roadmap of the next 3 tests is included.
- [ ] No em-dashes. No hand-waving about statistics: every recommendation is grounded in the math.

## Ruled out

- Never state a sample size without showing the inputs and formula.
- Never use "statistically significant" for a result that does not meet p < 0.05 (or the stated alpha). Use "directional".
- Never design a multi-variable test and call it an A/B test. Flag it.
- Never recommend checking results at 2 hours, and never end a test early because one variant "looks" like it is winning.
- Never design a test that will produce meaningless results. If the list is too small, say so and recommend alternatives.
- Never declare a winner on secondary metrics when the primary metric is not significant.
- Never combine multiple inconclusive tests to "prove" a result.
- Never call a p-value of 0.06 "almost significant". It is not significant.
- Never report p-values without confidence intervals. A result can be significant but practically meaningless if the effect is tiny.

## Not covered

- Designing the full campaign the test sits in: use `/email-campaign-builder`.
- Experiments beyond email (product, pricing, landing pages): use [`/experiment-design`](https://k8mak.com/skills/experiment-design/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) or [`/ab-test-planner`](https://k8mak.com/skills/ab-test-planner/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
