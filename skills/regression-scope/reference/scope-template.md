# Regression scope template

## Change map (Step 2)

| Changed area | Affected stories | Gherkin scenarios at risk | Impact type |
|---|---|---|---|
| {{module/service}} | {{story_ids}} | {{scenario names}} | Direct / Indirect |

## Regression Scope: {{release_name}}

**Release date:** {{date}}
**Changes included:** {{count}} stories across {{count}} areas

### Scope decision: {{Full / Targeted / Smoke-only}}

**Rationale:** {{why this scope level is appropriate}}

**Decision criteria used:**
- Changes touch shared infrastructure? -> Full regression
- Changes isolated to one feature? -> Targeted regression
- Config-only or copy changes? -> Smoke-only

### Targeted regression suite

| Test area | Scenarios to run | Priority | Estimated time |
|---|---|---|---|
| {{area}} | {{scenarios}} | Must-run / Should-run | {{time}} |

**Total estimated regression time:** {{sum}}

### Excluded from regression (with rationale)

| Area | Why excluded |
|---|---|
| {{area}} | {{rationale -- e.g., "No code changes, no dependencies modified"}} |

### Smoke tests (always run)

| Critical path | Scenario | Pass/Fail |
|---|---|---|
| {{path}} | {{scenario}} | |
