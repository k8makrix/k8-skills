# SNAP Template

Use one SNAP sheet per bounded context. Repeat this template for each context.

---

## SNAP: (Bounded Context Name)

**Domain:** (Parent domain or system)
**Owner:** (Team or individual responsible)
**Source:** Boris model (date)
**Status:** (New / In Progress / Complete)

---

### APIs

| API | Method | Path/Operation | Consumer(s) | Description | Status |
|-----|--------|---------------|-------------|-------------|--------|
| (API name) | GET/POST/PUT/DELETE | (Endpoint or operation) | (Who calls it) | (What it does) | Proposed / Existing / Spike needed |

**API notes:**
- (Authentication requirements)
- (Rate limiting or SLA expectations)
- (Versioning strategy)

---

### Data

| Entity | Key Attributes | Owned By | Accessed By | Constraints | Notes |
|--------|---------------|----------|-------------|-------------|-------|
| (Entity name) | (Key fields/properties) | This context | (Other contexts that read it) | (Validation rules, size limits) | (Migration notes, legacy data) |

**Data notes:**
- (Data volume estimates)
- (Retention policies)
- (Privacy/compliance requirements)

---

### External Systems / UI

| System | Integration Type | Direction | Protocol | SLA | Notes |
|--------|-----------------|-----------|----------|-----|-------|
| (System name) | API / File / Event / UI / Webhook | Inbound / Outbound / Both | REST / gRPC / GraphQL / File / SFTP | (Availability expectations) | (Rate limits, auth method) |

**UI notes:**
- (User-facing interfaces this context exposes)
- (Admin interfaces)
- (Reporting dashboards)

---

### Pub/Sub Events

| Event | Type | Direction | Payload Summary | Consumer(s) | Failure Handling |
|-------|------|-----------|-----------------|-------------|------------------|
| (Event name) | Domain / Integration | Publish / Subscribe | (Key data in payload) | (Who listens) | (Retry, DLQ, compensation) |

**Event notes:**
- (Event schema versioning approach)
- (Ordering guarantees needed)
- (Idempotency requirements)

---

### Stories

| # | Story | Priority | Estimate | Dependencies | Thin Slice | Notes |
|---|-------|----------|----------|--------------|------------|-------|
| 1 | (Story title, actionable) | High/Med/Low | S/M/L | (Blockers or prerequisites) | (Which flow) | (Context) |

**Story notes:**
- (First story to implement for this context)
- (Spikes or investigations needed before implementation)
- (Acceptance criteria patterns)

---

### Risks

| Risk | Category | Likelihood | Impact | Mitigation | Owner | Status |
|------|----------|-----------|--------|------------|-------|--------|
| (Risk description) | Architecture / Delivery / Security / Data / Integration | High/Med/Low | High/Med/Low | (Proposed mitigation) | (Who owns it) | Open / Mitigated / Accepted |

**Risk notes:**
- (Risks that need immediate spikes)
- (Risks that are acceptable for now)
- (Dependencies on other bounded contexts)

---

### Summary

- **APIs:** (count) defined, (count) need spikes
- **Data entities:** (count) owned, (count) shared
- **Events:** (count) published, (count) subscribed
- **Stories:** (count) total, (count) high priority
- **Risks:** (count) open, (count) high impact
- **Readiness:** (Ready for implementation / Needs more discovery / Blocked by [issue])
