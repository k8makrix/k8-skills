# Email A/B test plan templates

**Step 1: Hypothesis formation**

Frame the test as a clear, falsifiable hypothesis.

```
### Hypothesis

**Test element:** {{what is being tested}}
**Primary metric:** {{the metric that determines the winner, e.g., "open rate" or "click-through rate"}}
**Secondary metric(s):** {{additional metrics to monitor, e.g., "unsubscribe rate, revenue per email"}}

**Hypothesis statement:**
"If we {{change being made}}, then {{primary metric}} will {{increase/decrease}} by at least {{minimum detectable effect}} because {{reasoning based on audience behavior, prior data, or best practice}}."

**Null hypothesis (H0):** There is no meaningful difference in {{primary metric}} between the control and variant.
**Alternative hypothesis (H1):** The variant produces a statistically significant {{improvement/change}} in {{primary metric}}.

**Why this test matters:** {{1-2 sentences on the business impact if the hypothesis is confirmed}}
```

If the hypothesis is vague (e.g., "test if a better subject line works"), sharpen it: `[REVIEW: hypothesis needs to be specific. What about the subject line are you changing, and why do you expect that change to improve the metric?]`

**Step 2: Variant design**

Design the control and variant(s) with clear rationale for each.

```
### Variant Design

**Control (A):** {{the current version or baseline approach}}
- Exact text/design: {{verbatim copy or description}}
- Rationale: {{why this is the control -- it is what you are currently doing}}

**Variant (B):** {{the challenger}}
- Exact text/design: {{verbatim copy or description}}
- Rationale: {{what is different and why you expect it to perform better}}
- Change isolated: {{confirm that only one variable is different from control}}

{{If testing more than 2 variants:}}
**Variant (C):** {{second challenger, if applicable}}
- Exact text/design: {{verbatim copy or description}}
- Rationale: {{what is different}}
- Change isolated: {{confirm single variable change}}
```

**Variant design by test element:**

For **subject lines:**
```
| Variant | Subject Line | Character Count | Tactic |
|---------|-------------|----------------|--------|
| A (Control) | {{exact text}} | {{count}} | {{current approach, e.g., "descriptive"}} |
| B | {{exact text}} | {{count}} | {{tactic, e.g., "question-based" or "number-driven"}} |
```

For **CTAs:**
```
| Variant | CTA Text | CTA Color/Style | Placement |
|---------|---------|----------------|-----------|
| A (Control) | {{exact text}} | {{description}} | {{location in email}} |
| B | {{exact text}} | {{description}} | {{location}} |
```

For **send times:**
```
| Variant | Send Day | Send Time (timezone) | Rationale |
|---------|---------|---------------------|-----------|
| A (Control) | {{day}} | {{time}} | {{current schedule}} |
| B | {{day}} | {{time}} | {{hypothesis for why this time is better}} |
```

For **content/design:**
```
| Variant | Description | Key Difference |
|---------|------------|----------------|
| A (Control) | {{description}} | {{current approach}} |
| B | {{description}} | {{specific change and expected effect}} |
```

**Step 3: Sample size calculation**

Calculate the required sample size for statistical validity. Show the math.

```
### Sample Size Calculation

**Inputs:**
- Baseline {{primary metric}}: {{value, e.g., "32% open rate"}}
- Minimum detectable effect (MDE): {{value, e.g., "15% relative improvement = 32% -> 36.8% absolute"}}
- Statistical significance level (alpha): {{value, typically 0.05 for 95% confidence}}
- Statistical power: {{value, typically 0.80 for 80% power}}
- Number of variants: {{count, e.g., 2 for A/B}}
- Test type: {{one-tailed or two-tailed. Use two-tailed unless you only care about improvement.}}

**Calculation:**
For a two-proportion z-test with:
- p1 (control) = {{baseline rate as decimal}}
- p2 (variant) = {{expected rate as decimal}}
- alpha = {{value}}
- power = {{value}}

Required sample size per variant: {{n}}
Total sample needed: {{n * number of variants}}

**Feasibility check:**
- Total list size: {{LIST_SIZE}}
- Sample needed: {{total sample}}
- Feasible: {{yes/no}}
- If splitting the full list: {{percentage going to each variant}}
```

Show the formula or calculation method used:

```
**Formula (two-proportion z-test):**
n = ((Z_alpha/2 + Z_beta)^2 * (p1(1-p1) + p2(1-p2))) / (p2 - p1)^2

Where:
- Z_alpha/2 = {{value, e.g., 1.96 for 95% confidence}}
- Z_beta = {{value, e.g., 0.84 for 80% power}}
- p1 = {{baseline proportion}}
- p2 = {{expected proportion}}
- n = {{result}} per variant
```

If the list is too small for the desired MDE, flag it clearly:

