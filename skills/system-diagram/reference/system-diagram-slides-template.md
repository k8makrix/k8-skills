# System Diagram Slides Template -- Marp format

**Status:** [Experimental] -- Template structure based on system diagram artifact sections. Needs validation with Marp CLI output.

Use this as the structure guide when generating PDF system diagram decks via Marp. Replace all `(placeholder)` content with actual diagram data.

---

```markdown
---
marp: true
theme: default
paginate: true
size: 16:9
---


# (System Name)

## System Architecture Diagram

**Level:** (Context / Container / Component / Deployment)
**Scope:** (Full system / specific subsystem or flow)

(Date)

---


## System Overview

(2-3 sentence summary of the system's purpose, primary users, and key capabilities. Set context before showing the diagram.)

### Sources

- (Source 1 -- e.g., "Codebase analysis of `repo-name`")
- (Source 2 -- e.g., "RFC-042: Migration to event-driven architecture")
- (Source 3 -- e.g., "Architecture review meeting 2026-03-10")

---


## Architecture Diagram

```mermaid
(generated Mermaid code -- paste the full diagram here)
```

> Diagram rendered from Mermaid syntax. See the full-resolution version in the markdown artifact.

---


## Components

<div class="columns">
<div class="col">

### Internal

| Component | Technology | Purpose |
|-----------|-----------|---------|
| (Name) | (Stack) | (One-line purpose) |
| (Name) | (Stack) | (One-line purpose) |
| (Name) | (Stack) | (One-line purpose) |

</div>
<div class="col">

### External

| System | Type | Purpose |
|--------|------|---------|
| (Name) | (API / Service / Data source) | (One-line purpose) |
| (Name) | (API / Service / Data source) | (One-line purpose) |

</div>
</div>

---


## Interactions & Data Flows

| From | To | Type | Protocol | Description |
|------|----|------|----------|-------------|
| (Component A) | (Component B) | Sync | (HTTP / gRPC) | (What data flows) |
| (Component A) | (Component C) | Async | (Kafka / SQS) | (What data flows) |
| (Component B) | (Component D) | Sync | (SQL) | (What data flows) |

### Boundaries

| Boundary | Contains | Notes |
|----------|----------|-------|
| (System boundary) | (Components inside) | (Trust level, team ownership) |
| (Subsystem boundary) | (Components inside) | (Bounded context name) |

---


## Inferred Elements & Open Questions

<div class="columns">
<div class="col">

### Inferred elements

- **(Element 1)** `[INFERRED]` -- (evidence and what needs verification)
- **(Element 2)** `[INFERRED]` -- (evidence and what needs verification)
- **(Element 3)** `[INFERRED]` -- (evidence and what needs verification)

</div>
<div class="col">

### Open questions

- (Ambiguity 1 -- what's unclear and who can clarify)
- (Ambiguity 2 -- missing information that would improve accuracy)
- (Ambiguity 3 -- boundary decision needing team input)

</div>
</div>

---


## Legend

| Symbol | Meaning |
|--------|---------|
| Solid rectangle | Application or service |
| Cylinder | Data store (database, cache, queue) |
| Solid arrow (→) | Synchronous interaction (API, RPC, HTTP) |
| Dashed arrow (⇢) | Asynchronous interaction (event, message, pub/sub) |
| Subgraph boundary | System, subsystem, or trust boundary |
| `[INFERRED]` tag | Element derived from indirect evidence -- verify with team |

---


# (System Name)

**Level:** (Context / Container / Component / Deployment)

Components: (count) · Interactions: (count) · Boundaries: (count)
Inferred elements: (count) -- verify with engineering team

Last updated: (Date)
```

---

## Template notes

- **8 slides total**: Title → Overview → Diagram → Components → Interactions → Inferred & Questions → Legend → Summary Card
- **Slide 1 (title)**: Sets the C4 level and scope. Communicates what abstraction the audience is seeing.
- **Slide 2 (overview)**: System purpose and input sources. Establishes credibility of the diagram.
- **Slide 3 (diagram)**: The Mermaid diagram. Note: Marp renders Mermaid natively if the `@marp-team/marp-cli` version supports it. If not, include a screenshot or describe the diagram textually.
- **Slide 4 (components)**: Two-column layout. Left: internal components. Right: external systems.
- **Slide 5 (interactions)**: Table of all data flows and boundaries. Critical for engineering audiences.
- **Slide 6 (inferred & questions)**: Two-column layout. Left: elements needing verification. Right: open questions. This slide drives the review conversation.
- **Slide 7 (legend)**: Notation reference. Include on every deck -- audiences may not know C4/Mermaid conventions.
- **Slide 8 (closing)**: Summary card with counts. Useful as a standalone reference slide.

## Customization

- **Add slides** for systems with more than 6 components -- split internal/external across multiple slides.
- **Remove the legend slide** if presenting to a technical audience already familiar with the notation.
- **Swap to executive version**: Remove interactions table and inferred elements, keep only overview + diagram + summary.
- **Swap to engineering version**: Expand interactions table with request/response payloads and error handling notes.

## Diagram rendering note

Marp's Mermaid support depends on CLI version. If the Mermaid code block doesn't render in the PDF:
1. Render the Mermaid diagram separately (e.g., via mermaid.live or the FigJam path)
2. Take a screenshot
3. Embed the screenshot in the slide using `!System diagram`
