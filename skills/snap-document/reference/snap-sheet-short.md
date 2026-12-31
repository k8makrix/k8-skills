# SNAP sheet, short form

## SNAP: (Bounded Context Name)

**Domain:** (Parent domain)
**Owner:** (Team or individual)
**Source:** Boris model (date)

### APIs
| API | Method | Consumer(s) | Description | Status |
|-----|--------|-------------|-------------|--------|
| (Endpoint or operation) | GET/POST/PUT/DELETE | (Who calls it) | (What it does) | Proposed/Existing |

### Data
| Entity | Key Attributes | Owned By | Accessed By | Notes |
|--------|---------------|----------|-------------|-------|
| (Entity name) | (Key fields) | This context | (Other contexts) | (Constraints) |

### External Systems / UI
| System | Integration Type | Direction | Protocol | Notes |
|--------|-----------------|-----------|----------|-------|
| (System name) | API/File/Event/UI | Inbound/Outbound/Both | REST/gRPC/File/etc. | (Details) |

### Pub/Sub Events
| Event | Type | Direction | Payload Summary | Consumer(s) |
|-------|------|-----------|-----------------|-------------|
| (Event name) | Domain/Integration | Publish/Subscribe | (Key data) | (Who listens) |

### Stories
| Story | Priority | Estimate | Dependencies | Notes |
|-------|----------|----------|--------------|-------|
| (Story title) | High/Med/Low | S/M/L | (Blockers) | (Context) |

### Risks
| Risk | Likelihood | Impact | Mitigation | Owner |
|------|-----------|--------|------------|-------|
| (Risk description) | High/Med/Low | High/Med/Low | (Proposed mitigation) | (Who owns it) |
