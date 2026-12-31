# OKR Example Pack: Strong vs Weak Outputs

Use this when you need pattern-matching examples for what good and weak OKR outputs look like, including rewrites.

## How to use this pack

- Match the user request to the closest scenario.
- If the draft resembles a weak pattern, rewrite using the strong pattern.
- Keep initiatives separate from KRs.

## Scenario 1: Activation improvement

### Weak output

Objective:
- `Improve onboarding experience.`

Key Results:
- `Launch new onboarding checklist.`
- `Ship onboarding redesign by end of quarter.`
- `Talk to 10 users.`

Why weak:
- Objective is vague and not motivating.
- KRs are activities, not outcomes.
- Missing baseline/target/date metric form.

### Strong output

Objective:
- `Enable new teams to reach first value in their first week.`

Key Results:
- `Increase 7-day activation rate from 34% to 48% by June 30. (Committed)`
- `Reduce median time-to-first-value from 5.6 days to 3.5 days by June 30. (Committed)`
- `Increase onboarding CSAT from 3.9 to 4.4 by June 30 with at least 150 responses. (Aspirational)`

Counter-measure:
- `Maintain support tickets per activated account at or below 0.18 weekly.`

Initiatives:
- Guided setup flow, triggered nudges, onboarding content refresh.

## Scenario 2: Reliability and cost

### Weak output

Objective:
- `Improve platform reliability and cost.`

Key Results:
- `Fix P1 incidents.`
- `Improve uptime.`
- `Reduce cloud costs.`

Why weak:
- Non-numeric and non-time-bound.
- No evidence, no baseline, and no guardrail.

### Strong output

Objective:
- `Deliver dependable platform performance at sustainable cost.`

Key Results:
- `Reduce Sev1 incidents from 7 per quarter to 3 per quarter by Q3 end. (Committed)`
- `Increase successful checkout API requests from 99.2% to 99.7% by September 30. (Committed)`
- `Reduce cloud cost per 1,000 checkouts from $18.40 to $15.80 by September 30. (Aspirational)`

Counter-measure:
- `Maintain p95 checkout latency at or below 420ms while cost is reduced.`

Initiatives:
- Error budget policy, query optimization, cache tuning.

## Scenario 3: Cross-team dependency outcome

### Weak output

Objective:
- `Collaborate better with partner teams.`

Key Results:
- `Meet with partner teams weekly.`
- `Write dependency tracker.`

Why weak:
- Measures process completion only.
- No explicit value impact or parent alignment.

### Strong output

Objective:
- `Increase delivery predictability across critical dependencies.`

Key Results:
- `Increase on-time dependency handoffs from 62% to 85% by end of Q2. (Committed)`
- `Reduce blocked sprint days caused by external dependencies from 18 to 8 days per quarter by end of Q2. (Committed)`
- `Increase forecast accuracy for dependency-dependent milestones from 54% to 75% by end of Q2. (Aspirational)`

Counter-measure:
- `Maintain escaped defect rate at or below 0.9 per release while cycle time improves.`

Alignment map:
- Parent OKR: L2 delivery speed objective.
- Dependencies: Data platform team, identity team, analytics team.

## Rewrite cheat sheet

Weak:
- `Launch feature X`
Strong:
- `Increase [user/business metric] from [baseline] to [target] by [date]`

Weak:
- `Improve satisfaction`
Strong:
- `Increase CSAT/NPS from X to Y by date with minimum sample size N`

Weak:
- `Run experiments`
Strong:
- `Increase retention/conversion metric from X to Y; list experiments under initiatives`

Weak:
- `Reduce incidents`
Strong:
- `Reduce Sev1 incident rate from X to Y by date, with service-level guardrail`

## Quality check before finalizing

- Objective is short, memorable, outcome-focused, and motivating.
- KR set has 2-5 items in numeric form with dates.
- At least one KR is user outcome; at least one is business/system impact.
- Counter-measure exists to prevent harmful optimization.
- Each KR is tagged committed or aspirational.
