---
name: event-storm
description: 'Prepare, facilitate and capture an Event Storming workshop: a facilitation kit, a timeline of domain events, thin slices, bounded contexts and hot spots. Use when you need to map a business process, break down a monolith or get business and engineering to agree on domain boundaries. Triggers: "event storming", "domain events", "map this process", "service boundaries", "bounded contexts".'
status: experimental
updated: 2026-12-25
category: Engineering
version: 1.0.0
license: MIT
distribution: public
tags: [architecture, facilitation, domain-modeling]
---

# /event-storm -- Facilitate an Event Storming session to discover domain events and service boundaries [Experimental]

Use this when you need to understand a business process, break down a monolith, identify domain boundaries, or create alignment between business and engineering teams. It helps you prepare, facilitate and capture the outputs of an Event Storming workshop. You walk away with a facilitation kit, a timeline of domain events, thin slices, bounded contexts with their relationships, hot spots, and the architecture decisions worth recording. Status: experimental. The Miro and FigJam output and the facilitation scripting have not been tested end to end.

**Framework attribution:** EventStorming was created by [Alberto Brandolini](https://www.eventstorming.com/).

> **Related skills:** Feeds [`/boris-model`](../boris-model/SKILL.md), the next stage. Boris modeling is a workshop technique that takes the events and bounded contexts from the storm and lays out the services behind them and the synchronous and asynchronous interactions between them, giving a notional architecture. After that comes [`/snap-document`](../snap-document/SKILL.md), the final stage, which documents APIs, data and risks per bounded context. Part of [`/architecture-discovery`](https://k8mak.com/skills/architecture-discovery/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills), the skill set that chains all three. Uses [`/facilitation-guide`](https://k8mak.com/skills/facilitation-guide/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for a session script and [`/adr-generate`](../adr-generate/SKILL.md) for formal ADRs.

## You provide

- `{{domain}}`: the business domain or process being stormed, for example "order fulfillment", "patient intake", "loan origination".
- `{{scope}}`: the full process or a specific slice.
- `{{participants}}`: who will attend: domain experts, engineers, stakeholders, analysts.
- `{{current_state}}` (optional): an existing system diagram, architecture doc or process map.
- `{{session_format}}`: in person (stickies on a wall) or virtual (Miro or FigJam).
- `{{output_destination}}`: conversation only, Miro board, FigJam, Notion, or file.

If the input is partial, proceed with what is available and list your assumptions.

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing. Apply the **Uncertainty policy** below throughout.

### Step 2: Prepare the session

Generate a facilitation kit:

1. **Sticky note legend:**
   - Orange: Domain Events (past tense, e.g., "Order Placed")
   - Blue: Commands (actions that trigger events, e.g., "Place Order")
   - Yellow: Actors (who triggers the command)
   - Pink: External Systems (systems involved)
   - Red: Hot Spots / Pain Points (problems, questions, risks)
   - Green: Read Models / Views (information needed to make decisions)
   - Purple: Policies / Business Rules (rules that react to events)
2. **Session agenda (1-2 hours):** 10 min intro, ground rules and legend; 30 min chaotic exploration (everyone adds events); 15 min enforce the timeline (order events left to right); 15 min add commands, actors and external systems; 15 min mark hot spots and pain points; 15 min identify thin slices and bounded contexts.
3. **Ground rules:** no laptops, one idea per sticky, past tense for events, no solutions yet.
4. **Distributed or async option:** for remote or timezone-spread teams, run it on a shared Miro or FigJam board and use the legend above as the board template (one sticky color per type, with the color key locked in a corner). Seed the timeline async: participants add events on their own time over a day or two, then hold a shorter live session to enforce the timeline, mark hot spots and draw bounded contexts together. Async surfaces the events; the live time resolves the disagreements.

For a full facilitation script, use [`/facilitation-guide`](https://k8mak.com/skills/facilitation-guide/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

### Step 3: Capture domain events

Guide the user through event discovery. For each event:
- Name it in past tense ("Payment Received", not "Receive Payment").
- Identify the triggering command and actor.
- Note external systems involved.
- Flag pain points with red stickies.

Organize events into a left-to-right timeline.

**AI-assisted event extraction (optional first pass).** To get past the blank canvas faster, feed the AI a narrative of the process (a transcript, a process doc, or a domain expert's written walkthrough) and ask it to extract candidate domain events in past tense. Treat the result as a draft the room corrects: the team reorders, renames, deletes and fills gaps. The AI finds the obvious events so the session spends its energy on the contested ones and the hot spots.

Note the payoff downstream: a well-formed event model (events, commands, bounded contexts, ubiquitous language) is now directly usable as LLM context for generating code, service scaffolds and multi-agent designs. The storm is both an alignment artifact and a machine-readable spec, so capture it cleanly enough to hand to a model later.

### Step 4: Identify thin slices and bounded contexts

From the event timeline:
1. **Thin slices:** identify 2-4 connected event paths that accomplish a business objective. Start with the happy path.
2. **Bounded contexts:** group related events that share a ubiquitous language and could be owned by one team.
3. **Communication patterns:** mark which interactions are synchronous (request/response) and which are asynchronous (publish/subscribe).

### Step 5: Generate the Event Storming output

Use the [event storming template](reference/event-storm-template.md) to produce the deliverable: session header, sticky note legend, domain events (with Policy and Notes), bounded contexts, thin slices (with Type and Priority), hot spots (with Type), communication patterns, open questions and next steps. [`reference/event-storm-output-summary.md`](reference/event-storm-output-summary.md) is the same structure without the legend, for when the reader already knows the colors.

### Step 6: Share and distribute (optional)

This step is optional and depends on which tools are connected. If the user requested a tool destination in Step 1 and that tool is connected, create the output there as a draft for the user to review before anyone else sees it. If the tool is not connected, keep the markdown and say so.

- **Miro:** if Miro is connected, post the event storming output there as a doc, or the events as a table.
- **FigJam:** if FigJam is connected, create a flowchart of the event timeline.
- **Notion:** if Notion is connected, create a page with the output as content.
- **File:** save to `./output/event-storming/(domain-name)-events.md`.

Where each format lands is in [`reference/output-locations.md`](reference/output-locations.md).

### Step 7: Generate bounded context output and architecture decisions

After the capture, produce architecture-ready output:

- **Bounded context detail:** for each bounded context, fill the block in [`reference/bounded-context-template.md`](reference/bounded-context-template.md): core domain events, aggregate roots, ubiquitous language, context relationships (upstream, downstream, conformist, anti-corruption layer or shared kernel, with the integration pattern) and an ownership recommendation.
- **Architecture Decision Records:** for each significant domain modeling decision, generate an ADR with [`/adr-generate`](../adr-generate/SKILL.md). Common decisions to record: why certain events were grouped into a bounded context (or split); where the context boundaries fall and the trade-offs considered; which communication patterns (sync or async) were chosen and why; where anti-corruption layers are needed between contexts.

### Step 8: Review

Ask the user:
- Are any events missing from the timeline?
- Do the bounded contexts feel right, or should we split or merge any?
- Do the aggregate roots capture the right state ownership?
- Are the context relationships and integration patterns realistic?
- Which thin slice should we validate first?
- Are there hot spots that block us from proceeding to Boris modeling ([`/boris-model`](../boris-model/SKILL.md))?

## Uncertainty policy

Stop and ask when the business process or event sequencing is unclear; wrong process means wrong events. Assume and flag `[ASSUMED]` for domain terminology, bounded context groupings and hot spot severity. Best-guess actor assignments. The full table is in [`reference/uncertainty-policy.md`](reference/uncertainty-policy.md). **Default:** STOP and ask when a topic is not listed.

## Output contract

The Markdown output is always produced and is the source of truth.

- [ ] Every event is past tense, one per row, in left-to-right timeline order, with its command, actor and external system.
- [ ] 2-4 thin slices are listed, starting with the happy path, each with its business objective, type and priority.
- [ ] Every bounded context has its key events, ubiquitous language and an owner, plus the detail block from Step 7.
- [ ] Every hot spot is a question or problem with a location, impact and type, not a fix.
- [ ] Every communication pattern is marked sync or async.
- [ ] Where two groups use different words for one concept, both are noted.
- [ ] Every medium-tolerance assumption carries `[ASSUMED]`.
- [ ] Open questions and next steps are listed.
- [ ] Significant modeling decisions are listed for ADRs.
- [ ] Anything sent to Miro, FigJam or Notion went as a draft for the user to review.
- [ ] No em-dashes.

## Ruled out

- Never name an event in anything but past tense: "Order Placed", not "Place Order" or "Placing Order".
- Never combine several things into one event.
- Never prescribe a fix in a hot spot; flag the problem.
- Never treat bounded contexts as final; they are hypotheses refined during Boris modeling, so don't over-commit.
- Never propose solutions during exploration (ground rule: no solutions yet).
- Never assume the business process or the event order; stop and ask.
- Never assume on a topic the uncertainty policy does not list; stop and ask.

## Not covered

- Translating events into service relationships: use [`/boris-model`](../boris-model/SKILL.md).
- Documenting APIs, data and risks per bounded context: use [`/snap-document`](../snap-document/SKILL.md).
- Running the whole discovery chain: use [`/architecture-discovery`](https://k8mak.com/skills/architecture-discovery/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- A minute-by-minute facilitation script: use [`/facilitation-guide`](https://k8mak.com/skills/facilitation-guide/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Formal decision records: use [`/adr-generate`](../adr-generate/SKILL.md).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
