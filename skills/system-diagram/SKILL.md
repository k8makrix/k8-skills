---
name: system-diagram
description: >-
  Generate a high-level architecture or system diagram in Mermaid from a
  codebase, RFC, transcript or existing diagram, with optional FigJam, Miro,
  PDF or Gamma export. Use when a team needs a shared visual of how a system
  fits together. Triggers: "architecture diagram", "system overview", "C4",
  "component diagram".
status: experimental
updated: 2026-12-24
category: Engineering
version: 1.0.0
license: MIT
distribution: public
tags: [architecture, documentation, engineering]
---

# /system-diagram -- Generate a high-level architecture or system diagram from diverse inputs [Experimental]

Use this when you need a shared visual of system architecture, from a codebase overview, RFC, meeting transcript, existing diagram, or a mix of all four. You walk away with a C4-style or box-and-arrow diagram rendered in Mermaid syntax, with component, interaction and boundary tables, open questions, and optional export to FigJam, Miro, PDF or Gamma.

> **Related skills:** Takes input from [`/event-storm`](../event-storm/SKILL.md) (domain event discovery, upstream), [`/repository-discovery`](https://k8mak.com/skills/repository-discovery/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) (services mapped to repositories) and [`/codependency-analyzer`](https://k8mak.com/skills/codependency-analyzer/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) (code dependencies). Use [`/boris-model`](../boris-model/SKILL.md) instead for process-oriented service relationship modeling from Event Storming. Pairs with [`/snap-document`](../snap-document/SKILL.md) for detailed API and data documentation per bounded context. [`/architecture-discovery`](https://k8mak.com/skills/architecture-discovery/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) is the full discovery skill set (Event Storm, Boris, SNAP).

## You provide

- `{{input_sources}}`: one or more of a codebase overview or file tree; an RFC, ADR or design document; a meeting transcript or conversation notes; an existing diagram (text description, image or Mermaid code); a verbal description of the system.
- `{{level}}`: the C4 abstraction level. **Context** (default): the system and its external actors and dependencies. **Container**: applications, data stores and their interactions within one system. **Component**: internal structure of a single container. **Deployment**: infrastructure and deployment topology.
- `{{focus}}`: the whole system (default), or a specific subsystem or flow.
- `{{notation}}`: C4 style (recommended, default), box-and-arrow, or sequence diagram.
- `{{perspective}}`: as-is (current state, default) or to-be (future state or proposed solution). To-be adds proposed changes, migration considerations and decision rationale.
- `{{visual_output}}` (optional): markdown only (default), FigJam diagram, Miro board, PDF slide deck via Marp, Google Slides via Gamma, or any combination.

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing. Default to Context level, full system, C4 style, markdown only.

### Step 2: Extract system elements

From `{{input_sources}}`, identify:
- **Actors and external systems:** users, roles or personas that interact with the system; external services, APIs, third-party integrations; data sources and sinks outside the system boundary.
- **Internal components:** applications, services, microservices; databases, caches, message queues; batch jobs, scheduled tasks, background workers.
- **Relationships:** synchronous calls (API, RPC, HTTP); asynchronous messaging (events, queues, pub/sub); data flows (reads, writes, replication); dependencies (uses, depends on, authenticates via).
- **Boundaries:** system boundary (what's "ours" vs. external); subsystem or bounded context boundaries; trust boundaries (internal network vs. public); team ownership boundaries (if known).

For each element, capture its **name** (clear, consistent label), **technology** (language, framework or platform, if known), **purpose** (one line) and **relationships** (what it connects to and how). Flag any element with `[INFERRED]` if it came from indirect evidence rather than explicit documentation.

If `{{perspective}}` is to-be, also identify proposed new, modified and deprecated components, tagged `[NEW]`, `[MODIFIED]` or `[DEPRECATED]`.

### Step 3: Compose the Mermaid diagram

Generate the diagram in Mermaid syntax for the selected level and notation, using the C4 Context and Container patterns and the notation conventions in [`reference/diagram-templates.md`](reference/diagram-templates.md): solid arrows for synchronous, dashed for asynchronous, cylinders for data stores, subgraphs for boundaries, a label on every arrow, and the technology stack in italics under the name.

If `{{perspective}}` is to-be, use dashed subgraph borders or a style annotation for proposed or new components vs. existing. After the diagram, add **Proposed Changes** (what is new, modified or deprecated and why), **Migration Considerations** (sequencing, data migration, cutover risks, rollback strategy) and **Decision Rationale** (each proposed change linked to the problem it solves).

### Step 4: Add the legend and metadata

Wrap the diagram in the document template in [`reference/diagram-templates.md`](reference/diagram-templates.md): date, level, perspective, sources, scope; the Mermaid block; the legend; the Components, Interactions and Boundaries tables; Inferred Elements with the evidence behind each; and Open Questions.

### Step 4b: Link to architecture decisions

For each significant component or boundary, connect it to the decision that shaped it, using the Architecture decision context table and constraint annotations in [`reference/diagram-templates.md`](reference/diagram-templates.md). If ADRs exist, reference them by ID. If they don't, flag this as an opportunity: "These decisions are currently undocumented. Consider creating ADRs for the following architectural choices: ..." (write them with [`/adr-generate`](../adr-generate/SKILL.md)).

**Architecture evolution tracking:** when the user requests a diagram update, preserve the previous version. Add a `**Version:**` field to the metadata (v1, v2 and so on), note what changed and why in a `### Change log` section, and offer a before/after comparison diagram showing what shifted.

### Step 5: Generate visual outputs (optional)

If `{{visual_output}}` goes beyond markdown, pick the matching path:
- **FigJam** (Path D): convert the Mermaid diagram to a flowchart. System diagrams map well to `graph TB` or `graph LR`, which FigJam supports natively.
- **Miro** (Path C): post the full diagram document (including tables and legend) as a Miro doc. For visual diagrams, use `diagram_create` with the Mermaid syntax.
- **PDF** (Path A): a slide deck with the diagram on one slide and the component and interaction tables on the following slides, from [`reference/system-diagram-slides-template.md`](reference/system-diagram-slides-template.md).
- **Gamma** (Path B): a presentation with the diagram as the hero visual and supporting detail slides.

Show the user what will be posted before anything goes to a shared board or deck, and post it only once they approve it. Anything that posts or sends starts as a draft.

### Step 6: Iterate

Ask the user:
- Does this capture the system accurately?
- Should I zoom into any component (from Context to Container to Component)?
- Are the `[INFERRED]` elements correct?
- Should I add or remove any boundaries?
- Want me to diagram an alternative architecture or a future-state version?

Offer to regenerate with adjustments. Each iteration appends to the same output file with a version note.

## Output contract

The markdown document is always produced and is the source of truth: in the conversation or saved to `./output/system-diagrams/(system-name)-(level)-(date).md`. A PDF goes to `./output/decks/(system-name)-system-diagram.pdf`; FigJam, Miro and Gamma outputs live in those tools.

- [ ] The diagram stays at one C4 level.
- [ ] Every arrow is labelled with what flows and how; sync and async use the stated arrow styles.
- [ ] Every element came from the inputs, or is tagged `[INFERRED]` and listed under Inferred Elements with its evidence.
- [ ] No technology is guessed; unknown stacks read "(Technology TBD)".
- [ ] The metadata, legend, Components, Interactions and Boundaries tables and Open Questions are all present.
- [ ] A to-be diagram tags `[NEW]`, `[MODIFIED]` and `[DEPRECATED]` and includes Proposed Changes, Migration Considerations and Decision Rationale.
- [ ] Significant components link to ADRs by ID, or undocumented decisions are flagged.
- [ ] An updated diagram carries a version and a change log.
- [ ] Visual exports are rendered from the Mermaid block, and nothing was posted before the user approved it.

## Writing guidelines

- **Accuracy over aesthetics.** A correct ugly diagram beats a beautiful wrong one. Flag uncertainty rather than guessing.
- **One level at a time.** Don't mix C4 levels. A Context diagram shows systems, not classes. A Container diagram shows apps, not methods.
- **Label every arrow.** Unlabeled connections are meaningless. State what flows and how.
- **Boundaries are assertions.** Drawing a boundary around components says "these belong together." Be deliberate.
- **Technology is optional.** Include the tech stack when known, but don't guess frameworks. "(Technology TBD)" is fine.
- **Mermaid first.** The Mermaid code block is the source of truth. Visual exports are rendered from it.

## Uncertainty policy

| Topic | Tolerance | Action |
|-------|-----------|--------|
| System boundary (what's in vs. out) | Low | STOP and ask: wrong boundary = wrong diagram |
| Component existence | Low | STOP and ask if not clearly evidenced in inputs |
| Interaction type (sync vs. async) | Medium | Assume + flag `[INFERRED]`; team validates |
| Technology stack per component | High | Best guess or "(TBD)"; non-critical for structure |
| Team ownership | High | Best guess or omit; not always available |
| Data flow details | Medium | Assume + flag `[INFERRED]`; verify with engineers |

**Default:** STOP and ask when a topic is not listed above.

## Ruled out

- Never mix C4 levels in one diagram.
- Never leave an arrow unlabeled.
- Never guess a framework or technology; write "(Technology TBD)".
- Never guess the system boundary or whether a component exists; stop and ask.
- Never draw a boundary carelessly; a boundary asserts that its components belong together.
- Never treat a visual export as the source of truth; it is rendered from the Mermaid block.
- Never post to a shared board or deck before the user has seen and approved the draft.

## Not covered

- Process-oriented service relationship modeling from Event Storming: use [`/boris-model`](../boris-model/SKILL.md).
- Discovering domain events: use [`/event-storm`](../event-storm/SKILL.md).
- Detailed API and data documentation per bounded context: use [`/snap-document`](../snap-document/SKILL.md).
- The full discovery sequence: use [`/architecture-discovery`](https://k8mak.com/skills/architecture-discovery/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Writing the ADRs the diagram links to: use [`/adr-generate`](../adr-generate/SKILL.md).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
