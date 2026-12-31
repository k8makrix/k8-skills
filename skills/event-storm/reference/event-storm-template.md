# Event Storming Template

## Event Storming: (Domain/Process Name)

**Date:** (date)
**Participants:** (list of participants and roles)
**Scope:** (what was mapped -- full process or specific slice)
**Session format:** (in-person / virtual)

---

### Sticky Note Legend

| Color | Meaning | Example |
|-------|---------|---------|
| Orange | Domain Event (past tense) | "Order Placed" |
| Blue | Command (action) | "Place Order" |
| Yellow | Actor (who) | "Customer" |
| Pink | External System | "Payment Gateway" |
| Red | Hot Spot / Pain Point | "Timeout during peak" |
| Green | Read Model / View | "Order Summary" |
| Purple | Policy / Business Rule | "Orders over $500 require approval" |

---

### Domain Events (timeline order)

| # | Event | Command | Actor | External System | Policy | Notes |
|---|-------|---------|-------|-----------------|--------|-------|
| 1 | (Event name -- past tense) | (Triggering command) | (Who triggered it) | (System involved) | (Rule applied) | (Additional context) |
| 2 | | | | | | |
| 3 | | | | | | |

---

### Bounded Contexts

| Context | Key Events | Ubiquitous Language | Owner/Team | Notes |
|---------|-----------|---------------------|------------|-------|
| (Context name) | (Events in this context) | (Key domain terms) | (Responsible team) | (Scope notes) |

---

### Thin Slices

| Slice | Path (events in order) | Business Objective | Type | Priority |
|-------|------------------------|-------------------|------|----------|
| (Name) | Event A → Event B → Event C | (What this accomplishes) | Happy path / Alternate / Exception | High/Med/Low |

---

### Hot Spots

| Issue | Location | Impact | Type | Notes |
|-------|----------|--------|------|-------|
| (Pain point or question) | (Which context/event) | High/Med/Low | Pain point / Question / Risk / Missing info | (Details) |

---

### Communication Patterns

| From | To | Type | Trigger | Payload | Notes |
|------|----|------|---------|---------|-------|
| (Context A) | (Context B) | Sync / Async | (What triggers it) | (What data flows) | (Constraints) |

---

### Open Questions

- (Question about the domain)
- (Question about scope)
- (Question needing follow-up with specific stakeholder)

---

### Next Steps

- [ ] Review bounded contexts with (stakeholder)
- [ ] Validate happy path thin slice
- [ ] Schedule a Boris modeling session (the follow-on workshop that lays out the services behind these events and how they interact; see [`/boris-model`](../../boris-model/SKILL.md))
- [ ] Resolve hot spots: (list critical ones)
