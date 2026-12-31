---
name: snap-document
description: >-
  Document each bounded context in six categories (APIs, data, external
  systems and UI, pub/sub events, stories, risks), find the gaps between
  contexts and build one backlog. Use when you have a Boris model or
  identified bounded contexts and need an implementation plan. Triggers:
  "SNAP", "bounded context docs", "API docs", "integration map".
status: experimental
updated: 2026-12-24
category: Engineering
version: 1.0.0
license: MIT
distribution: public
tags: [documentation, capture, quick-reference]
---

# /snap-document -- Document APIs, data, integrations, events, stories, and risks per bounded context [Experimental]

Use this when you have a Boris model (or at minimum, identified bounded contexts) and need to capture detailed architecture information for each context. SNAP documents the six categories that turn a conceptual model into an actionable implementation plan: APIs, Data, External Systems/UI, Pub/Sub Events, Stories and Risks. You walk away with one SNAP sheet per context, a gap list across contexts and a consolidated backlog.

**Framework attribution:** SNAP comes from the [Swift Method](https://blogs.vmware.com/tanzu/swift-method/), developed by Shaun Anderson and others at Pivotal, later VMware Tanzu Labs.

> **Related skills:** Follows [`/event-storm`](../event-storm/SKILL.md) (first stage: domain events and bounded contexts) and [`/boris-model`](../boris-model/SKILL.md) (previous stage: service relationships). Chained by [`/architecture-discovery`](https://k8mak.com/skills/architecture-discovery/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills), the skill set for all three stages. Feeds [`/story-write`](https://k8mak.com/skills/story-write/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills), which fleshes out individual stories from the SNAP backlog.

## You provide

- `{{boris_outputs}}`: services, interactions, API candidates and open questions from the Boris model. When running as part of `/architecture-discovery`, these carry forward automatically.
- `{{contexts}}`: the bounded contexts to document: all of them, or a specific subset.
- `{{depth}}`: full SNAP (all 6 categories) or focused (APIs + Data + Risks only).
- `{{backlog_destination}}` (optional): Linear, Jira, Notion, or kept in markdown.
- `{{output_destination}}`: conversation only, Miro, Notion, or file.

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing. When running inside [`/architecture-discovery`](https://k8mak.com/skills/architecture-discovery/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills), the Boris outputs from [`/boris-model`](../boris-model/SKILL.md) carry forward.

### Step 2: Create SNAP sheets

For each bounded context, ask these questions. The answers fill the sections of [`reference/snap-template.md`](reference/snap-template.md) in Step 3.

**APIs:**
- What APIs must this context expose?
- Who are the consumers?
- What are the key operations (CRUD, search, workflow)?

**Data:**
- What data does this context own?
- What are the key entities and their relationships?
- What data does it NOT own but needs access to?

**External Systems / UI:**
- Does this context integrate with external systems?
- Does it expose a user interface?
- What protocols or standards are required?

**Pub/Sub (Events):**
- What events does this context publish?
- What events does it subscribe to?
- What happens if an event is missed or delayed?

**Stories:**
- What backlog work items emerge from this context?
- What's the first thin slice to implement?
- What spikes or investigations are needed?

**Risks:**
- What architectural risks exist?
- What delivery risks (skills, timeline, dependencies)?
- What unknowns need to be resolved before implementation?

### Step 3: Generate SNAP sheets

Use the [SNAP template](reference/snap-template.md) to produce one sheet per bounded context: domain, owner, source (Boris model and date), then a table for each of APIs, Data, External Systems / UI, Pub/Sub Events, Stories and Risks. A short form with the minimum columns is in [`reference/snap-sheet-short.md`](reference/snap-sheet-short.md). Repeat the template for each bounded context.

### Step 4: Identify gaps

After completing all SNAP sheets, read across them (the APIs, Data, Pub/Sub Events and Stories tables of [`reference/snap-template.md`](reference/snap-template.md)) and explicitly list:
- APIs referenced by consumers but not yet defined by providers
- Data claimed by multiple contexts (ownership conflicts)
- Events published but not consumed (dead letters)
- Events consumed but not published (missing producers)
- Stories with unresolved dependencies

### Step 5: Generate consolidated backlog

Collect all stories from the Stories table of every SNAP sheet ([`reference/snap-template.md`](reference/snap-template.md)) into a single prioritized backlog:

| # | Story | Context | Priority | Dependencies | Notes |
|---|-------|---------|----------|--------------|-------|
| 1 | (Story) | (Context) | (Priority) | (Deps) | (Notes) |

### Step 6: Push to backlog tool (optional)

If the user named a backlog destination in Step 1, show them the backlog first and push only on their go-ahead:

- **Linear:** use `CreateIssue` for each story, with labels for the bounded context.
- **Notion:** use `notion-create-pages` with a database parent for a structured backlog.
- **Miro:** use `table_create` for the consolidated backlog table.
- **File:** save to `./output/snap/(domain-name)-snap.md`.

The Miro and Notion tool names above depend on which server you have connected. Use the matching tool yours exposes.

### Step 7: Review

Ask the user, before any story goes on to [`/story-write`](https://k8mak.com/skills/story-write/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills):
- Are there SNAP categories with too many unknowns?
- Should any bounded context be split further?
- Which stories should be tackled first?
- Are the risks acceptable, or do any need immediate spikes?
- Is this ready for team review, or do we need another pass?

## Output contract

| Format | Location | Notes |
|--------|----------|-------|
| Markdown | Conversation or saved file | Always produced. Source of truth. |
| Linear | User's Linear workspace | Stories as issues via Linear MCP. |
| Notion page | User's specified Notion location | Via Notion MCP. |
| Miro table | User's specified Miro board | Via Miro MCP. |
| File | `./output/snap/(domain)-snap.md` | Local file. |

- [ ] There is exactly one SNAP sheet per bounded context, covering all six categories (or APIs, Data and Risks for a focused run).
- [ ] Every API describes what it does, not how it's built.
- [ ] Every data entity has exactly one owning context; any double claim is listed as a gap.
- [ ] Every story is actionable ("Create POST /orders endpoint with validation", not "Implement Order Service").
- [ ] Every risk has a proposed mitigation, even if it is "needs investigation".
- [ ] The gap list covers undefined APIs, ownership conflicts, dead-letter events, missing producers and unresolved dependencies.
- [ ] Assumptions on medium-tolerance topics carry `[ASSUMED]`; low-tolerance topics were asked, not assumed.
- [ ] Nothing went to Linear, Notion or Miro before the user saw the backlog and said go.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Writing guidelines

- **One SNAP sheet per bounded context:** don't combine contexts into a single sheet.
- **APIs are contracts, not implementations:** describe what the API does, not how it's built.
- **Data ownership must be explicit:** every entity has exactly one owning context. If two contexts claim ownership, that's a gap to resolve.
- **Stories should be actionable:** "Implement Order Service" is too vague. "Create POST /orders endpoint with validation" is actionable.
- **Risks are not complaints:** every risk should have a proposed mitigation, even if it's "needs investigation."

## Uncertainty policy

| Topic | Tolerance | Action |
|-------|-----------|--------|
| API contract details (endpoints, payloads) | Low | STOP and ask: wrong contracts create integration failures |
| Data ownership per bounded context | Low | STOP and ask: ambiguous ownership causes data consistency bugs |
| Story scope and acceptance criteria | Medium | Assume + flag [ASSUMED]: stories are refined during backlog grooming |
| Risk severity and mitigation | Medium | Assume + flag [ASSUMED]: team triages during review |
| Integration event schemas | Medium | Assume + flag [ASSUMED]: schemas evolve, direction matters more |
| Story priority ordering | High | Best guess: backlog is a starting point for team discussion |

**Default:** STOP and ask when a topic is not listed above.

## Ruled out

- Never combine bounded contexts into a single SNAP sheet.
- Never describe how an API is built in place of what it does.
- Never leave an entity with two owners unflagged.
- Never write a story as vague as "Implement Order Service".
- Never log a risk without a mitigation.
- Never assume API contract details or data ownership; stop and ask.

## Not covered

- Discovering domain events and bounded contexts: use [`/event-storm`](../event-storm/SKILL.md).
- Modelling how services interact: use [`/boris-model`](../boris-model/SKILL.md).
- Running all three stages as one skill set: use [`/architecture-discovery`](https://k8mak.com/skills/architecture-discovery/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Writing out individual stories in full: use [`/story-write`](https://k8mak.com/skills/story-write/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Developer-facing API reference and guides beyond architecture contracts: use `/api-docs-design`.

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
