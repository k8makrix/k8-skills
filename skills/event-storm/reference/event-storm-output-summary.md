# Event Storming output summary

The deliverable from Step 5 of [`/event-storm`](../SKILL.md) without the sticky note legend. The tables and columns are the same as in [`event-storm-template.md`](event-storm-template.md); use that one when the reader needs the legend.

## Event Storming: (Domain/Process Name)

**Date:** (date)
**Participants:** (list of participants and roles)
**Scope:** (what was mapped -- full process or specific slice)
**Session format:** (in-person / virtual)

### Domain Events (timeline order)

| # | Event | Command | Actor | External System | Policy | Notes |
|---|-------|---------|-------|-----------------|--------|-------|
| 1 | (Event name -- past tense) | (Triggering command) | (Who triggered it) | (System involved) | (Rule applied) | (Additional context) |

### Bounded Contexts

| Context | Key Events | Ubiquitous Language | Owner/Team | Notes |
|---------|-----------|---------------------|------------|-------|
| (Context name) | (Events in this context) | (Key domain terms) | (Responsible team) | (Scope notes) |

### Thin Slices

| Slice | Path (events in order) | Business Objective | Type | Priority |
|-------|------------------------|-------------------|------|----------|
| (Name) | Event A → Event B → Event C | (What this accomplishes) | Happy path / Alternate / Exception | High/Med/Low |

### Hot Spots

| Issue | Location | Impact | Type | Notes |
|-------|----------|--------|------|-------|
| (Pain point or question) | (Which context/event) | High/Med/Low | Pain point / Question / Risk / Missing info | (Details) |

### Communication Patterns

| From | To | Type | Trigger | Payload | Notes |
|------|----|------|---------|---------|-------|
| (Context A) | (Context B) | Sync / Async | (What triggers it) | (What data flows) | (Constraints) |

### Open Questions

- (Question about the domain)
- (Question about scope)
- (Question needing follow-up with specific stakeholder)

### Next Steps

- [ ] Review bounded contexts with (stakeholder)
- [ ] Validate happy path thin slice
- [ ] Schedule a Boris modeling session
- [ ] Resolve hot spots: (list critical ones)
