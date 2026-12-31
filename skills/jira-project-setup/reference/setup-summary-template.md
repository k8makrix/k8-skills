# Jira project setup summary template

Used by Step 7 of [`/jira-project-setup`](../SKILL.md). Present the complete setup:

```
## Jira Project Setup Summary

**Project:** {{name}} ({{key}}) -- {{Jira URL}}
**Board:** {{Scrum/Kanban}}

### Epics ({{count}})
| # | Key | Epic | Issues |
|---|-----|------|--------|
| 1 | {{PROJ-1}} | {{name}} | {{count}} |
| 2 | ... | ... | ... |

### Issues ({{total count}})
| # | Key | Title | Type | Epic | Priority |
|---|-----|-------|------|------|----------|
| 1 | {{PROJ-2}} | {{title}} | Story | {{Epic name}} | Medium |
| 2 | ... | ... | ... | ... | ... |

### Components
- {{component 1}}, {{component 2}}, ...

### Confluence (if created)
| Page | Epic | URL |
|------|------|-----|
| PRD: {{Epic name}} | {{PROJ-1}} | {{URL}} |

### Manual setup needed
- [ ] Configure board columns and swimlanes
- [ ] Set sprint length (if Scrum)
- [ ] Add team members to project
- [ ] Configure notifications
```

Offer companion skills (same as `/linear-project-setup` Step 7).
