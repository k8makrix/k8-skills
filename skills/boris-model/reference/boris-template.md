# Boris Model Template

## Boris Model: (Domain/System Name)

**Date:** (date)
**Source:** Event Storming session (date)
**Participants:** (list)
**Architecture style:** (microservices / modular monolith / event-driven / hybrid / undecided)

---

### Services

| Service | Responsibilities | Produces Events | Consumes Events | Key Data Owned |
|---------|-----------------|-----------------|-----------------|----------------|
| (Service name) | (2-3 bullet responsibilities) | (Events published) | (Events consumed) | (Primary entities) |

---

### Interactions

| # | From | To | Type | Description | Data Exchanged | Flow |
|---|------|----|------|-------------|----------------|------|
| 1 | (Service A) | (Service B) | Sync / Async | (What's communicated) | (Key data) | (Which thin slice) |

---

### Flow: (Happy Path Name)

**Business objective:** (what this flow accomplishes)
**Triggering actor:** (who starts it)

```
[Actor] → [Service A] --sync--> [Service B] --async--> [Service C]
            (command)    (API)     (event)      (sub)     (result)
```

**Steps:**
1. (Actor) triggers (command) in (Service A)
2. (Service A) calls (Service B) synchronously to (purpose)
3. (Service B) publishes (event) asynchronously
4. (Service C) consumes (event) and (action)

---

### Flow: (Alternate Path Name)

**Business objective:** (what this flow accomplishes)
**Difference from happy path:** (what varies)

```
(Same diagram format)
```

---

### Patterns Identified

| Pattern | Where | Implication | Recommendation |
|---------|-------|-------------|----------------|
| (e.g., Choreography) | (Which services) | (What this means) | (Suggested approach) |
| (e.g., Shared data) | (Which services) | (Ownership conflict) | (Resolution options) |

---

### API Candidates

| API | Provider | Consumer(s) | Purpose | Priority |
|-----|----------|-------------|---------|----------|
| (API name / endpoint) | (Service) | (Services that call it) | (What it does) | High/Med/Low |

---

### Open Questions

- (Question about service boundaries)
- (Question about data ownership)
- (Question about communication patterns)
- (Question needing stakeholder input)

---

### Next Steps

- [ ] Resolve open questions with (stakeholder)
- [ ] Validate service boundaries with engineering
- [ ] Schedule SNAP documentation session
- [ ] Create SNAP sheets for: (list bounded contexts)
