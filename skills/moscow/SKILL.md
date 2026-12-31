---
name: moscow
description: "Sort features, requirements or stories into Must Have, Should Have, Could Have and Won't Have for one release, with a reason for each, a capacity check and a scope summary to share. Use when you are negotiating scope and the tradeoffs need to be explicit. Triggers: \"MoSCoW\", \"must have vs nice to have\", \"what is in scope for this release\", \"cut scope\"."
status: stable
updated: 2026-12-25
category: Product Management
version: 1.0.0
license: MIT
distribution: public
tags: [prioritization, product-management, frameworks]
---

# /moscow -- Categorize items using MoSCoW prioritization [Stable]

Use this when you need to categorize features, requirements, or stories into Must Have, Should Have, Could Have, and Won't Have for a specific release, iteration, or scope boundary. MoSCoW is particularly useful when negotiating scope with stakeholders -- it makes tradeoffs explicit and gives everyone a shared vocabulary for priority. You walk away with a categorized table with a rationale for every item, a balance check with the capacity math shown, a stakeholder-ready scope summary, and talking points for selling the scope decision.

**Framework attribution:** MoSCoW prioritization was developed by Dai Clegg in 1994 for rapid application development ([Wikipedia, "MoSCoW method"](https://en.wikipedia.org/wiki/MoSCoW_method), which cites Clegg and Barker, *Case Method Fast-Track: A RAD Approach*, Addison-Wesley, 1994). DSDM uses it and defines the rules applied here, including the 60% limit on Must Haves ([Agile Business Consortium, "What is MoSCoW Prioritization?", DSDM Project Framework](https://www.agilebusiness.org/dsdm-project-framework/moscow-prioritisation.html)).

> **Related skills:** Use [`/2x2-prioritize`](../2x2-prioritize/SKILL.md) instead for effort/impact or other 2-axis prioritization, and [`/rice-score`](../rice-score/SKILL.md) for quantitative scoring when MoSCoW feels too subjective. Feeds [`/prd-draft`](https://k8mak.com/skills/prd-draft/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills): MoSCoW output feeds directly into the scope section of a PRD. Feeds [`/now-next-later-roadmap`](https://k8mak.com/skills/now-next-later-roadmap/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) to translate MoSCoW into a stakeholder-facing roadmap. Hands on to [`/backlog-refine`](https://k8mak.com/skills/backlog-refine/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for ongoing backlog health beyond initial categorization.

## You provide

- `{{items}}`: the features, requirements, stories, or capabilities to categorize, each with a brief description.
- `{{scope_boundary}}`: the timeframe or release these items are being prioritized for (e.g., "MVP launch", "Q2 release", "Sprint 14-15", "Phase 1 contract deliverables").
- `{{success_criteria}}`: what must be true for this release or phase to be considered successful. This defines what "Must Have" means.
- `{{constraints}}`: known capacity, timeline, budget, or technical constraints that limit what can be delivered.
- `{{stakeholders}}`: who needs to agree on these priorities, and whether there are competing views on what's essential.
- `{{personas}}` (optional): the user personas each item serves, by name if they come from [`/persona-create`](https://k8mak.com/skills/persona-create/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing: items to categorize, scope boundary, success criteria, constraints and stakeholder context.

### Step 2: Identify which personas are affected

Before categorizing, prompt the user:

> **Persona check:** Which user persona(s) does each item serve? If you have defined personas (e.g., from [`/persona-create`](https://k8mak.com/skills/persona-create/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills)), name them. If not, describe the key user types briefly.
>
> This prevents "Must Have" from meaning "the loudest stakeholder wants it" and grounds categorization in actual user need.

### Step 3: Apply MoSCoW categorization

For each item, assign a category with rationale, using the template in [`reference/templates.md`](reference/templates.md). It opens with the category definitions for this scope:

- **Must Have** -- Without this, the release fails or is not viable. Non-negotiable.
- **Should Have** -- Important and expected, but the release can ship without it. Plan to include; cut only under pressure.
- **Could Have** -- Desirable if capacity allows. Improves the release but doesn't define it.
- **Won't Have (this time)** -- Explicitly out of scope for this release. Acknowledged and deferred -- not forgotten.

Each category gets its own table: Must Haves with the persona(s) served and an estimated effort total; Should Haves with what we lose if cut; Could Haves with the trigger to include; Won't Haves with when to revisit.

### Step 4: Validate the balance

Check the categorization against the rules of thumb in the balance check in [`reference/templates.md`](reference/templates.md):

- **Must Haves should be ≤60% of capacity.** This is DSDM's rule: it recommends no more than 60% of effort on Must Haves ([Agile Business Consortium, "What is MoSCoW Prioritization?", DSDM Project Framework](https://www.agilebusiness.org/dsdm-project-framework/moscow-prioritisation.html)). If Must Haves consume all capacity, there's no room for reality. Show the current percentage.
- **Must Haves should map to success criteria.** Any that don't may be misclassified.
- **Won't Haves should be explicit, not hidden.** If stakeholders expect something that's a Won't Have, flag the misalignment now.
- **Should Haves are the negotiation zone.** Make sure the team agrees on the "What we lose if cut" column.

List potential misclassifications, each with a recommended action to resolve it.

### Step 5: Generate the scope summary

Produce the stakeholder-ready summary in [`reference/templates.md`](reference/templates.md): in scope (Must + Should), stretch (Could) and deferred (Won't) with counts and effort, the key tradeoff, and the risk if Must Haves expand (which Should Haves get cut first).

### Step 6: Selling the scope decision

Use this when stakeholders don't believe in MVP, when impact isn't clear, or when "we need all of it" is the response to any scope reduction. Categorizing items is the analytical work -- this step is the persuasion work that follows.

**When stakeholders want everything:**
- Reframe scope reduction as risk reduction: "Shipping less isn't about doing less -- it's about learning faster. Every item we defer is a bet we don't have to make yet."
- Use unknowns as arguments for smaller scope: "We have 3 open questions that affect these 5 items. Shipping the items we're confident about first lets us answer those questions with real data instead of guesses."
- Ask: "What's the smallest thing we can ship that proves the idea works?" This forces the conversation from features to evidence.

**When MVP impact isn't clear:**
- Connect Must Haves to a measurable outcome: "If we ship only the Must Haves, what number changes? If we can't answer that, we may not have the right Must Haves."
- Show the cost of delay: "Every item in Should Have adds [X] weeks. Is the value of those items worth [X] weeks of delayed learning?"
- Make Won't Haves feel safe: "Won't Have this time means we'll revisit in [specific timeframe]. It's a conscious deferral, not a cancellation."

**When stakeholders have competing priorities:**
- Use the persona column: "These 3 items serve Persona A, these 4 serve Persona B. Which persona are we optimizing for in this release?"
- Make the tradeoff explicit: "We can do all of Persona A's Must Haves or half of Persona A's and half of Persona B's. Which gives us more learning?"

### Step 7: Review and validate

Ask the user:
- Is the Must Have list genuinely non-negotiable, or are some items actually Should Haves in disguise?
- Does the team agree on the success criteria that define Must Have?
- Are the Won't Haves communicated clearly to stakeholders who might expect them?
- Is the capacity balance realistic?

Adjust as needed.

## Output contract

Present the categorized table, balance check, and scope summary as formatted text in the conversation. The user copies the output into their PRD, planning documentation, or stakeholder communication.

- [ ] Every item has a category and a rationale.
- [ ] Every Must Have connects to a stated success criterion and names the persona(s) it serves.
- [ ] Every Should Have says what we lose if cut; every Could Have names its trigger to include; every Won't Have names when to revisit.
- [ ] The capacity math is shown, and Must Haves over 60% of capacity (DSDM's limit) are flagged as a plan already at risk.
- [ ] Every item whose category depends on unknowns is flagged with how to resolve it.
- [ ] The scope summary names the key tradeoff and which Should Haves get cut first if Must Haves expand.
- [ ] No em-dashes.

## Ruled out

- Never call something a Must Have because "it would be embarrassing" or "stakeholders want it." Must Have means "the release fails without it." If the product still ships and users can still accomplish their core job, it's a Should Have at most.
- Never treat Won't Have as a trash can. It's a conscious deferral with a revisit plan, treated with the same rigor as other categories.
- Never categorize without reasoning. It invites endless re-litigation.
- Never let "Must Have" mean "the loudest stakeholder wants it." Ground it in which persona needs the item.
- Never hide Won't Haves from stakeholders who expect them.

## Not covered

- Effort/impact or other 2-axis prioritization: use [`/2x2-prioritize`](../2x2-prioritize/SKILL.md).
- Quantitative scoring when MoSCoW feels too subjective: use [`/rice-score`](../rice-score/SKILL.md).
- Ongoing backlog health beyond initial categorization: use [`/backlog-refine`](https://k8mak.com/skills/backlog-refine/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Writing the PRD the scope goes into: use [`/prd-draft`](https://k8mak.com/skills/prd-draft/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- A stakeholder-facing roadmap: use [`/now-next-later-roadmap`](https://k8mak.com/skills/now-next-later-roadmap/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
