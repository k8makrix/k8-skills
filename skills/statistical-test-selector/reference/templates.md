# Statistical test selector templates

## Step 2: Decision matrix

```
## Statistical Test Selection -- {{question}}, {{date}}

### Decision matrix

| Your situation | Recommended test | Why |
|---------------|-----------------|-----|
| **Comparing two proportions** (e.g., conversion rates for A vs. B) | Z-test for proportions (or chi-square test of independence) | Standard for comparing rates between two groups |
| **Comparing two means** (e.g., average revenue per user in two segments) | Welch's t-test (not Student's t-test) | Robust to unequal variances, which is almost always the case in product data |
| **Comparing two medians** (e.g., session duration, which is heavily skewed) | Mann-Whitney U test (Wilcoxon rank-sum) | Non-parametric; doesn't assume normal distribution |
| **Comparing more than two groups** (e.g., conversion across 3+ variants) | ANOVA (if normal) or Kruskal-Wallis (if not) | Controls family-wise error rate; follow up with pairwise tests |
| **Paired/before-after comparison** (e.g., same users before and after a change) | Paired t-test (if normal) or Wilcoxon signed-rank (if not) | Accounts for within-subject correlation |
| **Relationship between two continuous variables** (e.g., usage frequency vs. satisfaction) | Pearson correlation (if linear) or Spearman rank correlation (if not) | Quantifies association strength and direction |
| **Predicting an outcome from multiple factors** | Multiple regression (linear for continuous, logistic for binary) | Controls for confounders; quantifies individual factor contributions |
| **Comparing distributions** (e.g., is revenue distribution different between cohorts?) | Kolmogorov-Smirnov test | Detects any difference in distribution shape, not just mean |
| **Time-to-event** (e.g., time to first purchase, time to churn) | Log-rank test (comparing groups) or Cox regression (with covariates) | Handles censored data (users who haven't experienced the event yet) |
| **Count data** (e.g., number of support tickets per user) | Poisson regression or negative binomial regression | Models count outcomes correctly; handles overdispersion |

### Selected test: {{test_name}}

**Rationale:** (Why this test fits the data type and question.)
```

## Step 3: Assumptions check

```
### Assumptions check

| Assumption | Required by | How to check | Status |
|-----------|------------|-------------|--------|
| Independence | Most tests | Are observations independent? (Not clustered, not repeated measures, no network effects) | (Met / Violated / Partial) |
| Normality | t-test, ANOVA, Pearson | Histogram + Shapiro-Wilk test; with n > 30, Central Limit Theorem helps | (Met / Not needed / Violated) |
| Equal variances | Student's t-test | Levene's test; if violated, use Welch's t-test instead | (Met / Violated -- switching to Welch's) |
| Sufficient sample size | All tests | See power analysis below | (Met / Underpowered) |
| No extreme outliers | Mean-based tests | Box plot; consider Winsorizing or switching to median-based test | (Clean / Outliers present -- action taken) |

**If assumptions are violated:**
- Non-normal data with small n: use non-parametric alternative (Mann-Whitney, Kruskal-Wallis, Wilcoxon)
- Clustered data (e.g., users within accounts): use clustered standard errors or mixed-effects models
- Multiple comparisons: apply Benjamini-Hochberg (FDR) correction, not just Bonferroni (which is too conservative for most product work)
```

## Step 4: Power analysis

```
### Power analysis

**For the selected test:**

| Parameter | Value | Source |
|-----------|-------|--------|
| Significance level (alpha) | 0.05 (standard) or (adjusted for multiple comparisons) | (Convention or business requirement) |
| Power (1 - beta) | 0.80 (standard) or 0.90 (for high-stakes decisions) | (How important is it to detect a real effect?) |
| Minimum detectable effect (MDE) | (The smallest difference that matters for the business) | (Business context -- not a statistical choice) |
| Baseline rate/mean | (Current value of the metric) | (Historical data) |
| Required sample size per group | (Calculated) | (Formula or tool) |
| Available sample size | (What you actually have) | (Data) |

**Interpretation:**
- If underpowered (power < 0.80): a non-significant result does NOT mean "no effect." It means you can't tell.
- If overpowered (n >> required): even trivially small differences will be "significant." Focus on effect size, not p-value.
```

## Step 5: Results interpretation framework

```
### Results interpretation framework

| What to report | How to report it | Why it matters |
|---------------|-----------------|---------------|
| Effect size | Point estimate with units (e.g., "+2.3 percentage points" or "+$4.50 per user") | The magnitude of the difference -- what actually changes |
| Confidence interval | 95% CI around the effect (e.g., "[+0.8pp, +3.8pp]") | The range of plausible true effects given the data |
| Statistical significance | p-value AND whether it crosses your threshold | Whether the result is unlikely to be noise |
| Practical significance | Is the effect size large enough to matter for the business? | A statistically significant but tiny effect may not be worth acting on |
| Sample size and power | n per group, and the power the test was planned for | Whether a null result is informative or just underpowered |

### Common interpretation mistakes to avoid
- "Not significant" does NOT mean "no effect." It means you can't rule out noise with this sample.
- "Significant" does NOT mean "important." A p < 0.001 result with a 0.01% improvement is noise in business terms.
- Never compare p-values across tests ("this one is more significant"). Compare effect sizes and confidence intervals.
- Confidence intervals that include zero mean the true effect could be positive, negative, or zero.
- Post-hoc power analysis (after seeing the data) is circular. Use it only to plan the next test.
```

## Step 6: Multiple comparisons correction

```
### Multiple comparisons correction

If you're running more than one test (e.g., testing 5 metrics, or comparing 4 segments):

| Scenario | Correction method | When to use |
|----------|------------------|-------------|
| Small number of pre-planned comparisons (2-5) | Bonferroni (alpha / number of tests) | Conservative; use when false positives are costly |
| Moderate number of comparisons (5-20) | Benjamini-Hochberg (FDR) | Controls false discovery rate; better balance of power and error control |
| Exploratory analysis (20+) | Report uncorrected p-values, flag as exploratory | Be transparent that these are hypothesis-generating, not confirmatory |
| One primary metric + secondary metrics | No correction on primary; correct or label secondaries as exploratory | Protects the main result while allowing exploration |

**Rule of thumb:** If you test 20 metrics at alpha = 0.05, expect 1 false positive by chance alone. Correct for this or be explicit about the risk.
```
