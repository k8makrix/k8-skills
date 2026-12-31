---
name: research-repository
description: 'Design a research insight repository as a blueprint for your own tool: taxonomy, nugget format, connection rules, governance and an adoption diagnosis. Use when research findings die in slide decks and the team wants them reusable across projects. Triggers: "research repository", "insight repository", "where do we keep research findings", "research taxonomy".'
status: stable
updated: 2026-12-25
category: UX Research
version: 1.0.0
license: MIT
distribution: public
tags: [research, knowledge-management, documentation]
---

# /research-repository -- Design a research insight repository with taxonomy and nugget format [Stable]

Use this when a team wants to make research findings reusable across projects and time. Without a repository, insights die in slide decks and Google Docs. You walk away with the blueprint for a research repository: taxonomy, tagging schema, nugget format, connection rules, governance, and a read on where the organization stands in adopting research. It does not create the repository itself; it creates the blueprint the team implements in their tool of choice (Notion, Dovetail, Airtable, or a shared drive).

> **Related skills:** Uses the Research Nugget format from [`/interview-synthesis`](https://k8mak.com/skills/interview-synthesis/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) as the atomic unit of insight. Findings from [`/research-synthesize`](https://k8mak.com/skills/research-synthesize/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) feed into the repository. [`/research-readout`](https://k8mak.com/skills/research-readout/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) pulls from the repository when building stakeholder presentations. [`/research-prioritize`](https://k8mak.com/skills/research-prioritize/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) uses the repository to surface what's already known before planning new research.

## You provide

- `{{team}}`: team size and roles: who produces research and who consumes it (researchers, PMs, designers, engineers, executives).
- `{{research_volume}}`: how often the team runs studies (weekly, monthly, quarterly) and how many findings per study.
- `{{current_state}}`: where insights live today (slide decks, Confluence, Notion, nowhere) and the main pain.
- `{{tool}}`: the tool that will house the repository (Notion, Dovetail, Airtable, Google Sheets, Confluence, other).
- `{{domains}}`: the products, features or user segments the team researches.
- `{{personas}}` (optional): defined personas or segments, for example [`/persona-create`](https://k8mak.com/skills/persona-create/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) output.

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing.

### Step 2: Design the taxonomy

The taxonomy defines how insights are organized so people can find them later. Design 3-5 facets (for example theme, product area, user segment, research method, confidence) in the taxonomy block in [`reference/repository-blueprint-template.md`](reference/repository-blueprint-template.md). Taxonomy rules:
- 3-5 facets is the sweet spot. Fewer than 3 makes search too broad. More than 5 makes tagging too burdensome and people stop doing it.
- Every facet must answer a real question someone would ask when looking for insights: "What do we know about onboarding?" (theme), "What did enterprise users say?" (segment), "How confident are we?" (confidence).
- Facet values should be mutually exclusive within a facet but an insight can have multiple values across facets.
- Start with 5-8 values per facet. Let them grow organically rather than pre-defining every possible value.

### Step 3: Define the nugget format

A research nugget is the atomic unit of insight. It must be small enough to reuse across contexts but rich enough to be meaningful on its own. Use the nugget format in [`reference/repository-blueprint-template.md`](reference/repository-blueprint-template.md), which matches the [`/interview-synthesis`](https://k8mak.com/skills/interview-synthesis/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) Research Nuggets format: nugget ID, insight, quote, interpretation, source, tags, linked decisions and status. Apply its quality criteria: the insight must be falsifiable, the quote is mandatory ("[paraphrased]" only if verbatim wasn't captured), one insight per nugget, and the interpretation must include the "so what".

### Step 4: Set connection rules

Insights gain value when connected to each other and to decisions. Define how nuggets relate, using the connection rules in [`reference/repository-blueprint-template.md`](reference/repository-blueprint-template.md): nugget-to-nugget (supports, contradicts, extends), nugget-to-artifact (informed, sourced from, referenced in), the triggers for adding connections, and the contradiction protocol, which sends unresolved contradictions to [`/research-prioritize`](https://k8mak.com/skills/research-prioritize/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) as research questions.

### Step 5: Define governance

A repository without governance becomes a graveyard. Define who maintains it and how, using the governance block in [`reference/repository-blueprint-template.md`](reference/repository-blueprint-template.md): contribution rules (who contributes what, and when), quality review before a nugget is marked Active, freshness rules by age, one named repository owner, a monthly 30-minute review cadence, and a 15-minute onboarding walkthrough for new team members.

### Step 6: Diagnose research adoption maturity

Before finalizing, use this six-stage adoption ladder to diagnose where the organization stands. The ladder is this skill's own, not a published framework. A common place to stall is between awareness and understanding.

1. **Awareness**: people know research exists
2. **Understanding**: people can interpret it
3. **Adoption**: people use it in decisions
4. **Implementation**: it changes what gets built
5. **Adaptation**: teams modify findings for their context
6. **Appropriation**: the insight becomes organizational knowledge

**Diagnostic question:** "Where is your org on the adoption ladder?" If the team is stuck at awareness, investing in taxonomy refinement is premature. Fix discoverability and communication first. If the team is at adoption, the repository design matters more because people are actively trying to find and use insights.

### Step 7: Review and validate

Ask the user:
- Does the taxonomy match how your team actually asks questions? Try: "What do we know about (theme) for (segment)?" If the taxonomy answers that, it's working.
- Is the nugget format lightweight enough that people will actually fill it in? If it takes more than 5 minutes to write a nugget, it's too heavy.
- Who is the repository owner? Without a named owner, the repository will decay, often within about 3 months (a rule of thumb).
- What's the minimum viable start? You don't need to backfill everything. Start with the next study and build forward.
- Where will this live? (Notion database, Dovetail, Airtable, spreadsheet?) The tool matters less than the habit.

Present the repository blueprint as formatted text in the conversation. The user copies it into their team documentation and uses it to configure their chosen tool.

The timings in this skill and its template (5 minutes per nugget, decay within 3 months, the 1-week contribution window, the 6 and 12-month freshness bands, refining the taxonomy after 50+ nuggets) are practitioner rules of thumb, not measured figures. Tune them to your team's study cadence.

## Output contract

- [ ] The taxonomy has 3-5 facets, each answering a real question someone would ask, with 5-8 starting values.
- [ ] The nugget format has every field, with an example, and the four quality criteria.
- [ ] Connection rules cover nugget-to-nugget and nugget-to-artifact links, triggers and the contradiction protocol.
- [ ] Governance names contribution rules, quality review, freshness rules, one accountable owner and a review cadence.
- [ ] The adoption stage is diagnosed, and the advice matches it (discoverability first if stuck at awareness).
- [ ] The blueprint names a minimum viable start: the next study, not a backfill.
- [ ] No em-dashes.

## Writing guidelines

- **Start small.** A repository with 20 well-formed nuggets is more useful than 200 poorly tagged ones.
- **Nugget quality over quantity.** One crisp insight with a real quote beats five vague observations.
- **Taxonomy should emerge from practice**, not be designed in the abstract. Start with obvious facets and add refinement after 50+ nuggets reveal what's missing.
- **The hardest part is contribution habits**, not repository structure. Build the habit into existing workflows (e.g., "every synthesis must produce 5-10 nuggets").
- **Governance is non-negotiable.** Without a named owner and review cadence, the repository goes stale, as a rule of thumb within a quarter.

## Ruled out

- Never create the repository itself; produce the blueprint.
- Never accept a nugget that is not falsifiable ("Users want a better experience" is not a nugget).
- Never accept a nugget without a quote; no quote means no evidence.
- Never put two distinct ideas in one nugget; split them.
- Never design more than 5 facets; tagging becomes too burdensome and people stop doing it.
- Never pre-define every possible facet value; let them grow from practice.
- Never ship a repository without a named owner and review cadence.
- Never invest in taxonomy refinement when the team is stuck at awareness.

## Not covered

- Producing the nuggets from interviews: use [`/interview-synthesis`](https://k8mak.com/skills/interview-synthesis/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Synthesizing a study into findings: use [`/research-synthesize`](https://k8mak.com/skills/research-synthesize/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Presenting findings to stakeholders: use [`/research-readout`](https://k8mak.com/skills/research-readout/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Deciding what to research next: use [`/research-prioritize`](https://k8mak.com/skills/research-prioritize/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
