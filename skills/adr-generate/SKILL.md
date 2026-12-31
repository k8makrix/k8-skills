---
name: adr-generate
description: >-
  Document an architecture decision as an Architecture Decision Record:
  context, decision drivers, alternatives, trade-offs, consequences, follow-up
  actions and revisit triggers. Use when a team has made, or must make, an
  architecture decision and wants it durable and findable. Triggers: "ADR",
  "architecture decision record", "decision log", "technical decision",
  "alternatives analysis".
status: experimental
updated: 2026-12-24
category: Engineering
version: 1.0.0
license: MIT
distribution: public
tags: [architecture, documentation, engineering]
---

# /adr-generate -- Generate an Architecture Decision Record [Experimental]

Use this when the team has made (or needs to make) an architecture decision and wants to document it in a durable, findable format. ADRs capture the context, alternatives considered, rationale and consequences so future engineers understand *why* the system is built the way it is, not just *how*. You walk away with an ADR in the Michael Nygard format, with follow-up actions and the conditions that should reopen the decision.

> **Related skills:** Follows [`/architecture-discovery`](https://k8mak.com/skills/architecture-discovery/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills), to document decisions that emerge from SNAP analysis, and [`/build-vs-buy`](../build-vs-buy/SKILL.md), whose decisions usually need an ADR. Complements [`/architecture-context-reviewer`](https://k8mak.com/skills/architecture-context-reviewer/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills), which retrieves existing ADRs; this skill creates new ones. Uses [`/system-diagram`](../system-diagram/SKILL.md) for visual context on the decision.

## You provide

- `{{decision}}`: what needs to be recorded: a technology choice, an architecture pattern, a boundary definition, a data model change, an integration approach.
- `{{trigger}}`: what prompted it: new feature requirement, scaling issue, incident, technology end-of-life, team growth, compliance requirement, performance bottleneck.
- `{{deciders}}`: who made or will make the decision, with names and roles.
- `{{deadline}}`: already decided, or the date the team needs to decide by.
- `{{prior_discussion}}` (optional): links to Slack threads, meeting notes, RFCs, design docs or PR comments where this was debated.
- `{{adr_number}}` and `{{storage_location}}` (optional): the next number in the team's ADR convention, and where ADRs live (repo docs folder, wiki, Notion). Asked in Step 7 if not given.

A missing decider, owner or deadline stays `[REVIEW: ...]` in the ADR; it is never a guessed name.

## Process

### Step 1: Gather decision context

Ask for anything in **You provide** that is missing.

### Step 2: Capture current state and constraints

Document what exists today and what constrains the decision:

- **Current architecture:** what does the system look like now in the area this decision affects?
- **Technical constraints:** language, framework, infrastructure or platform limitations.
- **Business constraints:** timeline, budget, compliance, team capacity.
- **Non-negotiables:** requirements that any option must satisfy (e.g., "must support 10x current traffic," "must be HIPAA-compliant," "must not require downtime").

Existing ADRs and architecture context come from [`/architecture-context-reviewer`](https://k8mak.com/skills/architecture-context-reviewer/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills); a diagram from [`/system-diagram`](../system-diagram/SKILL.md) gives the decision visual context.

### Step 3: Enumerate alternatives

Document at least 2 alternatives (3 is ideal). For each:

| Dimension | What to capture |
|-----------|----------------|
| **Description** | What is this option, concretely? |
| **Pros** | What does it do well? |
| **Cons** | What are the downsides? |
| **Effort** | How much work to implement? (T-shirt size: S/M/L/XL) |
| **Risk** | What could go wrong? |
| **Reversibility** | How hard is it to undo this choice later? (Easy / Hard / Irreversible) |

If an alternative was already rejected before this ADR, still document it with the reason; this prevents future engineers from re-proposing the same idea. When the alternatives are build, buy or adopt, the scored comparison from [`/build-vs-buy`](../build-vs-buy/SKILL.md) supplies this table.

### Step 4: Document the decision

State the chosen option with rationale that ties directly to the trade-off analysis:
- Which decision drivers did the chosen option satisfy best?
- What trade-offs were accepted?
- What was the deciding factor between the top contenders?

The rationale should be specific enough that someone reading this ADR in 2 years can understand why this option was chosen over the alternatives.

### Step 5: Define consequences and follow-up

Categorize the consequences of this decision, for the Consequences section of [`reference/adr-template.md`](reference/adr-template.md):

- **Positive:** what improves or becomes possible?
- **Negative:** what trade-offs are accepted? What becomes harder?
- **Neutral:** what changes without being clearly better or worse?

Then define:
- **Follow-up actions:** concrete tasks that need to happen as a result of this decision, with owners and deadlines.
- **Revisit triggers:** conditions that should prompt re-evaluation (e.g., "if traffic exceeds 10K RPS," "if the team grows beyond 8 engineers," "when the vendor contract renews in Q3 2027").

### Step 6: Generate the ADR

Output using the Michael Nygard ADR template (the industry standard) in [`reference/adr-template.md`](reference/adr-template.md): number and title, date, status, deciders, context source, then context, decision drivers, considered alternatives, decision, consequences, follow-up actions and revisit triggers.

### Step 7: Discuss

Ask the user:
- Does the context section capture the full picture?
- Are there alternatives I should add or remove?
- Is the rationale clear to someone who wasn't in the room?
- What ADR number should this be? (Check existing ADR numbering convention.)
- Where should this ADR be stored? (Repo docs folder, wiki, Notion, etc.)

Present the ADR as formatted text in the conversation, or write it to a file if the user specifies a path and naming convention.

## Output contract

- [ ] The context section says why the decision was necessary, specific to the situation, not generic.
- [ ] At least 2 alternatives are documented, each with pros, cons, effort (S/M/L/XL), risk and reversibility (Easy / Hard / Irreversible).
- [ ] Alternatives rejected before this ADR are documented with the reason.
- [ ] The decision sentence ties to named decision drivers and the trade-off analysis.
- [ ] Consequences are split into positive, negative and neutral, and the negatives are stated honestly.
- [ ] Every follow-up action has an owner and a deadline.
- [ ] At least one revisit trigger is a checkable condition.
- [ ] Status is Proposed until the decision is finalized.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Writing guidelines

- **Context is everything.** The most common ADR failure is skipping context. Future readers need to understand *why* this decision was necessary, not just what was decided.
- **Document rejected alternatives.** The biggest value of an ADR is preventing the team from re-debating the same options.
- **Be honest about trade-offs.** Every decision has downsides. Documenting them shows the team thought carefully and prevents surprise when those downsides materialize.
- **Revisit triggers prevent stale decisions.** Architecture that was right for 10 users may be wrong for 10,000.
- **Status matters.** Mark ADRs "Proposed" until the decision is finalized, "Accepted" after approval, and "Superseded by ADR-NNN" when a later decision replaces this one.

## Ruled out

- Never skip the context section.
- Never leave out a rejected alternative; record why it was rejected.
- Never hide a decision's downsides.
- Never mark an ADR "Accepted" before the decision is finalized.
- Never delete an old ADR; mark it "Superseded by ADR-NNN".

## Not covered

- Discovering the architecture before a decision: use [`/architecture-discovery`](https://k8mak.com/skills/architecture-discovery/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Retrieving existing ADRs and architecture context: use [`/architecture-context-reviewer`](https://k8mak.com/skills/architecture-context-reviewer/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Evaluating build, buy or adopt options before deciding: use [`/build-vs-buy`](../build-vs-buy/SKILL.md).
- A non-architecture decision with options and trade-offs: use `/decision-brief`.
- Drawing the system: use [`/system-diagram`](../system-diagram/SKILL.md).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
