---
name: community-engagement-playbook
description: >-
  Design a community strategy with platform choice, member journey, engagement
  rituals, moderation, an ambassador program and health metrics. Use when
  launching a community, reviving a stagnant one, or formalizing one that grew
  organically. Triggers: "community strategy", "community building",
  "engagement rituals", "ambassador program".
status: stable
updated: 2026-12-25
category: Content & Communication
version: 1.0.0
license: MIT
distribution: public
tags: [community, engagement, playbook]
---

# /community-engagement-playbook -- Design community strategy with engagement rituals and metrics [Stable]

Use this when you need to design or revitalize a community strategy: launching a new community, reviving a stagnant one, or formalizing a community that grew organically. You walk away with a platform selection rationale, a member journey map, engagement rituals, moderation guidelines, an ambassador program design and a health metrics framework, usable as a launch plan for a new community or a restructuring plan for an existing one. Community building is slow, needs consistent effort, and most communities fail from neglect, not from lack of features; the plan is honest about what it takes.

> **Related skills:** Aligns with `/social-media-strategy` for broader channel planning. Uses audience insights from [`/audience-segmentation`](https://k8mak.com/skills/audience-segmentation/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills). Retention patterns complement `/customer-expansion-playbook`.

## You provide

- `{{COMMUNITY_GOAL}}`: what the community is for, for example "Build a peer network for product leaders at health tech companies" or "Create a user community to reduce support load and increase retention". A goal that is too broad ("a community for everyone") gets flagged in Step 1.
- `{{TARGET_MEMBERS}}`: who joins, specifically, for example "VP/Director-level product managers at Series B+ health tech startups, 50-500 employees".
- `{{PLATFORM_PREFERENCE}}` (optional): for example "Leaning toward Slack" or "No preference, recommend one". If blank, the skill recommends.
- `{{TEAM_CAPACITY}}`: who runs it and for how long, for example "1 community manager, 10 hours/week" or "No dedicated community person, founder will manage".
- `{{EXISTING_COMMUNITY}}` (optional): for example "Have a 200-person Slack workspace that is mostly quiet" or "Starting from scratch".
- `{{BUDGET}}` (optional): for example "Platform costs only, no paid events" or "$2K/month for tools and events".

## Process

### Step 1: Platform selection

Template: [`reference/templates.md`](reference/templates.md), Step 1. Each template there carries its worked prompts.

If the community goal is too broad, flag it and recommend narrowing to a specific audience segment before proceeding.

Recommend the right platform based on the goal, audience and capacity. Compare Slack, Discord, Circle, Facebook Groups and a forum (Discourse) on audience fit, async vs real-time, discoverability, moderation tools, cost at scale, content persistence and team capacity match. Add the setup essentials: channel or space structure, onboarding flow, integrations needed. If the audience skews heavily toward a specific platform (developers toward Discord, executives toward Slack), weight that heavily in the recommendation and note it explicitly.

### Step 2: Member journey mapping

Template: [`reference/templates.md`](reference/templates.md), Step 2.

Design the path from stranger to community ambassador in four stages: Newcomer (Day 1-7), Regular (Week 2-8), Contributor (Month 2-6) and Ambassador (Month 6+). Each stage gets its entry trigger, what keeps or rewards members there, and an observable success signal. Close with the drop-off table: no response to a first post, repetitive content, unrecognized effort, ambassador burnout, each with a specific mitigation.

### Step 3: Engagement rituals

Template: [`reference/templates.md`](reference/templates.md), Step 3.

Design recurring activities that create habit and belonging, daily, weekly, monthly and quarterly, each with an owner and an effort estimate. Total the weekly time commitment and compare it with `{{TEAM_CAPACITY}}`. If the total exceeds stated capacity, flag it: `[REVIEW: ritual calendar requires approximately X hours/week, which exceeds the stated capacity of {{TEAM_CAPACITY}}. Recommend cutting the named rituals or increasing capacity.]`

### Step 4: Moderation guidelines

Template: [`reference/templates.md`](reference/templates.md), Step 4.

Write the community rules to post visibly, the four-step enforcement ladder (gentle redirect, formal warning, temporary mute of 24-48 hours, removal), who moderates, a response time target, the escalation path, and the edge cases to plan for.

### Step 5: Ambassador/champion program

Template: [`reference/templates.md`](reference/templates.md), Step 5.

Design the program: name, selection criteria, benefits, responsibilities, cohort size and renewal cycle.

### Step 6: Health metrics

Template: [`reference/templates.md`](reference/templates.md), Step 6.

Define growth, engagement and value metrics, each with a definition, a target and a measurement frequency, and the health dashboard cadence (weekly, monthly, quarterly). The value metrics include a business-impact metric specific to `{{COMMUNITY_GOAL}}`.

Set DAU/MAU targets against these benchmarks, a practitioner rule of thumb: under 5% is stagnant, 5-15% is typical, 15-30% is healthy, 30%+ is exceptional.

## Output contract

The playbook has six sections in step order, each in its template from `reference/templates.md`.

- [ ] The platform recommendation is justified with specific criteria from the comparison table, not popularity ("Slack is popular" is not a reason).
- [ ] An audience that skews toward one platform is named and weighted in the recommendation.
- [ ] Every member journey stage has an observable success signal ("posted 3+ times in the first 2 weeks", not "they feel connected").
- [ ] Every ritual has an owner and an effort estimate, and the weekly total fits `{{TEAM_CAPACITY}}` or carries the capacity `[REVIEW]` flag.
- [ ] Moderation has specific enforcement steps, an owner per step and a response time target.
- [ ] DAU/MAU targets sit within the benchmark bands; none is unrealistic.
- [ ] A too-broad goal was flagged with a recommended narrower segment before the plan was built.
- [ ] Every section is executable by the stated team within the stated capacity. No aspirational fluff.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Ruled out

- Never justify a platform with "it's popular"; use specific criteria.
- Never write a journey success signal that cannot be observed.
- Never design a program that needs more hours than the team has, for example 20 hours/week for a team with 5 hours/week available.
- Never write moderation guidelines that stop at "be nice". Communities die from under-moderation more often than over-moderation.
- Never set unrealistic DAU/MAU targets.
- Never build the plan on a goal that is too broad; narrow it first.

## Not covered

- Broader social channel planning: use `/social-media-strategy`.
- Defining the audience segments first: use [`/audience-segmentation`](https://k8mak.com/skills/audience-segmentation/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Expanding revenue from existing customers: use `/customer-expansion-playbook`.
- Your own week of participation in other people's communities: use `/community-week`.

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
