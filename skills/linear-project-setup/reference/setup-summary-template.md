# Linear project setup summary template

Used by Step 7 of [`/linear-project-setup`](../SKILL.md). Present the complete setup as a summary table:

```
## Linear Project Setup Summary

**Project:** {{name}} -- {{Linear URL}}
**Team:** {{team name}}
**Lead:** {{lead or "unassigned"}}

### Milestones ({{count}})
| # | Milestone | Target date | Issues |
|---|-----------|-------------|--------|
| 1 | {{name}} | {{date or "--"}} | {{count}} |
| 2 | ... | ... | ... |

### Issues ({{total count}})
| # | Title | Type | Milestone | Priority |
|---|-------|------|-----------|----------|
| 1 | {{title}} | Feature | {{milestone}} | Normal |
| 2 | ... | ... | ... | ... |

### Labels created
- {{label 1}}, {{label 2}}, ...
```

Ask:
> "Here's everything I set up in Linear. Anything to change? If it looks good, I can also:
> - Set up the Claude project for this engagement (`/claude-project-setup`)
> - Generate a tool setup guide for the team (`/tool-setup`)
> - Register this in your project registry (`/project-setup`)"
