# /deal-qualification-framework -- scoring tables and output template

## Dimension tables (Step 3)

### MEDDPICC dimensions

| Dimension | Question | Score | Evidence |
|-----------|----------|-------|----------|
| **Metrics** | Can the prospect quantify the impact of solving this? | | |
| **Economic Buyer** | Do we have access to the person who signs the check? | | |
| **Decision Criteria** | Do we know what they're evaluating on? | | |
| **Decision Process** | Do we know the steps, timeline, and approvals? | | |
| **Identify Pain** | Is the pain acute, specific, and tied to business impact? | | |
| **Champion** | Is there an internal advocate pushing for this? | | |
| **Competition** | Do we know who else they're considering? | | |

### BANT dimensions

| Dimension | Question | Score | Evidence |
|-----------|----------|-------|----------|
| **Budget** | Do they have budget allocated or accessible? | | |
| **Authority** | Are we talking to the decision-maker? | | |
| **Need** | Is the need urgent and well-defined? | | |
| **Timeline** | Is there a forcing function or deadline? | | |

### Lightweight dimensions (consulting)

| Dimension | Question | Score | Evidence |
|-----------|----------|-------|----------|
| **Pain clarity** | Can they articulate what's broken and what it's costing them? | | |
| **Budget signal** | Have they mentioned budget, range, or rate expectations? | | |
| **Decision-maker access** | Are you talking to the person who can say yes? | | |
| **Timeline pressure** | Is there urgency, a deadline, or a forcing function? | | |
| **Fit score** | Does this match your services, strengths, and interests? | | |

## Output template

```markdown
## Deal Qualification: {{Company Name}}

**Date:** {{date}}
**Framework:** {{MEDDPICC / BANT / Lightweight}}
**Deal size estimate:** {{amount or "Unknown"}}

### Scorecard

{{Completed scoring table with evidence}}

### Recommendation: {{GO / CONDITIONAL GO / NO-GO}}

- **Deal score:** {{X}} Green / {{Y}} Yellow / {{Z}} Red
- **Confidence:** {{High / Medium / Low}}
- **Biggest risk:** {{dimension and why}}
- **De-risk action:** {{specific next step}}
- **Expected close timeline:** {{estimate}}
- **Pipeline stage:** {{recommended stage}}

### Deal Strategy Notes
{{If Go or Conditional Go}}

---
*Qualified using /deal-qualification-framework on {{date}}*
```
