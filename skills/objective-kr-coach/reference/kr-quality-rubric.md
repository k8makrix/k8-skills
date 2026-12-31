# KR Quality Rubric

Use this rubric to score each key result before finalizing an objective.

## Quick formula

Strong KR pattern:

`(Increase/Reduce) (metric) from (baseline) to (target) by (date), measured in (source).`

Target type pattern:
- `Committed`: high confidence target required for predictable delivery.
- `Aspirational`: stretch target used to drive learning or innovation; partial attainment can still be success.

## Scoring table (0-2 per dimension)

| Dimension | 0 = Weak | 1 = Partial | 2 = Strong |
|---|---|---|---|
| Measurable | No number or no date | Number exists but missing baseline or source | Baseline + target + date + source are explicit |
| Outcome focus | Activity/output metric | Mixed output and outcome | Pure outcome metric tied to user/business impact |
| Realism | Arbitrary target | Target has rough rationale | Target has evidence (trend, benchmark, prior experiment) |
| Controllability | Mostly external drivers | Partial team influence | Team can directly influence through planned initiatives |
| Signal quality | Vanity or lag-only | Useful but slow/noisy | Leading and lagging signals with clear interpretation |
| Guardrails | No counter-measure | Counter-measure present but vague | Explicit do-no-harm metric with threshold |

Interpretation:
- **10-12**: Keep as-is.
- **7-9**: Keep, but tighten language and assumptions.
- **0-6**: Rewrite KR.

## Anti-pattern rewrites

Bad KR:
- `Launch self-serve onboarding flow.`

Better KR:
- `Increase trial-to-activated conversion from 24% to 34% by September 30, measured in Amplitude funnel step completion.`

Bad KR:
- `Improve user satisfaction.`

Better KR:
- `Increase post-onboarding CSAT from 3.8 to 4.3 (5-point scale) by June 30, with at least 150 responses.`

Bad KR:
- `Ship 12 growth experiments.`

Better KR:
- `Increase weekly retained users (D30) from 41% to 47% by quarter end; run experiments as initiatives, not KRs.`

## Metric mix checklist

Before finalizing, confirm:
- At least one KR measures user value (activation, success rate, satisfaction, time-to-value)
- At least one KR measures business/system impact (retention, revenue efficiency, cost, reliability)
- At least one early signal can be reviewed weekly
- No KR can be "completed" by shipping a feature alone
- At least one KR in the objective set is paired with a do-no-harm counter-measure
- Each KR is tagged as `Committed` or `Aspirational`
