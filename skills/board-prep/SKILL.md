---
name: board-prep
description: >-
  Prepare board meeting or investor update materials: a board packet outline,
  anticipated questions with prepared answers, a verbal prep guide and a
  post-meeting follow-up. Use when a board meeting, investor update or advisory
  board session is approaching. Triggers: "board prep", "board meeting",
  "investor update", "board packet", "governance".
status: experimental
updated: 2026-12-24
category: Sales & Business Development
version: 1.0.0
license: MIT
distribution: public
tags: [product-management, stakeholders, communication]
---

# /board-prep -- Prepare board meeting or investor update materials with anticipated questions [Experimental]

Use this when a board meeting, investor update, or advisory board session is approaching and you need to assemble the narrative, anticipate hard questions, and prepare concise materials. You walk away with the full prep package: a board packet outline, anticipated Q&A, a verbal prep guide, and a post-meeting follow-up template with a follow-up email drafted for you to send.

> **Related skills:** Uses [`/stakeholder-prep`](https://k8mak.com/skills/stakeholder-prep/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for the verbal prep pattern, `/decision-brief` for the options format, `/financial-health-snapshot` for financial context, [`/annual-strategy-review`](https://k8mak.com/skills/annual-strategy-review/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for strategic framing, and `/exec-briefing` for the one-page briefing format.

## You provide

- `{{company_name}}` and `{{meeting_date}}`: whose board and when.
- `{{board_composition}}`: who is on the board, their backgrounds, priorities and known concerns.
- `{{previous_meeting}}`: minutes, action items and any outstanding commitments from last session.
- `{{strategic_priorities}}`: current top-level strategic goals and their status.
- `{{financial_highlights}}`: revenue, burn rate, runway, ARR, key financial metrics and their trends.
- `{{key_risks}}`: what keeps the CEO or leadership up at night.
- `{{agenda_items}}`: specific topics, asks or decisions the board needs to address.
- `{{tone}}`: a "things are going well" update, a "we need to discuss a pivot" meeting, or a "we need something from you" ask.

## Process

### Step 1: Gather inputs

Collect anything in **You provide** that is missing: board composition, the previous meeting, strategic priorities, financial highlights, key risks, agenda items and tone guidance.

### Step 2: Generate board packet outline

Produce the packet structure with guidance for each section, using the packet outline in [`reference/board-prep-templates.md`](reference/board-prep-templates.md):

1. CEO letter or narrative summary (1 page): lead with outcomes, not activities; set the tone; end with 1-2 forward-looking statements.
2. KPI dashboard (1-2 pages): include only metrics the board has agreed to track. Do not introduce new metrics without context.
3. Strategic initiative updates (1 page per initiative): objective, status, key results, risks, next milestones.
4. Risk register update (1 page): likelihood, impact, mitigation, owner, change since last meeting.
5. Asks and decisions needed (0.5-1 page): frame each ask with context, options if applicable, and a recommended path.

### Step 3: Write anticipated questions

Generate 8-12 likely questions tuned to board-level concerns, organized by category with the Q&A template in [`reference/board-prep-templates.md`](reference/board-prep-templates.md). Cover:
- Fiduciary duty and financial stewardship
- Competitive position and market shifts
- Capital allocation and runway
- Team health, key hires, retention
- Strategic bets and their evidence base
- Governance and compliance (if relevant)

Each response should be 3-5 sentences, cite specific data, and land on a confident conclusion.

### Step 4: Produce verbal prep guide

For each agenda item, produce a prep card with the verbal prep template in [`reference/board-prep-templates.md`](reference/board-prep-templates.md): the key message (1 sentence), the supporting data point, the potential pushback, and a pivot response (2 sentences max).

### Step 5: Generate post-meeting template

Produce the post-meeting follow-up from [`reference/board-prep-templates.md`](reference/board-prep-templates.md): action items with owner and deadline, board commitments to management, and a follow-up communication to board members. The follow-up email is a draft for the user to review and send; never send it.

### Step 6: Review

Ask the user:

- Does the narrative in the CEO letter match how leadership wants to position the company right now?
- Are there any sensitive topics that need special handling (e.g., a board member who is skeptical of a specific initiative)?
- Are the anticipated questions calibrated to this specific board's concerns?
- Is the packet under 15 pages total?
- Should any section be expanded or cut for this particular meeting?
- Are there any prior action items from the last meeting that are incomplete and need to be addressed proactively?

## Output contract

Deliver as a markdown document or set of documents (packet, Q&A, verbal prep, post-meeting template). Suggest the user convert to slides or PDF for distribution, keeping the markdown as the working draft.

- [ ] The packet has all five sections and is under 15 pages.
- [ ] The CEO letter leads with outcomes, not activities, and signals any bad news.
- [ ] The KPI dashboard holds only metrics the board has agreed to track.
- [ ] There are 8-12 anticipated questions across the categories above, each with a 3-5 sentence answer citing specific data.
- [ ] Every agenda item has a prep card with key message, data point, pushback and pivot response.
- [ ] Financial figures are precise ("$2.03M", not "approximately $2M").
- [ ] Every action item has an owner and a deadline.
- [ ] The follow-up email is marked as a draft for the user to send within 24 hours.
- [ ] Incomplete action items from the last meeting are addressed.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Writing guidelines

- Board audiences want confidence backed by data, not optimism. "We believe the market is turning" is weak. "Our pipeline increased 30% QoQ, driven by three enterprise deals" is strong.
- Lead with outcomes, not activities. Boards do not care how hard the team worked: they care what changed.
- Financial data must be precise. "Approximately $2M" signals sloppiness. "$2.03M" signals command.
- Keep the full packet under 15 pages. If it is longer, the CEO letter is too long or the initiative updates have too much operational detail.
- Anticipated questions are the most valuable part of the prep. Spend disproportionate effort here.
- The post-meeting follow-up is where trust compounds. Have it ready to send within 24 hours with clear action items.

## Ruled out

- Never surprise the board. If there is bad news, signal it in the CEO letter so the discussion is productive, not reactive.
- Never introduce new metrics to the dashboard without context.
- Never substitute optimism for data, or activities for outcomes.
- Never round financial figures into vagueness.
- Never send the follow-up communication; draft it for the user to approve.

## Not covered

- A one-page executive briefing instead of a full packet: use `/exec-briefing`.
- Preparing for a single stakeholder conversation: use [`/stakeholder-prep`](https://k8mak.com/skills/stakeholder-prep/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Reviewing a fundraising pitch deck: use [`/pitch-deck-review`](https://k8mak.com/skills/pitch-deck-review/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Preparing for investor scrutiny before fundraising: use `/investor-preflight`.
- The financial snapshot itself: use `/financial-health-snapshot`.

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
