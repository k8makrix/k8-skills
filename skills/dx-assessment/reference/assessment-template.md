# DX assessment output template

```markdown
## Developer Experience Assessment: {{team-or-org}}

**Date:** {{date}} | **Team size:** {{count}} | **Assessed by:** {{who}}

### DX scorecard

| Dimension | Rating | Key signal |
|-----------|--------|-----------|
| Local development | {{Strong/Adequate/Weak}} | {{most telling signal}} |
| CI/CD and deployment | {{Strong/Adequate/Weak}} | {{most telling signal}} |
| Code review and collaboration | {{Strong/Adequate/Weak}} | {{most telling signal}} |
| Knowledge access and onboarding | {{Strong/Adequate/Weak}} | {{most telling signal}} |
| On-call and operational burden | {{Strong/Adequate/Weak}} | {{most telling signal}} |
| Cognitive load and flow | {{Strong/Adequate/Weak}} | {{most telling signal}} |

### Top friction points (ranked by impact)

**1. {{friction point}}**
- Evidence: {{specific data or observation}}
- Affects: {{who}}
- Impact: {{delivery / quality / attrition / scaling}}
- Root cause: {{tooling / process / people / structural}}
- Trend: {{worse / stable / improving}}

**2. {{friction point}}**
- (Same structure)

### Recommendations

| # | Recommendation | Effort | Expected impact | Leading indicator | Owner |
|---|---------------|--------|----------------|-------------------|-------|
| 1 | {{action}} | {{S/M/L}} | {{what improves}} | {{early signal}} | {{who}} |

### What's working well
- {{Things the team should keep doing}}

### Suggested reassessment date
{{3-6 months out, with specific metrics to re-measure}}
```
