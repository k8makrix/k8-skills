---
name: first-14-days
description: >-
  Write a day-by-day plan for the first 14 days of a fractional or consulting
  engagement: a value thesis, who to meet, what to deliver and the operating
  rhythm. Use when you have signed a new engagement and need to prove value
  fast. Triggers: "first two weeks with a new client", "fractional onboarding
  plan", "first 14 days", "how do I start this engagement".
status: stable
updated: 2026-12-27
category: Engagement Management
version: 1.0.0
license: MIT
distribution: public
tags: [consulting, onboarding, engagement]
---

# /first-14-days -- Plan the first 14 days of a fractional engagement to prove value fast [Stable]

Use this when you've signed a fractional engagement and need to design the first two weeks to build trust, demonstrate value and establish your operating rhythm. The first 14 days determine whether you're seen as a strategic partner or an expensive observer. You walk away with a day-by-day personal operating plan: value thesis, three phases, a communication plan and success criteria.

## You provide

- `{{engagement_type}}`: embedded fractional, sprint, advisory or diagnostic.
- `{{Client}}`: company name, size, industry, stage.
- `{{Your Role}}`: the title or function you're filling (for example Fractional CPO, Interim PM Lead, Product Strategy Consultant).
- `{{sponsor}}`: who hired you, what they expect, and what "success in 30 days" looks like to them.
- `{{team}}`: who you'll work with daily, how many people, and their current morale.
- `{{known_problems}}`: the stated reason for bringing you in.
- `{{access}}`: the tools, systems, repos and meetings you already have access to.
- `{{hours}}`: hours per week you have.
- `{{landmines}}` (optional): anything politically sensitive: a previous consultant who didn't work out, a recent reorg, a departed leader.
- `{{date}}`: the start date.

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing.

### Step 2: Define the value thesis

Before planning tactics, articulate what value you'll demonstrate, using the value thesis template in [`reference/plan-templates.md`](reference/plan-templates.md): what the sponsor hired you for, what you think the real problem might be (an initial hypothesis, to be validated or revised), the fastest way to demonstrate value in 14 days, and the thing you must NOT do.

### Step 3: Design the 14-day plan

Organize around three phases, each with the day-by-day table in [`reference/plan-templates.md`](reference/plan-templates.md):

- **Days 1-3, Orient.** Learn fast without being a burden; you are earning the right to have opinions. Sponsor 1:1, access setup, reading existing artifacts, observing the team, first batches of 1:1s, reviewing metrics.
  - Listen more than you talk. Your ratio should be 80% listening, 20% asking questions.
  - Don't propose solutions yet. Even if you see the answer on day 1, you haven't earned the credibility to be heard.
  - Send the sponsor a written summary at end of day 3: "Here's what I've observed, here's what I'm investigating, here's my plan for next week."
- **Days 4-7, Diagnose.** Form a working hypothesis and test it. Finish the listening tour, observe ceremonies, synthesize a private draft diagnosis, pick and deliver one quick win, and send an end-of-week synthesis to the sponsor.
  - A quick win is visible to the team and/or sponsor, achievable within your current authority (no approvals needed), addresses a pain point people have mentioned, carries low risk of unintended consequences, and is NOT a major strategic decision; those need more context.
  - Good and bad quick wins are listed in [`reference/plan-templates.md`](reference/plan-templates.md).
- **Days 8-14, Demonstrate.** Show a credible path forward. Refine the diagnosis, design a first recommendation, test it with 1-2 allies, present to the sponsor, begin executing on the agreed direction, and document the ongoing rhythm.

### Step 4: Design the communication rhythm

Fill the communication plan in [`reference/plan-templates.md`](reference/plan-templates.md): daily sponsor observations in days 1-7 (2-3 bullets, no asks), a written memo at end of day 3, a week 1 synthesis at end of day 7, a diagnosis and recommendation meeting at end of day 14, and the team's ongoing cadence after day 14.

### Step 5: Define success criteria

Fill the 14-day success criteria and red flags in [`reference/plan-templates.md`](reference/plan-templates.md).

## Output contract

Deliver a single 14-day plan document with all sections filled in. Format it as a personal operating plan: it is for the consultant, not the client, though the communication plan and success criteria can be shared with the sponsor.

```
# First 14 Days: {{Client}} -- {{Your Role}}
**Start date:** {{date}}
**Hours/week:** {{hours}}

## Value Thesis
(From Step 2)

## Day-by-Day Plan
(From Step 3 -- all three phases)

## Communication Plan
(From Step 4)

## Success Criteria
(From Step 5)

## Notes
(Space for the consultant to capture observations as the 14 days unfold)
```

- [ ] The value thesis names the thing you must NOT do.
- [ ] All three phases have a filled day-by-day table, and the plan fits `{{hours}}`.
- [ ] No solution is proposed before Day 4, and the end-of-day-3 summary to the sponsor is scheduled.
- [ ] At least one quick win is chosen and delivered in Days 4-7, and it meets every selection criterion.
- [ ] The communication plan covers days 1-7, day 3, day 7, day 14 and after.
- [ ] The success criteria and red flags are included.
- [ ] Anything that depends on client context is marked with `{{handlebars}}`; assumptions carry `[REVIEW: assumption that needs validation]`.
- [ ] Written as a personal operating playbook (direct, practical, no fluff), with no em-dashes.

## Writing guidelines

- This plan is for the consultant, so write it as a personal operating playbook: direct, practical, no fluff.
- The first 14 days are about earning trust, not demonstrating brilliance. Sequence accordingly.
- Quick wins are mandatory, not optional. You need to show value before you can ask for more authority.
- Mark anything that depends on client context with `{{handlebars}}`.
- Mark assumptions with `[REVIEW: assumption that needs validation]`.

## Ruled out

- Never propose solutions in Days 1-3, even if you see the answer on day 1.
- Never skip the quick win; it is mandatory, not optional.
- Never pick a quick win that reorganizes the team, rewrites the roadmap, changes the tech stack, fires someone, or needs organizational authority you haven't built yet.
- Never try to fix everything at once.
- Never make recommendations based on what you assumed rather than what you learned.

## Not covered

- Anything after day 14 beyond setting the operating rhythm: this skill stops there.

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
