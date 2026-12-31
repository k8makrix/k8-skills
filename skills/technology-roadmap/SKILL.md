---
name: technology-roadmap
description: 'Plan a 6-18 month technology roadmap that ties infrastructure, platform and tooling investments to business goals, with a sunset plan and a one-page executive summary. Use when an engineering leader is planning technology investments or presenting tech strategy to the board. Triggers: "technology roadmap", "tech strategy", "infrastructure planning", "what should engineering invest in".'
status: experimental
updated: 2026-12-25
category: Engineering
version: 1.0.0
license: MIT
distribution: public
tags: [engineering, strategy, planning]
---

# /technology-roadmap -- Plan a 6-18 month technology roadmap connecting business strategy to technical investments [Experimental]

Use this when a CTO or engineering leader needs to plan technology investments over the next 6-18 months, connecting business objectives to infrastructure, platform and tooling decisions, or is presenting a technology strategy to the board or executive team. You walk away with a Now/Next/Later roadmap document, a dependency map, a sunset plan, the cost of doing nothing, and a one-page executive summary.

> **Related skills:** Use [`/tech-debt-assessment`](../tech-debt-assessment/SKILL.md) for current-state input. Use [`/now-next-later-roadmap`](https://k8mak.com/skills/now-next-later-roadmap/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for the formatting pattern. Use [`/migration-plan`](../migration-plan/SKILL.md) for items requiring migration. Use [`/annual-strategy-review`](https://k8mak.com/skills/annual-strategy-review/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for strategic alignment. Use [`/build-vs-buy`](../build-vs-buy/SKILL.md) for individual technology decisions.

## You provide

Collected from the engineering leader and cross-functional stakeholders:

- `{{time_period}}`: the roadmap window, 6-18 months.
- `{{business_objectives}}`: what the company is trying to achieve in the next 12-18 months.
- `{{growth_projections}}`: expected user, revenue and data growth rates.
- `{{product_roadmap}}`: committed and planned product initiatives.
- `{{scaling_challenges}}`: where systems are already straining.
- `{{regulatory_requirements}}`: upcoming compliance deadlines (SOC 2, GDPR, accessibility).
- `{{tech_debt}}` (optional): current tech debt hotspots, ideally [`/tech-debt-assessment`](../tech-debt-assessment/SKILL.md) output.
- `{{team}}`: current headcount, skill gaps and hiring plan.
- `{{vendor_renewals}}`: vendor contracts expiring in the roadmap window.

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing. Reference [`/tech-debt-assessment`](../tech-debt-assessment/SKILL.md) output for the debt hotspots if it exists.

### Step 2: Inventory current technology landscape

Map the current state across these dimensions:

- Systems in production (services, databases, queues, caches)
- Languages, frameworks, and major libraries
- Infrastructure providers and regions
- Key external dependencies (APIs, SaaS tools)
- End-of-life or end-of-support status for critical components
- Known performance bottlenecks and reliability gaps

If a [`/tech-debt-assessment`](../tech-debt-assessment/SKILL.md) exists, use it as the primary input here rather than duplicating the analysis.

### Step 3: Map technology initiatives to business objectives

For each business objective from Step 1, identify the required technology capabilities. For each capability, document:

| Field | Detail |
|---|---|
| Business objective | Which objective this serves |
| Capability needed | What the technology must do |
| Current state | What exists today |
| Gap | What needs to change |
| Effort estimate | Team-months of engineering work |
| Infrastructure cost impact | Net change to monthly infrastructure spend |
| Dependencies | Other initiatives or external factors this depends on |

Initiatives that don't connect to a business objective need a clear rationale (foundational work, risk reduction, compliance) or they don't belong on the roadmap.

### Step 4: Prioritize and sequence

Use the [`/now-next-later-roadmap`](https://k8mak.com/skills/now-next-later-roadmap/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) formatting pattern.

Apply the Now/Next/Later framework:

- **Now (0-3 months)** -- committed work, teams assigned, requirements clear
- **Next (3-9 months)** -- planned work, scoped but not yet staffed, dependencies identified
- **Later (9-18 months)** -- directional bets, needs validation before committing

Sequencing considerations:
- Dependencies between initiatives (what must finish before what can start)
- Team capacity constraints (don't plan for 150% utilization)
- External deadlines (compliance dates, contract renewals, vendor EOL)
- Quick wins that build credibility for larger investments

### Step 5: Generate the roadmap document

Fill the roadmap template in [`reference/roadmap-templates.md`](reference/roadmap-templates.md): executive summary, investment overview (team-months, infrastructure cost change, vendor and licensing changes, key decision points), an initiative card for each Now item (business objective, current and target state, investment, timeline, top risks, owner), the same cards for Next (scope may adjust) and Later (explicit uncertainty markers), a dependency map with the critical path, a sunset plan, and the cost of doing nothing for each major initiative. Items that need a migration go to [`/migration-plan`](../migration-plan/SKILL.md); individual technology decisions go to [`/build-vs-buy`](../build-vs-buy/SKILL.md).

### Step 6: Produce executive presentation summary

Create a one-page summary for board or executive consumption using the summary template in [`reference/roadmap-templates.md`](reference/roadmap-templates.md): total investment, expected business impact, top 3 initiatives, top 3 risks with mitigations, and key decisions needed by date.

### Step 7: Review

Before finalizing, pressure-test the roadmap:

- Does the sequencing account for real team capacity (not theoretical)?
- Are there technology bets that need validation (POC, spike) before committing resources?
- Which initiatives have external dependencies (vendor timelines, regulatory deadlines)?
- Is the sunset plan realistic, or are we assuming migrations happen faster than they do?
- What's the cost of doing nothing for each major initiative?
- Will the executive audience understand why each investment matters?

## Output contract

Save the roadmap document to a folder of your choice, for example `deliverables/technology-roadmap-{{date}}.md`. The executive summary can be a separate file or a section within the roadmap.

- [ ] Every initiative names the business objective it serves, or a clear rationale (foundational work, risk reduction, compliance).
- [ ] Every initiative has an effort estimate in team-months with the math shown, an infrastructure cost impact and its dependencies.
- [ ] Initiatives sit in Now (0-3 months), Next (3-9 months) or Later (9-18 months), and Later items are marked directional.
- [ ] Sequencing respects dependencies, real team capacity (not 150% utilization) and external deadlines.
- [ ] The roadmap has a dependency map, a sunset plan and a cost of doing nothing for each major initiative.
- [ ] The executive summary fits one page with top 3 initiatives, top 3 risks and dated decisions.
- [ ] Uncertain estimates carry `[REVIEW: needs spike/POC to validate]`.
- [ ] Prose is plain and direct, with no em-dashes.

## Writing guidelines

- Connect every initiative to a business outcome. Not "upgrade to Kubernetes" but "reduce deployment time from 45 min to 5 min, enabling 3x release frequency."
- Be honest about uncertainty in Later items -- they're directional, not commitments.
- Include cost of doing nothing for each initiative. This is often the strongest argument for investment.
- Show math visibly. If you estimate 6 team-months, show how you got there.
- Mark uncertain estimates with `[REVIEW: needs spike/POC to validate]`.

## Ruled out

- Never put an initiative on the roadmap that connects to no business objective and has no clear rationale.
- Never plan for 150% utilization.
- Never present Later items as commitments; they're directional.
- Never describe an initiative by its technology alone ("upgrade to Kubernetes"); say the business outcome.
- Never duplicate a tech debt analysis that already exists; use it as the primary input.

## Not covered

- Assessing current tech debt: use [`/tech-debt-assessment`](../tech-debt-assessment/SKILL.md).
- Planning a migration in detail: use [`/migration-plan`](../migration-plan/SKILL.md).
- A single build-or-buy decision: use [`/build-vs-buy`](../build-vs-buy/SKILL.md).
- Comparing vendors for one capability: use [`/vendor-evaluation`](https://k8mak.com/skills/vendor-evaluation/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Company-wide strategy alignment: use [`/annual-strategy-review`](https://k8mak.com/skills/annual-strategy-review/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

## Examples

**Evidence:** Run more than once (four of the author's own sites, October 2026). Limit: every site has one maintainer, so the skill is untested on an engineering organisation. It was also rewritten after these runs.
