---
name: boris-model
description: >-
  Translate Event Storming outputs into a Boris model: services, the sync and
  async interactions between them, traced flows, patterns and API candidates.
  Use when you have domain events, bounded contexts and thin slices and need a
  notional architecture. Triggers: "boris", "service relationships", "domain
  interactions", "API contracts", "model services from event storming".
status: experimental
updated: 2026-12-24
category: Engineering
version: 1.0.0
license: MIT
distribution: public
tags: [domain-modeling, architecture, engineering]
---

# /boris-model -- Model service relationships and domain interactions from Event Storming outputs [Experimental]

Use this when you have Event Storming outputs (domain events, bounded contexts, thin slices) and need to translate them into a notional system architecture showing how services interact. You walk away with a Boris model: services with what they produce and consume, labeled interactions, traced flows, emerging patterns, API candidates and open questions. Boris focuses on relationships between components, not implementation details.

**Framework attribution:** [Boris](https://blogs.vmware.com/tanzu/boris/) comes from the [Swift Method](https://blogs.vmware.com/tanzu/swift-method/), developed by Shaun Anderson and others at Pivotal, later VMware Tanzu Labs. It builds on [Alberto Brandolini's EventStorming](https://www.eventstorming.com/) method for collaborative domain discovery.

> **Related skills:** Follows [`/event-storm`](../event-storm/SKILL.md), the previous stage, which discovers domain events and bounded contexts. Feeds [`/snap-document`](../snap-document/SKILL.md), the next stage, which documents APIs, data and risks per bounded context. Part of [`/architecture-discovery`](https://k8mak.com/skills/architecture-discovery/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills), the skill set that chains all three stages.

## You provide

- `{{event_storming_outputs}}`: domain events, bounded contexts, thin slices and hot spots. If running as part of `/architecture-discovery`, these carry forward automatically.
- `{{architecture_style}}`: microservices, modular monolith, event-driven, or undecided.
- `{{happy_path}}`: which thin slice to walk through first.
- `{{session_format}}`: collaborative workshop or async documentation.
- `{{output_destination}}`: conversation only, Miro, FigJam, Notion, or file.

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing. Apply the **Uncertainty policy** below throughout.

### Step 2: Set up the Boris board

For each bounded context from `/event-storm`, create a service node:

1. **Service name:** use the bounded context name.
2. **Key responsibilities:** what this service owns (2-3 bullet points).
3. **Domain events it produces:** events this service publishes.
4. **Domain events it consumes:** events this service subscribes to.

Arrange services spatially: related services near each other, external systems at the edges.

### Step 3: Walk the happy path

Take the first thin slice, `{{happy_path}}`, and trace it through the Boris diagram:

1. Start with the triggering actor or command.
2. For each step, identify which service handles it; whether the interaction is **synchronous** (API call, request/response) or **asynchronous** (event, publish/subscribe); and what data flows between services.
3. Draw arrows between services with labels: solid arrows for synchronous (API calls), dashed arrows for asynchronous (events).
4. Note where the flow crosses bounded context boundaries.

### Step 4: Walk additional flows

Repeat Step 3 for each thin slice: alternate paths, exception paths, error and compensation flows. Use different colors or annotations to distinguish flows on the same diagram.

### Step 5: Identify emerging patterns

As flows accumulate, call out:
- **Orchestration vs. choreography:** is there a central coordinator, or do services react to events independently?
- **Shared data concerns:** where do two services need the same data?
- **Chatty interactions:** where are there too many synchronous calls?
- **Single points of failure:** which service appears in every flow?
- **API candidates:** which service-to-service interactions imply formal APIs?

### Step 6: Generate the Boris model output

Use the [Boris template](reference/boris-template.md) to produce the deliverable. The summary form the skill used inline (services, interactions, one block per flow, patterns, API candidates, open questions) is in [`reference/boris-output-summary.md`](reference/boris-output-summary.md).

### Step 7: Share and distribute (optional)

If the user requested a tool destination, create it as a draft for the user to review before anyone else sees it:

- **Miro:** use `doc_create` for the model document, or `diagram_create` for a visual service diagram.
- **FigJam:** use `generate_diagram` to create a flowchart showing service interactions.
- **Notion:** use `notion-create-pages` with the output as content.
- **File:** save to `./output/boris/(domain-name)-boris.md`.

The Miro and Notion tool names above depend on which server you have connected. Use the matching tool yours exposes.

| Format | Location | Notes |
|--------|----------|-------|
| Markdown | Conversation or saved file | Always produced. Source of truth. |
| Miro doc/diagram | User's specified Miro board | Via Miro MCP. |
| FigJam diagram | FigJam | Service interaction flowchart. |
| Notion page | User's specified Notion location | Via Notion MCP. |
| File | `./output/boris/(domain)-boris.md` | Local file. |

### Step 8: Review

Ask the user:
- Do the service boundaries feel right?
- Are there services that should be split or merged?
- Which synchronous calls should actually be asynchronous?
- Are we ready to move to SNAP documentation ([`/snap-document`](../snap-document/SKILL.md)), or do we need another modeling pass?

## Uncertainty policy

| Topic | Tolerance | Action |
|-------|-----------|--------|
| Service boundaries and ownership | Low | STOP and ask -- wrong boundaries create wrong architecture |
| Data flow direction between services | Low | STOP and ask -- sync vs. async affects system design fundamentally |
| Interaction type (command/query/event) | Medium | Assume + flag [ASSUMED] -- team validates during flow walkthroughs |
| Service naming | Medium | Assume + flag [ASSUMED] -- names evolve, consistency matters more |
| Shared data ownership resolution | Medium | Assume + flag [ASSUMED] -- flag as design decision for team |
| Non-functional requirements per service | High | Best guess -- SNAP documentation captures details |

**Default:** STOP and ask when a topic is not listed above.

## Output contract

The Markdown model is always produced and is the source of truth.

- [ ] Every bounded context has a service with 2-3 responsibilities, events produced and events consumed.
- [ ] Every interaction is labeled with what flows and whether it is sync or async, and names its thin slice.
- [ ] The happy path and every other thin slice has its own flow block.
- [ ] Patterns, API candidates and open questions are each listed, or stated as none.
- [ ] Shared data is flagged explicitly as a design decision.
- [ ] Every medium-tolerance assumption carries `[ASSUMED]`.
- [ ] No database, framework or deployment detail appears.
- [ ] Anything sent to Miro, FigJam or Notion went as a draft for the user to review.
- [ ] No em-dashes.

## Writing guidelines

- **Boris shows relationships, not implementation.** Don't specify databases, frameworks or deployment details.
- **Label every arrow.** Unlabeled connections create confusion. State what flows and whether it's sync or async.
- **Walk flows, don't draw architecture.** The diagram emerges from tracing real scenarios, not from drawing boxes first.
- **Services are hypotheses.** Boris is a conceptual model. Service boundaries will evolve during SNAP and implementation.
- **Flag shared data explicitly.** If two services both need "customer data," that's a design decision worth highlighting.

## Ruled out

- Never specify databases, frameworks or deployment details.
- Never leave an arrow unlabeled.
- Never draw boxes first; the diagram comes from walking flows.
- Never assume service boundaries, ownership or data flow direction; stop and ask.
- Never assume on a topic the uncertainty policy does not list; stop and ask.

## Not covered

- Discovering domain events and bounded contexts: use [`/event-storm`](../event-storm/SKILL.md).
- Documenting APIs, data and risks per bounded context: use [`/snap-document`](../snap-document/SKILL.md).
- Running the whole discovery chain: use [`/architecture-discovery`](https://k8mak.com/skills/architecture-discovery/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- A polished system diagram for a wider audience: use [`/system-diagram`](../system-diagram/SKILL.md).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
