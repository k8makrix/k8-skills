---
name: diary-study-plan
description: 'Plan a diary study from objectives to analysis framework: study parameters, prompts, check-in cadence, participant guide and analysis phases. Use when you need to understand behavior, routines or adoption that unfold over days or weeks, in context. Triggers: "diary study", "longitudinal research", "how do people use it over time", "experience sampling".'
status: stable
updated: 2026-12-25
category: UX Research
version: 1.0.0
license: MIT
distribution: public
tags: [ux-research, longitudinal, methodology]
---

# /diary-study-plan -- Plan a diary study from objectives to analysis framework [Stable]

Use this when you need to understand behavior, experiences, or routines over time, not just at a single moment. Diary studies capture what happens in context, across days or weeks, when a researcher isn't watching. You walk away with a complete study plan: objectives, prompt design, check-in cadence, participant guidance, and analysis approach. Best for understanding habits, pain points in workflows, emotional journeys, or adoption patterns that unfold over time.

> **Related skills:** Use [`/research-prioritize`](https://k8mak.com/skills/research-prioritize/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) to decide whether a diary study is the right method. Feeds into [`/research-synthesize`](https://k8mak.com/skills/research-synthesize/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for cross-participant analysis and [`/research-readout`](https://k8mak.com/skills/research-readout/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for stakeholder presentation. For one-time evaluative testing, use [`/usability-test-plan`](../usability-test-plan/SKILL.md) instead.

## You provide

- `{{research_questions}}`: what you need to understand over time (e.g., "How do users integrate the product into their daily workflow?" or "What triggers users to abandon a habit-forming feature?").
- `{{behavior_window}}`: the timeframe that captures the behavior. One-time events need days, habit formation needs weeks, seasonal patterns need months.
- `{{participants}}`: who should participate: role, segment, experience level, relationship to the product or behavior.
- `{{decisions}}`: what will change based on what you learn. If nothing, don't run a diary study.
- `{{constraints}}`: budget, participant incentives, tools available (dscout, Indeemo, Google Forms, Slack channel, dedicated app), team capacity for ongoing engagement.
- `{{prior_research}}` (optional): what you already know. Diary studies work best when you've done enough qualitative work to know what to look for.

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing.

### Step 2: Define study structure

Fill the objectives and study parameters block in [`reference/diary-study-plan-template.md`](reference/diary-study-plan-template.md): a primary, secondary and tertiary objective, then duration ([NN/g](https://www.nngroup.com/articles/diary-studies/) describes studies running from a few days to a month or longer; as a rule of thumb, 3-14 days is typical, 2-4 weeks for habits and 4-8 weeks for seasonal behavior), participants (8-15 typical, within NN/g's ranges of about 5-12 for small discovery projects and 12-30 for large ones, and more than interviews because some will drop off), entry frequency (1-3 per day, or event-triggered), entry effort (a rule of thumb: target 2-5 minutes, maximum 10), incentive (per-entry micro-incentive plus completion bonus, with the total sized at about $40 per hour of expected effort for a general US sample, as NN/g suggests) and tool.

### Step 3: Design diary prompts

Write prompts for participants to respond to at each entry point, using the diary prompts block in [`reference/diary-study-plan-template.md`](reference/diary-study-plan-template.md): the trigger (time-based, event-based or both), up to five required fields, rotating prompts by day range, and a weekly reflection for studies over 7 days. Prompts should be:
- Short and specific (participants are logging in the moment, not writing essays)
- Grounded in observable behavior ("What just happened?") not abstract reflection ("How do you feel about productivity?")
- A mix of structured (quick to answer) and open-ended (rich but optional)

Prompt design rules:
- Front-load easy prompts. Build participant confidence before asking for deeper reflection.
- Alternate prompt types to prevent fatigue. Don't ask the same thing every day.
- Include at least one photo/screenshot prompt -- visual data is often more revealing than text.
- Keep required fields to 5 or fewer. Make rich prompts optional.
- Write prompts in second person, present tense: "What are you doing right now?" not "Describe your experience."

### Step 4: Plan check-in cadence

Fill the researcher check-in schedule and dropout mitigation in [`reference/diary-study-plan-template.md`](reference/diary-study-plan-template.md): a Day 0 onboarding call, a Day 1 review of first entries, individual check-ins, a mid-study review, a closing reminder and a Day N+1 exit interview; then the escalating responses to Day 1 silence, 2+ missed entries and Day 3+ silence. Recruit 20-30% over target to account for expected attrition. [NN/g](https://www.nngroup.com/articles/diary-studies/) advises over-recruiting for dropouts; the 20-30% is a rule of thumb, not a measured rate.

### Step 5: Plan analysis approach

Lay out the four-phase analysis framework in [`reference/diary-study-plan-template.md`](reference/diary-study-plan-template.md): entry-level coding (activity, context, sentiment, pain points, bright spots), participant journeys over the study period, cross-participant themes, and reporting with representative quotes, photos and journey visualizations through [`/research-synthesize`](https://k8mak.com/skills/research-synthesize/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) and [`/research-readout`](https://k8mak.com/skills/research-readout/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

### Step 6: Logistics and participant guide

Write the participant guide from [`reference/diary-study-plan-template.md`](reference/diary-study-plan-template.md), to share with participants: what we're asking, how to log entries, tips for great entries, who to contact for questions or tech issues and how fast they will hear back, and incentive details.

### Step 7: Review and validate

Ask the user:
- Is the study duration long enough to capture the behavior you care about? (Too short misses patterns. Too long causes dropout.)
- Are the prompts answerable in 2-5 minutes? (Time yourself.)
- Is the trigger clear? Will participants know when to log an entry?
- Do you have capacity for daily check-ins during the study? (Diary studies require active researcher engagement.)
- Is the incentive appropriate for the effort? (Under-incentivized studies have high dropout.)
- What will you do with the data? (If you can't articulate the analysis plan, simplify the prompts.)

Present the study plan as formatted text in the conversation. The user adapts it to their research documentation and tool of choice.

## Output contract

- [ ] Objectives are ranked primary, secondary and tertiary, and tied to the decisions the study informs.
- [ ] Every study parameter is filled: duration, participants, entry frequency, entry effort, incentive, tool.
- [ ] The trigger says when to log an entry; required fields are 5 or fewer, with at least one photo or screenshot prompt.
- [ ] Prompts are in second person, present tense, grounded in observable behavior, and rotate across days.
- [ ] The check-in schedule runs from an onboarding call to an exit interview, with dropout mitigation and over-recruitment.
- [ ] The analysis framework covers all four phases.
- [ ] A participant guide in plain language is included.
- [ ] No em-dashes.

## Diary study design rules

- **Diary studies measure behavior in context, over time.** If you only need a snapshot, use interviews or usability testing instead.
- **Entry fatigue is the enemy.** Keep required prompts short. Rotate optional prompts. Thank participants frequently.
- **The exit interview is where the magic happens.** The diary entries are raw material. The exit interview is where you explore patterns with the participant and validate your interpretation.
- **Recruit heavy, expect attrition.** Plan for 20-30% dropout, a rule of thumb rather than a measured rate. A study that needs 10 completions should recruit 13-15.
- **Photos and screenshots are underrated.** They capture context that words miss. Make media prompts easy and optional.
- **Don't run a diary study when you should run interviews.** If you already know what happens and just need to understand why, interviews are faster and cheaper.

## Ruled out

- Never run a diary study when nothing will change based on what you learn.
- Never run a diary study for a snapshot, or when you already know what happens and just need to know why; use interviews or usability testing.
- Never ask the same thing every day; alternate prompt types to prevent fatigue.
- Never make more than 5 fields required; make rich prompts optional.
- Never respond to missed entries with guilt; send encouragement.
- Never ask for abstract reflection ("How do you feel about productivity?") where an observable prompt ("What just happened?") works.

## Not covered

- Deciding whether a diary study is the right method: use [`/research-prioritize`](https://k8mak.com/skills/research-prioritize/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Synthesizing entries across participants: use [`/research-synthesize`](https://k8mak.com/skills/research-synthesize/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Presenting findings to stakeholders: use [`/research-readout`](https://k8mak.com/skills/research-readout/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- One-time evaluative testing: use [`/usability-test-plan`](../usability-test-plan/SKILL.md).
- Recruiting participants: use [`/screener-design`](../screener-design/SKILL.md).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