```
[REVIEW: List size of {{LIST_SIZE}} is insufficient to detect a {{MDE}} change with
95% confidence and 80% power. Options:
1. Increase MDE to {{larger value}} (requires {{smaller n}} per variant)
2. Reduce confidence level to 90% (requires {{smaller n}} per variant)
3. Run the test over multiple sends and aggregate results
4. Accept that results will be directional, not statistically significant]
```

**Step 4: Test duration and logistics**

```
### Test Duration and Logistics

**Recommended approach:** {{e.g., "Split test on a single send" or "Run over 3 consecutive weekly sends"}}

**For single-send tests:**
- Send to full list simultaneously, randomly split
- Wait {{duration, e.g., "24-48 hours"}} before declaring results (most email opens happen within 24 hours, clicks within 48)
- Do not end the test early even if one variant looks like it is winning

**For multi-send tests:**
- Send duration: {{number of sends needed to reach sample size}}
- Randomization: ensure fresh randomization each send (do not assign the same people to the same variant every time)
- Watch for: seasonal effects, list fatigue, external events that could skew one send

**Implementation checklist:**
- [ ] Random assignment configured (not alphabetical, not by join date)
- [ ] Only one variable differs between variants
- [ ] Tracking pixels/UTM parameters configured for both variants
- [ ] Test period avoids holidays, product launches, or other confounding events
- [ ] Team aligned on primary metric and decision criteria before the test starts
```

**Step 5: Results interpretation framework**

```
### Results Interpretation

**Decision criteria (set before the test runs):**
- If Variant B beats Control by {{MDE or more}} with p-value < {{alpha}}: **Adopt Variant B**
- If neither variant wins with statistical significance: **Keep Control** (do not adopt the variant based on a directional but insignificant result)
- If Variant B performs worse with statistical significance: **Keep Control and investigate why**

**How to calculate significance:**

1. Record results:
| Variant | Sends | {{Primary Metric}} Events | {{Primary Metric}} Rate |
|---------|-------|--------------------------|------------------------|
| A (Control) | {{n}} | {{count}} | {{rate}}% |
| B (Variant) | {{n}} | {{count}} | {{rate}}% |

2. Calculate the difference:
- Absolute difference: {{variant rate - control rate}} percentage points
- Relative difference: ({{variant rate - control rate}} / {{control rate}}) * 100 = {{value}}%

3. Calculate the confidence interval:
```
Standard error = sqrt(p_control * (1 - p_control) / n_control + p_variant * (1 - p_variant) / n_variant)
Margin of error = Z_alpha/2 * standard error
95% confidence interval = (difference - margin of error, difference + margin of error)
```

4. Interpret:
- If the confidence interval does not include zero, the result is statistically significant at the {{alpha}} level
- If the confidence interval includes zero, you cannot conclude there is a real difference

**Common interpretation mistakes to avoid:**
- Do not stop the test early because one variant "looks" like it is winning
- Do not declare a winner based on secondary metrics if the primary metric is not significant
- Do not combine multiple inconclusive tests to "prove" a result
- A p-value of 0.06 is not "almost significant." It is not significant.

**Reporting template:**
```
### A/B Test Results: {{test name}}

**Test period:** {{dates}}
**Primary metric:** {{metric name}}
**Sample size:** {{n per variant}}

| Variant | {{Metric}} | 95% CI | p-value |
|---------|-----------|--------|---------|
| A (Control) | {{rate}}% | -- | -- |
| B | {{rate}}% | {{CI range}} vs Control | {{p-value}} |

**Result:** {{Significant win for B / Significant win for A / No significant difference}}
**Recommendation:** {{specific next action}}
**Confidence level:** {{high / moderate / low, based on sample size and effect size}}
```

**Step 6: Iteration recommendations**

```
### Next Steps Based on Results

**If the variant wins:**
1. Implement the winning variant as the new default
2. Design the next test to build on this learning: {{specific recommendation}}
3. Document the insight: "{{audience}} responds better to {{tactic}} for {{metric}}"

**If no significant difference:**
1. Keep the control (do not change based on inconclusive data)
2. Consider: was the MDE too small? Was the test underpowered? Was the change too subtle?
3. Recommended follow-up test: {{specific recommendation with a bigger change or different element}}

**If the variant loses:**
1. Keep the control
2. Investigate: {{what the loss might tell you about audience preferences}}
3. Recommended follow-up test: {{test a different angle on the same element}}

**Testing roadmap (next 3 tests):**
| Test # | Element | Hypothesis | Priority |
|--------|---------|-----------|----------|
| Next | {{element}} | {{hypothesis}} | {{high/medium}} |
| After that | {{element}} | {{hypothesis}} | {{priority}} |
| Then | {{element}} | {{hypothesis}} | {{priority}} |
```
