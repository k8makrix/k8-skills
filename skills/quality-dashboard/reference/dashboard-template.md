# Quality dashboard template

## Quality Dashboard: {{team_name}}

**Last updated:** {{date}}
**Data sources:** {{tools}}
**Refresh cadence:** {{daily / weekly / per-sprint}}

### Health indicators (top of dashboard)

| Metric | Current | Target | Trend | Status |
|---|---|---|---|---|
| {{metric}} | {{value}} | {{target}} | up/down/flat | green/yellow/red |

### Alert thresholds

| Metric | Green | Yellow | Red |
|---|---|---|---|
| AC-to-test ratio | > 80% | 60-80% | < 60% |
| Escaped defect rate | < 2/sprint | 2-5/sprint | > 5/sprint |
| Test pass rate | > 98% | 95-98% | < 95% |
| Flaky test count | < 3 | 3-10 | > 10 |

### Trend charts

1. **AC-to-test ratio over time** (line chart, per sprint)
2. **Escaped defects per sprint** (bar chart)
3. **Test pass rate** (line chart, daily)
4. **Defect root cause distribution** (pie chart: AC gap / test gap / implementation gap)

### Drill-down views

- **Untested AC list:** Gherkin scenarios with no mapped test (from `/test-coverage-audit`)
- **Flaky test list:** Tests that failed non-deterministically in the last N runs
- **Open bug list:** Sorted by severity, with root cause classification
