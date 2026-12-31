# Boris model output (summary form)

## Boris Model: (Domain/System Name)

**Date:** (date)
**Source:** Event Storming session (date)
**Architecture style:** (microservices / modular monolith / event-driven / hybrid)

### Services
| Service | Responsibilities | Produces Events | Consumes Events |
|---------|-----------------|-----------------|-----------------|
| (Service name) | (Key responsibilities) | (Events published) | (Events consumed) |

### Interactions
| From | To | Type | Description | Flow |
|------|----|------|-------------|------|
| (Service A) | (Service B) | Sync/Async | (What's communicated) | (Which thin slice) |

### Flow: (Happy Path Name)
```
Actor → [Service A] --sync--> [Service B] --async--> [Service C]
         (command)    (API)     (event)      (sub)     (result)
```

### Flow: (Alternate Path Name)
```
(Same format for each additional flow)
```

### Patterns Identified
| Pattern | Where | Implication |
|---------|-------|-------------|
| (e.g., Choreography) | (Which services) | (What this means for implementation) |

### API Candidates
| API | Provider | Consumer(s) | Purpose |
|-----|----------|-------------|---------|
| (API name) | (Service) | (Services) | (What it does) |

### Open Questions
- (Question about service boundaries)
- (Question about data ownership)
- (Question about communication patterns)
