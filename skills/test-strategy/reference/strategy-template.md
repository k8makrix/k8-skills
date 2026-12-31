# Test strategy: document template

```markdown

## Test Strategy: {{product_or_feature_area}}

**Date:** {{date}}
**Team:** {{team_name}}
**Stack:** {{tech_stack}}

### Testing approach

(1-2 paragraphs explaining the overall approach, the inverted pyramid rationale, and key risks)

### Test level mapping

| Test level | What it covers | Automation target | Owner |
|---|---|---|---|
| E2e (Playwright) | User workflows from Gherkin AC | 80% of happy paths, 50% of error paths | Engineers, PM reviews coverage |
| Integration | Service boundaries, API contracts | 90% of data transformations | Engineers |
| Unit | Isolated business logic | As needed for complex rules | Engineers |
| Exploratory | Gaps in AC coverage, usability | Manual, charter-based sessions | QA or whole team |

### Coverage targets

| Category | Current | Target | Gap |
|---|---|---|---|
| AC with automated tests | {{current_pct}}% | {{target_pct}}% | {{gap}} |
| Critical paths with e2e | {{current_e2e}}% | {{target_e2e}}% | {{gap}} |

### Automation priorities

1. (Highest priority area -- why)
2. (Second priority -- why)
3. (Third priority -- why)

### What stays manual

- (Area and rationale)

### Risks and mitigations

| Risk | Impact | Mitigation |
|---|---|---|
| (risk) | (impact) | (mitigation) |

```
