---
name: journey-map
description: 'Map one persona pursuing one goal as a customer journey map, service blueprint or product experience map, grounded in research and ending in prioritized opportunities. Use when you need to see where an experience breaks and what to fix first. Triggers: "journey map", "customer journey", "touchpoints", "pain points", "experience map".'
status: stable
updated: 2026-12-25
category: UX Research
version: 1.0.0
license: MIT
distribution: public
tags: [ux, research, journey-mapping]
---

# /journey-map -- Create, update or visualize a customer journey map, service blueprint or product experience map [Stable]

Use this when you need to create, update, or visualize a customer journey map, whether as a deliverable for stakeholders or an internal product experience audit. You walk away with a saved markdown map of one persona pursuing one goal: phases, lanes, emotional arc, critical moments, pain point frequency, prioritized opportunities and confidence notes, with optional Miro, FigJam or Notion versions. Three modes: `/journey-map` or `/journey-map create` makes a new map, `/journey-map update` adds new research to an existing one, `/journey-map visualize` generates visual output from an existing map. Create mode runs Steps 1-10.

**Framework attribution:** Grounded in Agile UCD (design as the voice of the user, present across the whole product life cycle) as practiced at Pivotal Labs.

> **Related resources:** [`user-journey-map-template.md`](reference/user-journey-map-template.md), [`service-blueprint-template.md`](reference/service-blueprint-template.md), [`product-experience-map-template.md`](reference/product-experience-map-template.md): fill-in-the-blank templates for all three map types (standalone, printable).
>
> **Related skills:** Follows [`/research-synthesize`](https://k8mak.com/skills/research-synthesize/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) and [`/interview-synthesis`](https://k8mak.com/skills/interview-synthesis/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills), which synthesize the research that feeds the map, and [`/persona-create`](https://k8mak.com/skills/persona-create/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills), which builds the persona.

## You provide

- `{{ORGANIZATION}}`: the organization the map is for, and relevant context.
- `{{PRODUCT}}`: the product, service or experience being mapped.
- `{{PERSONA}}`: who is traveling this journey: role, JTBD or segment. Use an existing persona if you have one.
- `{{research_data}}`: interview transcripts, survey results, support tickets, analytics, observation notes, or assumptions to validate. Files (PDFs, transcripts, documents) are read as research inputs.
- `{{user_goal}}`: one specific goal the user is trying to accomplish. One goal per map, not "use the product".
- `{{map_state}}`: current state (how things work today, diagnosing problems) or future state (how things should work, aligning on a vision).
- `{{map_type}}`: user journey map (default: one user, one goal, your product), product experience map (one user, full product lifecycle) or service blueprint (journey map plus behind-the-scenes operations).
- `{{output}}` (optional): markdown only (default), Miro board (the full map as a Miro doc), FigJam (emotional arc and phase flow as a Mermaid diagram) or Notion sync (creates or updates a Notion page with the map).

## Process

### Step 1: Gather inputs

Consider a non-linear, microexperience-based approach when the journey involves complex, variable entry points or conditional touchpoints.

Ask for anything in **You provide** that is missing, or extract it from the context provided. Apply the uncertainty policy in [`reference/uncertainty-policy.md`](reference/uncertainty-policy.md) throughout: stop and ask about persona identity and pain point attribution; assume and flag `[ASSUMED]` for phase boundaries, emotional states and touchpoint details; best-guess opportunity framing and map type (default to a user journey map). **Default:** stop and ask when a topic is not listed.

### Step 2: Search for comparable journey maps

If you or your team have mapped a similar journey before, start from it: same domain, same kind of product, or a similar persona.

Pull structural patterns from 1-2 comparable maps. Note what stages, touchpoint categories, or friction themes carried over.

### Step 3: Apply discovery frameworks

Apply relevant frameworks: **Opportunity Solution Tree** structure to connect friction points to opportunities; **Jobs to Be Done** framing for the persona (functional, emotional, social jobs); **assumption identification** to flag where the map is based on inference rather than evidence.

Match the deliverable to the scope agreed for the journey mapping work.

### Step 3a: AI-first research synthesis (2026 default)

A journey map is only as honest as the research feeding it. As of 2026, the synthesis pass that turns raw research into phases, quotes, and pain points starts with AI clustering, then a human verification gate. It saves analysis time (in a [Forrester study paid for by Dovetail, 2025](https://tei.forrester.com/go/dovetail/CustomerInsights/docs/TheTEIOfDovetail.pdf), one research lead put it at about 50% of the per-interview analysis stage), but it does not remove the practitioner from the loop.

**The pass:**

1. **Auto-transcribe and theme-tag.** Run interview audio, support tickets, and survey open-ends through a repository tool that auto-transcribes and tags themes (Dovetail) or an AI-native synthesis tool that auto-clusters repeated themes and drafts insight summaries (Notably, Marvin). The output is a first-draft affinity map, not a finished one.

2. **Verify every cluster against source.** AI clusters surface patterns, but they also merge things that should stay separate and miss low-frequency signals that matter. Open each cluster, read the underlying quotes, and confirm the theme actually holds. Split, merge, or kill clusters by hand. This human verification step is mandatory, not optional.

3. **Keep the user's words.** Pull verbatim quotes from the source, not the AI's paraphrase, for the Thoughts & Questions lane. The map's credibility lives in real language.

4. **Carry frequency forward.** Note how many users or tickets sit behind each cluster so Step 6 pain-point frequency and Step 8 confidence notes are grounded. "AI surfaced this theme" is not evidence on its own. Trace it to the count.

For deeper synthesis work that feeds multiple deliverables, use [`/research-synthesize`](https://k8mak.com/skills/research-synthesize/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) and [`/interview-synthesis`](https://k8mak.com/skills/interview-synthesis/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

**Persona grounding.** If the persona traveling this journey was drafted with help from a generative tool, treat it as a hypothesis, not a finding. NN/g ran studies with synthetic users and reports that they "often provide shallow or overly favorable feedback" and come across as one-dimensional ([NN/g, "Synthetic Users: If, When, and How to Use AI-Generated 'Research'", 2024](https://www.nngroup.com/articles/synthetic-users/)). Every persona attribute driving this map (a goal, a pain point, an emotional state) must trace to a real research artifact. Flag any attribute that cannot with `[NEEDS VALIDATION]` and treat it as an open question, not a mapped fact.

### Step 4: Define phases

Collaboratively identify 4-7 phases that represent the user's mental stages (not product pages).

**Propose initial phases** from the research data and goal (the default structure, Awareness, Consideration, Acquisition, First Use, Ongoing Engagement, Retention / Renewal and Advocacy, with the focus of each, is in [`reference/phases-and-lanes.md`](reference/phases-and-lanes.md)). **Refine with the user:** do these phases match the real experience? Are any missing or redundant? **Confirm the phase set** before proceeding.

### Step 5: Fill lanes

For each phase, document the standard lanes in [`reference/phases-and-lanes.md`](reference/phases-and-lanes.md): user goal, steps, touchpoints, actions, thoughts and questions (their words from research where possible), emotional state (positive, neutral or negative with a one-word descriptor), pain points and opportunities.

### Step 5a: AI touchpoints lane (optional)

If the product includes AI-powered features, add an AI touchpoints lane to each phase: where AI enters the journey, its role, user visibility, the trust it requires, the impact if it is wrong, and the fallback. The lane table and block are in [`reference/phases-and-lanes.md`](reference/phases-and-lanes.md). Use it when the product has multiple AI-powered features across phases, you're designing a new AI feature and want its place in the journey, or you're auditing an AI product for interaction quality.

### Step 5b: Service blueprint lanes (if service blueprint type selected)

If the user chose a service blueprint, add the frontstage, line of visibility, backstage, support processes and physical evidence lanes below the standard lanes for each phase, using the table and block in [`reference/phases-and-lanes.md`](reference/phases-and-lanes.md). Service blueprints reveal where internal handoffs break down, where automation could replace manual backstage work, and where the line of visibility should shift. Use one when the experience involves multiple teams or systems, there are known handoff failures, or the team is redesigning an operational workflow alongside the user experience.

### Step 6: Synthesize

After all phases are filled, add:

1. **Pain point frequency:** which pain points appeared across multiple phases or multiple users? Mark frequency where known ("4 of 6 users mentioned this").
2. **Emotional arc** across phases, for example `Awareness(neutral) -> Consideration(curious) -> Acquisition(anxious) -> First Use(relieved) -> Engagement(mixed)`.
3. **Critical moments:** the Aha Moment (when the persona first experiences core value), Moments of Truth (decision points where they commit or abandon), Churn Triggers (where personas most commonly drop off) and Friction Patterns (recurring themes across stages, such as unclear next steps, missing feedback loops, handoff gaps).
4. **Key findings** (3-5 top-level insights from the map) and **open questions:** what the team still does not know and what needs more research.

### Step 7: Prioritize opportunities

Rank improvement opportunities in a table: Opportunity | Stage | Impact (High/Med/Low) | Effort (High/Med/Low) | Priority (1, 2, 3...). Group them into **quick wins** (high impact, low effort), **strategic bets** (high impact, high effort) and **table stakes** (must-fix friction that blocks the journey).

### Step 8: Data confidence notes

For each stage, note whether the mapping is based on **evidence** (direct research data: interviews, analytics, support logs), **inference** (a reasonable assumption based on domain patterns, marked `[ASSUMED]`) or a **gap** (no data, needs validation, marked `[NEEDS VALIDATION]`).

### Step 9: Save artifact

Save the map as a structured markdown file at `journey-maps/(user-type)-(goal).md`. Create `journey-maps/` if it does not exist, and a `journey-maps/README.md` index when creating multiple maps. Use the file structure in [`reference/journey-map-file-structure.md`](reference/journey-map-file-structure.md).

Write the map in a compressed, verb-forward, outcome-oriented voice: credible without bloat.

### Step 10: Visual output (optional)

Visual output is optional and depends on which tools are connected. If the user requested it and the tool is connected, create it as a draft for the user to review before anyone else sees it. If the tool is not connected, keep the markdown and say so.

- **Miro:** if Miro is connected, post the full journey map there as a doc; the markdown format renders well in Miro docs.
- **FigJam:** if FigJam is connected, generate a Mermaid.js flowchart showing the phase flow with emotional indicators: phase nodes (rounded rectangles) connected left to right, pain point nodes (red) and opportunity nodes (green) branching off relevant phases. Otherwise put the Mermaid source in the markdown.
- **Notion:** if Notion is connected, create or update a page with the map content, then record the page URL on the `Notion page` line at the top of the markdown file so later updates find it.

### Update mode

1. Look in `journey-maps/` and list available maps. Ask which one to update, then read the selected map file.
2. Ask: "What new research, data, or observations do you want to incorporate?"
3. Present proposed changes as a diff before applying.
4. After the user confirms, update the markdown file. Add an entry to the Change log.
5. If the map's `Notion page` line holds a URL and Notion is connected, update that page. If the line is empty and Notion is connected, offer to create one.

### Visualize mode

Read from `journey-maps/`, list available maps and let the user pick. Choose the output (Miro board, FigJam, or refreshed markdown table), then generate the visual artifact from the current map state, as a draft for the user to review (Step 10).

## Output contract

- [ ] One user, one goal per map; separate maps for other user types or goals. Tables for the map and the opportunity prioritization.
- [ ] 4-7 phases named for the user's mental stages, not product pages, confirmed with the user.
- [ ] Every phase has every lane filled, in the user's words from research where possible; emotions are specific ("Confused about which plan to choose", not "negative").
- [ ] Every pain point carries a frequency where known.
- [ ] Emotional arc, critical moments, 3-5 key findings and open questions are present.
- [ ] Opportunities are in the impact and effort table, grouped into quick wins, strategic bets and table stakes.
- [ ] Every stage is labeled evidence, `[ASSUMED]` or `[NEEDS VALIDATION]`; evidence-based observations are separate from inferences; anything needing practitioner judgment carries a `[REVIEW: ...]` marker.
- [ ] If the project scope covers only part of the journey, the full journey is mapped and the in-scope stages go deep.
- [ ] The map is saved under `journey-maps/` with a Change log; anything sent to Miro, FigJam or Notion went as a draft.
- [ ] The voice is compressed, verb-forward, specific and outcome-oriented. No em-dashes, no hedging, no filler.

## Ruled out

- Never blend multiple user types or goals in one map.
- Never fill lanes with your interpretations when the user's words exist.
- Never present a pain point without its frequency where known: "one user mentioned it" is different from "every user hits this".
- Never treat an AI cluster as evidence on its own; trace it to the count, and never skip the human verification of each cluster.
- Never treat a generative-tool persona as a finding.
- Never apply an update without showing the diff and getting confirmation.
- Never assume persona identity or pain point attribution; stop and ask.

## Not covered

- Building the persona itself: use [`/persona-create`](https://k8mak.com/skills/persona-create/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Synthesizing interview data that feeds this map: use [`/interview-synthesis`](https://k8mak.com/skills/interview-synthesis/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) or [`/research-synthesize`](https://k8mak.com/skills/research-synthesize/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- A dedicated, deeper service blueprint: use [`/service-blueprint-design`](../service-blueprint-design/SKILL.md).
- A marketing-funnel journey from awareness to advocacy: use [`/customer-journey-map-marketing`](https://k8mak.com/skills/customer-journey-map-marketing/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

## Examples

**Evidence:** Run more than once (twelve of the author's own products, March to October 2026). Limit: no outside reader, and the skill was rewritten in December 2026, after these runs.

Invented example, not a real run: [`reference/illustrative-example.md`](reference/illustrative-example.md).
