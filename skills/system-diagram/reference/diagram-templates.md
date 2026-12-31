# System diagram templates

## Step 3: Mermaid patterns

**For C4 Context diagrams:**
```
graph TB
    subgraph "System Boundary"
        A["Service A<br/><i>Purpose</i>"]
        B["Service B<br/><i>Purpose</i>"]
    end
    User["Actor<br/><i>Role</i>"] -->|"Action"| A
    A -->|"Sync: API call"| B
    B -.->|"Async: Event"| C["External System<br/><i>Purpose</i>"]
```

**For C4 Container diagrams:**
```
graph TB
    subgraph "System Name"
        subgraph "Web Tier"
            WebApp["Web App<br/><i>React, TypeScript</i>"]
        end
        subgraph "API Tier"
            API["API Server<br/><i>Node.js, Express</i>"]
        end
        subgraph "Data Tier"
            DB[("Database<br/><i>PostgreSQL</i>")]
            Cache[("Cache<br/><i>Redis</i>")]
        end
    end
    WebApp -->|"HTTPS/JSON"| API
    API -->|"SQL"| DB
    API -->|"Read/Write"| Cache
```

**Notation conventions:**
- Solid arrows (`-->`) = synchronous interaction
- Dashed arrows (`-.->`) = asynchronous interaction
- Rectangles = services, applications
- Cylinders (`[(" ")]`) = data stores
- Subgraphs = boundaries (system, subsystem, trust, team)
- Labels on arrows = protocol or data description
- `<br/><i>italics</i>` = technology stack under the name

## Step 4: Diagram document

---

## System Diagram: (System Name)

**Date:** (date)
**Level:** (Context / Container / Component / Deployment)
**Perspective:** (As-is / To-be)
**Sources:** (list of input documents/sources used)
**Scope:** (full system / specific subsystem or flow)

### Diagram

```mermaid
(generated Mermaid code)
```

### Legend

| Symbol | Meaning |
|--------|---------|
| Solid rectangle | Application or service |
| Cylinder | Data store (database, cache, queue) |
| Solid arrow (`→`) | Synchronous interaction (API, RPC, HTTP) |
| Dashed arrow (`⇢`) | Asynchronous interaction (event, message, pub/sub) |
| Subgraph boundary | System, subsystem, or trust boundary |
| `[INFERRED]` tag | Element derived from indirect evidence -- verify with team |

### Components

| Component | Type | Technology | Purpose | Owner |
|-----------|------|-----------|---------|-------|
| (Name) | Service / DB / Queue / External | (Stack) | (One-line purpose) | (Team, if known) |

### Interactions

| From | To | Type | Protocol | Description |
|------|----|------|----------|-------------|
| (Component A) | (Component B) | Sync/Async | (HTTP, gRPC, Kafka, etc.) | (What data flows) |

### Boundaries

| Boundary | Contains | Notes |
|----------|----------|-------|
| (Boundary name) | (Components inside) | (Trust level, team, etc.) |

### Inferred Elements
(List any components or relationships marked `[INFERRED]` with the evidence that led to the inference and what needs verification)

### Open Questions
- (Ambiguities in the source material)
- (Missing information that would improve the diagram)
- (Boundary decisions that need team input)

---

## Step 4b: Architecture decision context

```
### Architecture decision context

| Component / Boundary | Decision | Status | Rationale summary | Trade-offs |
|---------------------|----------|--------|-------------------|-----------|
| (component name) | (ADR title or decision description) | Active / Superseded / Proposed | (why this approach was chosen) | (what was given up) |

### Constraints annotated on diagram
- (component): (constraint -- e.g., "Must remain on-prem per compliance requirement")
- (boundary): (constraint -- e.g., "Team ownership split here due to org restructure")
- (relationship): (constraint -- e.g., "Sync call required -- event-driven not viable due to consistency requirements")
```
