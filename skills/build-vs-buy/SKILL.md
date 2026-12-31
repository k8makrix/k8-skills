---
name: build-vs-buy
description: >-
  Evaluate whether to build a capability in-house, buy a commercial product or
  adopt open source, with 3-year TCO, a weighted scored comparison and an
  honest recommendation. Use when a team is choosing how to get a technology
  component. Triggers: "build vs buy", "make or buy", "TCO analysis", "vendor
  vs custom", "open source evaluation".
status: experimental
updated: 2026-12-24
category: Engineering
version: 1.0.0
license: MIT
distribution: public
tags: [strategy, decision-making, technology]
---

# /build-vs-buy -- Evaluate build, buy, or adopt decisions for technology components with TCO analysis [Experimental]

Use this when the team is deciding whether to build a capability in-house, buy a commercial product, or adopt an open-source solution. It covers total cost of ownership, strategic alignment, team capability and long-term maintainability. You walk away with a weighted scored comparison of the three options, a 3-year TCO table, and a recommendation that names its trade-offs, its biggest risk, its revisit triggers and the cost of switching later.

> **Related skills:** Uses `/decision-brief` for the options-and-tradeoffs format, [`/vendor-evaluation`](https://k8mak.com/skills/vendor-evaluation/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for structured vendor comparison and [`/vendor-security-assessment`](../vendor-security-assessment/SKILL.md) for vendor security. Feeds [`/adr-generate`](../adr-generate/SKILL.md) to document the decision. Use [`/technology-roadmap`](../technology-roadmap/SKILL.md) for portfolio context.

## You provide

- `{{capability_name}}`: the capability needed, with specific requirements, not just a category: not "we need an email service" but "we need transactional email with template management, delivery tracking, and 99.9% SLA for 500K sends/month".
- `{{team}}`: current team skills and capacity: who would build or integrate this, and what else they are working on.
- `{{timeline}}`: when the capability needs to be in production.
- `{{strategic_importance}}`: core differentiator or commodity infrastructure.
- `{{integrations}}`: the existing systems this must connect to.
- `{{constraints}}`: compliance and security constraints (data residency, encryption, audit requirements).
- `{{budget}}`: available budget for licensing, infrastructure and engineering time.
- `{{weights}}` (optional): changes to the default criterion weights in Step 2.

A cost the team cannot estimate is marked `[REVIEW: needs vendor quote]` or `[REVIEW: needs engineering spike]`, never filled with a guess.

## Process

### Step 1: Gather inputs

Collect anything in **You provide** that is missing from the decision maker.

### Step 2: Define evaluation criteria

Use these standard criteria. Ask the user to adjust weights based on their priorities (weights must sum to 100):

| Criterion | Default weight | Description |
|---|---|---|
| Initial implementation cost | 15 | Engineering effort to get to production |
| Ongoing cost (3-year TCO) | 20 | Total cost over 3 years including maintenance |
| Time to value | 15 | How quickly the capability is usable |
| Customizability/flexibility | 10 | Ability to adapt to specific needs |
| Team expertise required | 10 | Skills needed to build and maintain |
| Vendor lock-in risk | 10 | Cost and difficulty of switching later |
| Security/compliance | 10 | Meeting regulatory and security requirements |
| Maintenance burden | 5 | Ongoing engineering attention required |
| Scalability | 5 | Ability to grow with the business |

### Step 3: Evaluate Option A, Build

Estimate honestly (engineers chronically underestimate build costs):

- **Engineering effort:** (X) team-months to initial production
- **Ongoing maintenance:** 15-25% of build cost per year (this is the number teams always forget)
- **Time to production:** (X) months
- **3-year TCO:** Build cost + (3 x annual maintenance) + infrastructure
- **Risks:** Timeline slippage, talent dependency (what if the builder leaves), scope creep, opportunity cost (what else could the team be building)
- **Advantages:** Full control over functionality, exact fit for requirements, no vendor dependency, deep institutional knowledge

### Step 4: Evaluate Option B, Buy

Estimate the real cost, not just the license fee:

- **Licensing cost (3-year TCO):** Year 1 + Year 2 + Year 3 (account for price escalation)
- **Implementation/integration effort:** (X) team-months
- **Ongoing integration maintenance:** (X) team-months/year
- **Vendor evaluation:** use [`/vendor-evaluation`](https://k8mak.com/skills/vendor-evaluation/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for structured comparison if multiple vendors
- **3-year TCO:** Licensing + implementation + (3 x integration maintenance) + infrastructure delta
- **Risks:** Vendor lock-in, feature gaps requiring workarounds, pricing changes at renewal, vendor viability, data migration complexity if switching
- **Advantages:** Faster time to value, maintained and updated by vendor, proven at scale, support available

### Step 5: Evaluate Option C, Adopt open source

Estimate the real cost (open source is free like a puppy is free):

- **Integration effort:** (X) team-months to production
- **Internal maintenance/contribution cost:** (X) team-months/year
- **Community health:** Contributors (active count), release cadence, governance model, corporate backing
- **3-year TCO:** Integration + (3 x maintenance) + infrastructure + internal expertise development
- **Risks:** Project abandonment, security vulnerabilities without commercial support, breaking changes in major versions, support gaps for edge cases
- **Advantages:** No licensing cost, full source transparency, customizable, community ecosystem

### Step 6: Generate the scored comparison matrix

Fill in the matrix in [`reference/templates.md`](reference/templates.md#step-6-scored-comparison-matrix): each criterion scored out of 5 for Build, Buy and Adopt with its weight, a weighted total per option, a 3-year TCO table (Year 1, 2, 3 and total) and the key differentiators of each option, positive and negative.

### Step 7: Produce the recommendation

Fill in the recommendation in [`reference/templates.md`](reference/templates.md#step-7-recommendation): recommended option, rationale (2-3 sentences), honest trade-offs, the key risk to watch, revisit triggers and the cost of switching later.

### Step 8: Review

Before finalizing, ask:

- Are the cost estimates realistic, or are we being optimistic about build timelines and pessimistic about vendor pricing (or vice versa)?
- Is the team being honest about maintenance burden? (Build maintenance is always higher than estimated.)
- Are there strategic factors that override the scorecard? (Sometimes you build a commodity because it's your competitive moat.)
- Does this decision need an ADR? (Usually yes: use [`/adr-generate`](../adr-generate/SKILL.md).)
- Who else needs to weigh in before this is final?

Save to `deliverables/build-vs-buy-{{capability_name}}-{{date}}.md`, with `{{date}}` as today's date. If an ADR is generated, link to it from the recommendation.

## Output contract

- [ ] The weights sum to 100.
- [ ] Every criterion is scored out of 5 for all three options, and each weighted total shows its math.
- [ ] Each option has a 3-year TCO with the calculation visible; Build includes 15-25% of build cost per year for maintenance.
- [ ] Every uncertain estimate carries `[REVIEW: needs vendor quote]` or `[REVIEW: needs engineering spike]`.
- [ ] Open source is assessed on community health: active contributors, release cadence, governance, corporate backing.
- [ ] The recommendation names the option, its rationale, the trade-offs, the key risk, at least one revisit trigger and the cost of switching later.
- [ ] The file is saved to `deliverables/build-vs-buy-{{capability_name}}-{{date}}.md`.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Writing guidelines

- Be honest about hidden costs. Build always costs more than estimated. Buy always has integration surprises. Open source always needs more internal support than expected.
- TCO over 3 years is more honest than year-1 cost. Year-1 comparisons almost always favor buy; 3-year comparisons tell the real story.
- Include the cost of switching later if the decision is wrong. Reversibility matters.
- Show math visibly. Don't hide cost calculations.

## Ruled out

- Never compare on year-1 cost alone; use 3-year TCO.
- Never count only the license fee for Buy, or treat open source as free.
- Never leave out build maintenance, the number teams always forget.
- Never hide a cost calculation.
- Never finalize without asking whether a strategic factor overrides the scorecard. Sometimes you build a commodity because it's your competitive moat.

## Not covered

- Comparing several vendors in depth: use [`/vendor-evaluation`](https://k8mak.com/skills/vendor-evaluation/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Assessing a vendor's security posture: use [`/vendor-security-assessment`](../vendor-security-assessment/SKILL.md).
- Recording the decision as an ADR: use [`/adr-generate`](../adr-generate/SKILL.md).
- A general options-and-tradeoffs brief: use `/decision-brief`.
- Placing the decision on the wider technology portfolio: use [`/technology-roadmap`](../technology-roadmap/SKILL.md).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
