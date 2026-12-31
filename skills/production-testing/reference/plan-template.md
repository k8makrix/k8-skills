# Production testing plan template

## Step 2: Test scenarios

````markdown
## Production Testing Plan: {{feature_name}}

**Launch date:** {{date}}
**Testing window:** {{duration -- e.g., "48 hours post-launch"}}
**Owner:** {{name}}

### Smoke tests (run immediately after deploy)

Verify critical paths work end-to-end in production. Write smoke tests as Gherkin scenarios for traceability:

```gherkin
Scenario: {{Critical path 1 name}}
  Given {{production environment with real data}}
  When {{user performs critical action}}
  Then {{expected observable outcome}}

Scenario: {{Critical path 2 name}}
  Given {{production environment}}
  When {{user performs critical action}}
  Then {{expected observable outcome}}
```

**Smoke test checklist:**

| Scenario | Steps | Expected result | Pass/Fail |
|------|-------|----------------|-----------|
| {{Critical path 1}} | {{Steps to verify}} | {{Expected behavior}} | |
| {{Critical path 2}} | {{Steps to verify}} | {{Expected behavior}} | |

### Regression checks (run within first 2 hours)

Verify existing functionality was not broken by the release:

| Area | What to check | Baseline | Current | Status |
|------|--------------|----------|---------|--------|
| {{Existing feature 1}} | {{Key behavior to verify}} | {{Pre-release baseline}} | {{Post-release observation}} | |
| {{Existing feature 2}} | {{Key behavior to verify}} | {{Pre-release baseline}} | {{Post-release observation}} | |

### Performance validation (monitor for first 24 hours)

| Metric | Baseline | Threshold | Alert condition |
|--------|----------|-----------|-----------------|
| Response time (p95) | {{baseline}} | {{acceptable threshold}} | Alert if > {{threshold}} for > 5 min |
| Error rate | {{baseline}} | {{acceptable threshold}} | Alert if > {{threshold}} for > 2 min |
| Throughput | {{baseline}} | {{acceptable range}} | Alert if < {{lower bound}} |

### Edge case monitoring (ongoing for first week)

| Scenario | How to detect | Expected frequency | Action if triggered |
|----------|--------------|-------------------|-------------------|
| {{Edge case 1}} | {{Log query, metric, or alert}} | {{Rare / occasional / never}} | {{Investigate / known limitation}} |
| {{Edge case 2}} | {{Detection method}} | {{Frequency}} | {{Action}} |

````

## Step 3: Success criteria

````markdown
### Success criteria

The feature is considered production-ready when all of the following are true for {{time_window}} (default: 48 hours):

- [ ] All smoke tests pass
- [ ] No new error types introduced (check error tracking tool)
- [ ] Error rate within {{threshold}} of baseline
- [ ] Response time within {{threshold}} of baseline
- [ ] No customer-reported issues related to the feature
- [ ] Analytics events firing correctly ({{list key events}})
- [ ] {{Feature-specific criterion}}

**Decision point:** At the end of the testing window, the release owner reviews these criteria and decides: full rollout, extend testing, or rollback.

````
