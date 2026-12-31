# Test health report: report template

```markdown

## Test Health Report: {{team_name}}

**Period:** {{start_date}} to {{end_date}}
**Prepared by:** {{name}}

### Health summary

| Indicator | Value | Trend | Status |
|---|---|---|---|
| AC-to-test ratio | {{pct}}% | {{trend}} | {{green/yellow/red}} |
| Test pass rate | {{pct}}% | {{trend}} | {{green/yellow/red}} |
| Flaky tests | {{count}} | {{trend}} | {{green/yellow/red}} |
| Escaped defects | {{count}} | {{trend}} | {{green/yellow/red}} |
| Suite execution time | {{duration}} | {{trend}} | {{green/yellow/red}} |

### What improved

- {{specific improvement with numbers}}

### What needs attention

- {{specific concern with numbers and recommended action}}

### Flaky test inventory

| Test name | Failure rate | Last failed | Status |
|---|---|---|---|
| {{test}} | {{pct}}% | {{date}} | Active / Quarantined / Fixed |

### Escaped defects

| Defect | Severity | Root cause | AC existed? | Test existed? |
|---|---|---|---|---|
| {{defect}} | {{sev}} | AC gap / Test gap / Implementation gap | Y/N | Y/N |

### Recommendations

1. **This sprint:** {{most urgent action}}
2. **This month:** {{medium-term improvement}}
3. **This quarter:** {{strategic investment}}

```
