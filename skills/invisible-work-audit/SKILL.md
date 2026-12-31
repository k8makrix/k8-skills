---
name: invisible-work-audit
description: >-
  Build the value case for a product ops or other operational team: an activity
  inventory, what breaks if the work stops, a time and dollar estimate, and a
  narrative for leadership. Use when leaders question what an ops team does or
  whether to fund it. Triggers: "invisible work", "justify my team", "what
  breaks if this disappears", "hidden labor", "what does product ops do".
status: stable
updated: 2026-12-27
category: Engagement Management
version: 1.0.0
license: MIT
distribution: public
tags: [operations, assessment, product-ops]
---

# /invisible-work-audit -- Surface the invisible operational work that keeps everything running [Stable]

Use this when a product ops team, or any operational function, needs to articulate its value to leadership, and the work that keeps everything running has gone unnoticed because it works. You walk away with a categorized activity inventory, "what breaks if this disappears" scenarios, a quantification and financial valuation with the math shown, a leadership narrative and recommendations.

> **Related skills:** Use [`/product-ops-assessment`](https://k8mak.com/skills/product-ops-assessment/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for a full maturity assessment of the product ops function. Use [`/role-clarity-facilitator`](https://k8mak.com/skills/role-clarity-facilitator/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for role overlap issues.

## You provide

- `{{ACTIVITIES}}`: the things the team handles. Rough, messy or incomplete is fine.
- `{{TEAM_SIZE}}` (optional): how many people do this work.
- `{{ORG_CONTEXT}}` (optional): company size, stage, who the team reports to.
- `{{CONCERN}}` (optional): for example "headcount freeze", "leadership questioning ROI", "team is burning out".

## Process

The core challenge: when product ops is working well, it's invisible. Leadership stops noticing. Christine Itwaru calls this ["the curse of competence"](https://www.theproductheart.com/p/good-product-ops-is-still-the-backbone): "It's when you're really good and people stop noticing the effort behind the ease." Your job is to make the invisible visible.

### Step 1: Categorize the activity inventory

Group `{{ACTIVITIES}}` into these categories:
- **Foundation work:** systems, tools and processes that keep the product org running (tool maintenance, data pipelines, process design).
- **Amplification work:** work that makes PMs, engineers and GTM teams more effective (enablement, VoC synthesis, reporting, cross-functional coordination).
- **Shield work:** work that prevents problems (quality gates, governance, risk monitoring, compliance).
- **Strategic work:** work that directly drives business outcomes (adoption campaigns, planning systems, measurement frameworks).

For each activity, note the category, who benefits (PMs, leadership, sales, engineering, customers), frequency (daily, weekly, quarterly, ad hoc) and what would happen if it stopped. The layout is in [`reference/illustration.md`](reference/illustration.md).

### Step 2: Build the "what breaks" scenarios

For each category, describe what happens if this work disappears for:
- **1 week:** immediate friction
- **1 month:** visible breakdown
- **1 quarter:** systemic damage

Be specific and connect to business outcomes (revenue, retention, velocity, morale). The Invisible Impact section of [`reference/illustration.md`](reference/illustration.md) shows the shape.

### Step 3: Quantify where possible

For each major activity cluster, estimate impact using:
- **Time saved for others:** hours per week given back to PMs, engineers or GTM.
- **Decisions enabled:** how many decisions rely on this work.
- **Risk avoided:** what incidents, misalignments or failures were prevented.
- **Velocity impact:** how this affects shipping speed or planning accuracy.

These are estimates. Flag where precision is low. The Quantification Framework section of [`reference/illustration.md`](reference/illustration.md) shows the shape.

### Step 4: Put dollar figures on it

- **Time-to-money conversion:** for each major activity cluster, multiply the hours saved for others by the recipient's fully loaded hourly cost. If product ops saves 8 PMs 12 hours/week each, and a PM's loaded cost is $95/hr, that's 8 × 12 × $95 = $9,120/week in recovered capacity. Show the math.
- **Risk prevention value:** for Shield work, estimate the cost of the incidents it prevents: one misaligned launch that damages a key account relationship, one compliance gap that triggers an audit, one data inconsistency that leads to a bad strategic decision. Put a rough dollar figure on 2-3 specific scenarios.
- **Staffing ROI:** compare the total cost of the team (salaries, tools, overhead) to the total value generated (time savings + risk prevention + velocity impact). Express it as a simple ratio: "For every $1 spent on product ops, the org recovers $X in PM capacity and avoided costs."

| Metric | Estimate | Confidence |
|--------|----------|-----------|
| Weekly PM capacity recovered (hours) | [X] | [Low/Med/High] |
| Annual value of recovered capacity | [$X] | [Low/Med/High] |
| Estimated risk prevention value (annual) | [$X] | [Low/Med/High] |
| Product ops team cost (annual) | [$X] | [Known] |
| **ROI ratio** | **[X]:1** | [Low/Med/High] |

This isn't about false precision. It's about giving leadership a number to anchor on. "The team is valuable" is an opinion. "The team generates $X in value for every $1 we spend" is an argument. Flag speculative numbers with `[REVIEW: estimate needs validation]`.

### Step 5: Generate the output

Assemble the sections in **Output contract**. The leadership narrative is 2-3 paragraphs a product ops leader could use or adapt, written in a direct, evidence-based tone: not defensive, not pleading. It focuses on business outcomes enabled, not activities performed.

For a full maturity assessment of the function, hand off to [`/product-ops-assessment`](https://k8mak.com/skills/product-ops-assessment/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills); for role overlap, to [`/role-clarity-facilitator`](https://k8mak.com/skills/role-clarity-facilitator/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

## Output contract

Sections, in order:

1. **Activity Inventory:** a categorized table of all activities with beneficiaries, frequency and consequences of stopping.
2. **The Invisible Impact:** for each category (Foundation, Amplification, Shield, Strategic): what the team does, who benefits, what breaks without it (1 week / 1 month / 1 quarter).
3. **Quantification Framework:** time savings estimates, decision support metrics, risk prevention value, velocity impact.
4. **Financial Valuation:** the Step 4 conversions and the metric table.
5. **Leadership Narrative:** 2-3 paragraphs.
6. **Recommendations:** activities that should be more visible (regular reporting, shared dashboards); activities that could be automated or eliminated; activities that are underinvested (team stretched too thin); how to measure product ops effectiveness going forward.

- [ ] Every activity has a category, a beneficiary, a frequency and a consequence of stopping.
- [ ] Every category has 1-week, 1-month and 1-quarter scenarios tied to a business outcome.
- [ ] Every dollar figure shows its math, and every estimate has a confidence level.
- [ ] Speculative numbers carry `[REVIEW: estimate needs validation]`; anything needing the user's judgment carries a `[REVIEW: ...]` marker.
- [ ] The narrative talks about business impact, not activity volume, and is confident, not defensive.
- [ ] High-impact and low-impact work are distinguished honestly.
- [ ] The whole audit is scannable in under 5 minutes.
- [ ] Prose is direct, grounded and warm, with no em-dashes.

This is a working document; adapt it for leadership presentations as needed.

## Ruled out

- Never lead with activity volume. "We run 47 processes" is meaningless. "We prevented 3 misaligned launches last quarter" is powerful.
- Never claim all invisible work is equally valuable; be honest about what's high-impact and what's low-impact.
- Never write the narrative in a defensive or pleading tone.
- Never present a dollar figure without the math, or an estimate as precise when it isn't.

## Not covered

- A full maturity assessment of the product ops function: use [`/product-ops-assessment`](https://k8mak.com/skills/product-ops-assessment/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Role overlap between ops and other functions: use [`/role-clarity-facilitator`](https://k8mak.com/skills/role-clarity-facilitator/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.

Invented example, not a real run: [`reference/illustration.md`](reference/illustration.md).
