# Delivery diagnostic templates

## Diagnosis format (Step 4)

---

## Delivery Diagnostic: (team/engagement name)

**Date:** (today's date)
**Symptom:** (what the user described)
**Assessment period:** (iterations reviewed)

### Velocity analysis

| Iteration | Committed | Completed | Rate | Trend |
|---|---|---|---|---|
| (number) | (X) | (Y) | (%) | |

**Pattern:** (what the numbers show -- declining, erratic, stable but low)

### Root cause hypotheses (ranked by confidence)

**1. (Root cause)** -- Confidence: High / Medium
- **Evidence:** (specific signals from the data and conversation)
- **Contributing factors:** (what's making this worse)
- **If unaddressed:** (what happens if this continues)

**2. (Root cause)** -- Confidence: High / Medium
- (Same structure)

### Ruled out
- (Hypotheses considered but not supported by evidence)

### Recommended interventions

| Priority | Intervention | Owner | Try for | Success signal |
|---|---|---|---|---|
| 1 | (specific action) | (role) | (1-2 iterations) | (what changes if it works) |
| 2 | (specific action) | (role) | (timeline) | (what changes) |

### What NOT to do
- (Common knee-jerk reactions that won't help -- e.g., "adding more people won't fix a scope problem")

---

## Engineering health indicators (Step 5)

```
### Engineering health indicators

#### DORA metrics
| Metric | Current | Benchmark (High performer) | Assessment |
|--------|---------|--------------------------|------------|
| Deployment frequency | (how often?) | On-demand / multiple per day | (healthy / needs attention / critical) |
| Lead time for changes | (commit to production) | Less than one day | (healthy / needs attention / critical) |
| Change failure rate | (% of deploys causing failure) | 0-15% | (healthy / needs attention / critical) |
| Mean time to restore | (time to recover from failure) | Less than one hour | (healthy / needs attention / critical) |

#### Build and CI health
| Signal | Current state | Impact |
|--------|-------------|--------|
| Build time | (minutes) | (> 10 min = context-switching tax, > 30 min = batching deploys) |
| CI pass rate | (%) | (< 95% = flaky tests eroding trust, < 90% = broken pipeline) |
| Flaky test count | (number) | (each flaky test = ~30 min/week wasted across team) |
| Deploy pipeline duration | (minutes) | (> 30 min = rollback is slow, hotfixes are painful) |

#### On-call and incident burden
| Signal | Current state | Trend |
|--------|-------------|-------|
| Pages per week | (number) | (increasing / stable / decreasing) |
| Off-hours pages | (% of total) | (> 30% = burnout risk) |
| On-call rotation size | (people) | (< 4 = unsustainable frequency) |
| Incident frequency | (per month) | (trend matters more than absolute number) |

#### Technical debt velocity
| Signal | Current state | Trend |
|--------|-------------|-------|
| % of capacity on debt/bugs | (%) | (> 30% = debt is winning) |
| Age of oldest open bug | (days) | (> 90 days = triage is broken) |
| Dependency update cadence | (last update) | (> 6 months = accumulating risk) |
```
