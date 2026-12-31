---
name: integration-landscape-map
description: >-
  Map data flows, system dependencies and integration gaps across an ecosystem,
  ending in a prioritized integration roadmap. Use when onboarding to a product
  with many integrated systems, evaluating an integration strategy, or
  diagnosing why data doesn't flow between tools. Triggers: "integration
  landscape", "map our integrations", "data flow map", "system dependencies",
  "integration gaps".
version: 1.0.0
license: MIT
distribution: public
tags: [architecture, integration, documentation]
status: stable
updated: 2026-12-24
category: Engineering
---

# /integration-landscape-map -- Map data flows, system dependencies, and integration gaps across an ecosystem [Stable]

Use this when onboarding to a product with multiple integrated systems, evaluating a platform's integration strategy, or diagnosing why data doesn't flow correctly between tools. Also use before designing a new integration or connector. You walk away with an integration landscape map: system inventory, data flow map, dependency analysis, gap assessment and a prioritized roadmap.

> **Related skills:** Pair with [`/data-quality-assessment`](https://k8mak.com/skills/data-quality-assessment/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) to check data quality at integration boundaries. Feeds `/data-product-strategy` when planning a data connector or platform extension. Use [`/system-diagram`](../system-diagram/SKILL.md) for the visual architecture view.

## You provide

- `{{core_product}}`: the primary system you're mapping integrations for.
- `{{connected_systems}}`: the tools, databases, APIs or third-party services that touch this product's data.
- `{{user_workflow}}`: the end-to-end user journey that spans these systems.
- `{{pain_points}}`: where data gets stuck, duplicated or lost between systems.
- `{{ownership}}`: who maintains each connection (product team, engineering, ops, vendor-managed).
- `{{criticality}}`: which integrations, if broken, would block revenue or critical workflows.

## Process

All the tables for Steps 2-6 are in [`reference/landscape-template.md`](reference/landscape-template.md).

### Step 1: Inventory the systems

Ask for anything in **You provide** that is missing.

### Step 2: Map the system inventory

Fill the system inventory table in [`reference/landscape-template.md`](reference/landscape-template.md): one row per system with category (CRM, Analytics, Support, Billing, Warehouse, Custom), role in the ecosystem (source of truth for X, consumer of Y, processor of Z), data owned, integration method (API, Webhook, ETL, Manual, File sync), owner and criticality (Critical, Important, Nice-to-have).

### Step 3: Map data flows

Using the data flow map in `reference/landscape-template.md`, document how data moves for each integration: source, destination, data transferred, direction (one-way or bidirectional), frequency, latency and trigger. Then group the flows into push, pull, bidirectional sync (flag the conflict resolution approach) and manual flows (these are automation candidates).

### Step 4: Analyze dependencies

Build the three tables in `reference/landscape-template.md`: the source-of-truth map (data entity, authoritative system, consumers, conflict risk from stale data), single points of failure (what breaks, detection method, recovery time) and data transformation points (source and target format, transformation, risk such as data loss, type mismatch or encoding issues).

### Step 5: Assess integration gaps

Fill the gap assessment in `reference/landscape-template.md`. List missing integrations (user impact, current workaround, priority P0/P1/P2, effort S/M/L), weak integrations (issue, user impact, specific fix) and over-engineered integrations (why it is over-built, how to simplify).

### Step 6: Prioritize improvements

Write the integration roadmap from `reference/landscape-template.md`: P0 fixes broken critical flows, P1 closes the highest-impact gaps, P2 improves weak integrations, each with systems affected, user impact, effort and dependencies. Close with quick wins (small changes with visible user impact) and strategic investments (larger changes that fundamentally improve the ecosystem).

### Step 7: Review

Ask the user:
- Is the system inventory complete? Are there shadow tools or spreadsheets I missed?
- Does the source-of-truth map match how your team thinks about data ownership?
- Are the gap priorities right? Would you reorder them?
- Who owns integration maintenance today? Is that sustainable?

## Output contract

Present the landscape map as formatted text in the conversation. The system inventory and data flow tables can be exported for architecture documentation.

- [ ] Every system in `{{connected_systems}}` has an inventory row with category, role, data owned, method, owner and criticality.
- [ ] Every integration has a data flow row with direction, frequency, latency and trigger.
- [ ] Every bidirectional sync names its conflict resolution approach.
- [ ] Every manual flow is listed and flagged as an automation candidate.
- [ ] Every data entity has exactly one source of truth; where two systems claim it, that is written up as a finding.
- [ ] The current-state map holds only what exists; planned integrations appear only in the roadmap.
- [ ] Every gap has a priority (P0/P1/P2) and an effort (S/M/L).
- [ ] The roadmap includes quick wins and strategic investments.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Writing guidelines

- **Map what exists, not what's planned.** Aspirational integrations go in the roadmap, not the current-state map.
- **Flag manual data flows.** Every "someone copies this into a spreadsheet" is an automation opportunity and a data quality risk.
- **Source of truth must be singular.** If two systems both claim to own the same data, that's a finding, not a feature.
- **Integration quality matters more than quantity.** Five reliable integrations beat twenty flaky ones.

## Ruled out

- Never put aspirational integrations in the current-state map.
- Never let a manual data flow pass unflagged.
- Never accept two sources of truth for the same data as a feature; it is a finding.
- Never use em-dashes, hedging or filler.

## Not covered

- Checking data quality at the integration boundaries: use [`/data-quality-assessment`](https://k8mak.com/skills/data-quality-assessment/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- The visual architecture diagram: use [`/system-diagram`](../system-diagram/SKILL.md).
- Planning the strategy for a data connector or platform extension: use `/data-product-strategy`.
- Cataloguing and assessing a B2B partner tool ecosystem: use `/vendor-ecosystem-audit`.

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
