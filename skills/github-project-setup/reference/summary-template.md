# Setup summary template

```
## GitHub Project Setup Summary

**Repository:** {{owner/repo}}
**Project board:** {{project URL}} (if created)

### Milestones ({{count}})
| # | Milestone | Due date | Issues |
|---|-----------|----------|--------|
| 1 | {{title}} | {{date or "--"}} | {{count}} |

### Issues ({{total count}})
| # | Title | Type | Milestone | Priority |
|---|-------|------|-----------|----------|
| 1 | {{title}} | feature | {{milestone}} | P2 |

### Labels created
- {{new labels, if any}}

### Manual setup needed
- [ ] Configure project board views (Board, Table, Roadmap)
- [ ] Assign column mappings for Status field
- [ ] Add collaborators to repository (if needed)
- [ ] Set up branch protection rules (if needed)
```
