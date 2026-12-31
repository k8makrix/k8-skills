# Build vs buy templates

## Step 6: Scored comparison matrix

```markdown
# Build vs Buy vs Adopt -- {{capability_name}}

## Evaluation date: {{date}}
## Decision maker: {{name/role}}

| Criterion | Weight | Build | Buy | Adopt (OSS) |
|---|---|---|---|---|
| Initial implementation cost | {{w}} | {{score}}/5 | {{score}}/5 | {{score}}/5 |
| Ongoing cost (3-year TCO) | {{w}} | {{score}}/5 | {{score}}/5 | {{score}}/5 |
| Time to value | {{w}} | {{score}}/5 | {{score}}/5 | {{score}}/5 |
| Customizability | {{w}} | {{score}}/5 | {{score}}/5 | {{score}}/5 |
| Team expertise required | {{w}} | {{score}}/5 | {{score}}/5 | {{score}}/5 |
| Vendor lock-in risk | {{w}} | {{score}}/5 | {{score}}/5 | {{score}}/5 |
| Security/compliance | {{w}} | {{score}}/5 | {{score}}/5 | {{score}}/5 |
| Maintenance burden | {{w}} | {{score}}/5 | {{score}}/5 | {{score}}/5 |
| Scalability | {{w}} | {{score}}/5 | {{score}}/5 | {{score}}/5 |
| **Weighted total** | | **{{total}}** | **{{total}}** | **{{total}}** |

## 3-Year TCO comparison
| | Build | Buy | Adopt |
|---|---|---|---|
| Year 1 | {{$}} | {{$}} | {{$}} |
| Year 2 | {{$}} | {{$}} | {{$}} |
| Year 3 | {{$}} | {{$}} | {{$}} |
| **Total** | **{{$}}** | **{{$}}** | **{{$}}** |

## Key differentiators
{{What makes each option stand out, positive and negative}}
```

## Step 7: Recommendation

```markdown
## Recommendation

**Recommended option:** {{Build / Buy / Adopt}}

**Rationale:** {{2-3 sentences explaining why this option wins}}

**Honest tradeoffs:** {{What you're giving up by choosing this option}}

**Key risk to watch:** {{The single biggest risk with this choice}}

**Revisit triggers:** Re-evaluate this decision if:
- {{Condition 1, e.g., "team grows beyond 20 engineers"}}
- {{Condition 2, e.g., "vendor raises prices more than 20% at renewal"}}
- {{Condition 3, e.g., "the OSS project loses its primary maintainer"}}

**Cost of switching later:** {{What it would take to reverse this decision}}
```
