# White-space analysis output template

```
# White-Space Analysis: {{process name}}

## Summary
- **Total elapsed time:** {{days/weeks}}
- **Total active effort:** {{hours}}
- **White-space ratio:** {{%}}
- **Number of handoffs:** {{count}}
- **Hotspot count:** {{steps with ratio > 0.80}}

## The headline
{{One sentence that makes the white space impossible to ignore. Example: "Site activation takes 167 days, but only 20-40 hours of that is someone actually working. The other 160+ days, the work is just sitting somewhere."}}

## Heat map
[Table from Step 3]

## Handoff friction catalog
[For each hotspot: root cause, intervention type, estimated time savings, feasibility]

## Prioritized interventions
| Rank | Intervention | Target Step | Estimated Savings | Feasibility | Dependencies |
|------|-------------|-------------|-------------------|-------------|--------------|
| 1 | {{intervention}} | {{step}} | {{days}} | Easy/Med/Hard | {{what's needed}} |

## What we're NOT changing
[Steps where the white space is legitimate -- regulatory requirements, necessary review periods, appropriate approval gates. Not every queue is a problem.]
```
