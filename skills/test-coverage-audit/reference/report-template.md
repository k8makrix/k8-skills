# Test coverage audit: report template

```markdown

## Test Coverage Audit: {{scope}}

**Date:** {{date}}
**Stories audited:** {{count}}
**Total Gherkin scenarios:** {{count}}

### Coverage summary

| Coverage level | Count | Percentage |
|---|---|---|
| Full | {{count}} | {{pct}}% |
| Partial | {{count}} | {{pct}}% |
| None | {{count}} | {{pct}}% |

**AC-to-test ratio:** {{covered}}/{{total}} scenarios have at least one automated test

### Critical gaps (fix now)

| Scenario | Story | Risk | Recommended test type |
|---|---|---|---|
| {{scenario}} | {{story_id}} | Critical | E2e / Integration |

### Medium gaps (fix this sprint)

| Scenario | Story | Risk | Recommended test type |
|---|---|---|---|

### Low gaps (backlog)

| Scenario | Story | Risk | Notes |
|---|---|---|---|

### Patterns observed

- (e.g., "Error paths are consistently untested across all stories")
- (e.g., "Happy paths have good e2e coverage but boundary conditions are missing")

```
