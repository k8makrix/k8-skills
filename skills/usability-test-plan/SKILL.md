---
name: usability-test-plan
description: 'Design a usability test from objectives to moderator guide: success metrics, task scenarios, moderator and observer guides, logistics and an analysis plan. Use when you have a prototype, design or live product and need to plan an evaluative test. Triggers: "usability test", "task scenarios", "moderator guide", "test plan for this prototype".'
status: stable
updated: 2026-12-25
category: UX Research
version: 1.0.0
license: MIT
distribution: public
tags: [ux-research, testing, methodology]
---

# /usability-test-plan -- Design a usability test from objectives to moderator guide [Stable]

Use this when you have a prototype, design or live product and need to plan a usability test. You walk away with a complete test plan: objectives, success metrics, task scenarios, a moderator guide, an observer briefing, logistics and an analysis plan. This is the evaluative counterpart to [`/interview-plan`](https://k8mak.com/skills/interview-plan/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills), which covers generative research. If no decision depends on the results, don't test.

> **Related skills:** Pairs with [`/screener-design`](../screener-design/SKILL.md) for participant recruitment. Feeds [`/usability-findings`](../usability-findings/SKILL.md) and [`/research-synthesize`](https://k8mak.com/skills/research-synthesize/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for post-test analysis. Use [`/interview-plan`](https://k8mak.com/skills/interview-plan/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) instead for generative interviews, and [`/ux-audit`](https://k8mak.com/skills/ux-audit/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for heuristic evaluation without users.

## You provide

- `{{what_is_tested}}`: prototype, live product, specific flow or concept, with links or screenshots if available. Say whether the build came from a prompt (Figma Make, v0, Lovable).
- `{{research_questions}}`: what you need to learn ("Can users complete the onboarding flow without assistance?", "Where do users get confused in checkout?").
- `{{user_segment}}`: who should participate: role, experience level, familiarity with the product.
- `{{known_issues}}`: anything the team already suspects is broken, so the test can validate, not just discover.
- `{{decisions}}`: what you will do differently based on the results. If nothing, don't test.
- `{{constraints}}`: moderated or unmoderated, remote or in-person, timeline, budget, tools available (Maze, UserTesting, Lookback).

If `{{decisions}}` is empty, stop and say so. Any other gap is marked `[REVIEW: needs <the evidence>]` in the plan, never filled with a guess.

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing. By 2026 the prototype itself is often AI-generated (Figma Make, v0, Lovable), which means the first thing to test is whether the generated output holds up. Edge states, error handling, accessibility and brand fidelity may not have been designed deliberately, so call these out as priority watch areas if the build came from a prompt.

### Step 2: Define test objectives and metrics

Choose the method (moderated or unmoderated, remote or in-person) that answers the research questions within the constraints from Step 1.

Write a primary, secondary and tertiary objective, then set a target and a measurement for each success metric: task completion rate, time on task, error rate, satisfaction and critical issues found. Use the template in [`reference/test-plan-templates.md`](reference/test-plan-templates.md#step-2-objectives-and-success-metrics).

### Step 3: Write task scenarios

Design 4-7 task scenarios with the template in [`reference/test-plan-templates.md`](reference/test-plan-templates.md#step-3-task-scenarios): scenario, success criteria, metrics to capture, and what to watch for. Each scenario should:
- Describe a realistic goal, not a set of instructions ("You want to invite a teammate to your project" not "Click the settings gear, then click Team Members").
- Start with context that grounds the participant in a realistic situation.
- Be completable in 2-5 minutes.
- Not reveal the expected path.

Task design rules:
- Order tasks from simple to complex. Build participant confidence before testing harder flows.
- Include at least one task that tests error recovery (e.g., "You accidentally deleted something, now recover it").
- Include one open-ended exploration task if time allows ("Look around and tell me what you think this product does").
- Avoid jargon the product uses internally; use the participant's language.

### Step 4: Write the moderator guide

Fill in the moderator guide in [`reference/test-plan-templates.md`](reference/test-plan-templates.md#step-4-moderator-guide): before the session (5 min), warm-up (3-5 min), task execution (25-40 min) with a post-task rating and follow-ups after each task, and debrief (5-10 min). Include the moderator rules from the template.

### Step 5: Write the observer briefing

Fill in the observer briefing in [`reference/test-plan-templates.md`](reference/test-plan-templates.md#step-5-observer-briefing): the observer's silent role, what to capture (completion, errors, quotes, body language, workarounds) and the note-taking template, one per task per participant.

### Step 6: Logistics and schedule

Fill in the logistics table in [`reference/test-plan-templates.md`](reference/test-plan-templates.md#step-6-test-logistics): format, setting, tool, participants (typically 5-6 per round), session length (45-60 min typical), schedule (max 3-4 sessions per day to avoid moderator fatigue), recording consent and recruitment through [`/screener-design`](../screener-design/SKILL.md).

### Step 7: Plan the AI-assisted analysis pass

Decide before the first session how recordings and notes become findings. As of 2026, AI synthesis has crossed from gimmick to genuine leverage: tools like Dovetail auto-transcribe and theme-tag sessions, and AI-native repositories like Notably and Marvin auto-cluster repeated themes and draft insight summaries. In a [Forrester study paid for by Dovetail (2025)](https://tei.forrester.com/go/dovetail/CustomerInsights/docs/TheTEIOfDovetail.pdf), one research lead estimated it "saves about 50% on the individual analysis stage"; treat that as one customer's estimate, not a measured average. It can also shorten manual affinity mapping.

Plan it with the analysis table in [`reference/test-plan-templates.md`](reference/test-plan-templates.md#step-7-analysis-plan): transcription, first clustering pass, human verification, severity calls and decision mapping, each with an owner.

Rules for the AI pass:
- AI does the first clustering pass, never the final call. Treat auto-generated themes as a draft to verify, not a verdict to ship.
- Every theme the tool surfaces must trace back to a real clip or quote before it makes the report. AI clustering can over-merge distinct problems or invent a pattern from two coincidental phrasings, so spot-check the source for each cluster.
- Severity (Critical / Major / Minor) stays human. Whether a snag blocks the core flow is a judgment call, not a tagging task.
- Hand the verified clusters to [`/research-synthesize`](https://k8mak.com/skills/research-synthesize/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for the full write-up.

### Step 8: Review and validate

Ask the user:
- Are the task scenarios realistic? Would a real user encounter these goals?
- Is the success criteria clear enough that two observers would agree on pass/fail?
- Are we testing the right things? (The hardest part of usability testing is testing the right questions, not running the sessions.)
- Anything missing from the observer briefing?

Present the test plan as formatted text in the conversation. The user copies it into their research documentation or shares it with the team.

## Output contract

- [ ] The plan names the decision the results will inform.
- [ ] Objectives are ranked primary, secondary, tertiary.
- [ ] Every success metric has a measurable target ("80% complete without assistance", never "users like it") and a stated way to measure it.
- [ ] There are 4-7 task scenarios, ordered simple to complex, each a realistic goal in the participant's language, completable in 2-5 minutes, without revealing the path.
- [ ] At least one task tests error recovery.
- [ ] Every task has success criteria clear enough that two observers would agree on pass/fail.
- [ ] The moderator guide covers before the session, warm-up, task execution and debrief, and carries the moderator rules.
- [ ] The observer briefing includes the note-taking template.
- [ ] Logistics name participants per round (typically 5-6) and no more than 3-4 sessions per day.
- [ ] The analysis plan keeps human verification and severity calls with a person, not the tool.
- [ ] If the build came from a prompt, edge states, error handling, accessibility and brand fidelity are listed as priority watch areas.
- [ ] Prose is plain and direct, with no em-dashes.

## Writing guidelines

- Task scenarios must sound like real goals, not instructions. Test the "would a human say this?" bar.
- Success metrics must be measurable.
- The moderator guide is a safety net, not a rigid script. The moderator should adapt to what happens in the session.
- Observer notes matter more than you think. Train observers before the first session if possible.
- 5 participants finds about 85% of usability problems, on a model that assumes each participant finds about 31% ([Nielsen, "Why You Only Need to Test with 5 Users", Nielsen Norman Group, 2000](https://www.nngroup.com/articles/why-you-only-need-to-test-with-5-users/)). You almost never need more than 6 per round.

## Ruled out

- Never plan a test when no decision depends on the results.
- Never write a task as instructions ("Click the settings gear") or reveal the expected path.
- Never explain the interface during a session. If a participant asks "What does this button do?", respond "What do you think it does?"
- Never help a participant unless they are completely stuck for 60+ seconds, and then offer one neutral prompt ("What would you try next?") before giving a hint.
- Never let observers interact with the participant.
- Never let the AI pass make the final call or assign severity, and never report a theme that does not trace back to a real clip or quote.

## Not covered

- Recruiting and screening participants: use [`/screener-design`](../screener-design/SKILL.md).
- Turning session notes into severity-scored findings: use [`/usability-findings`](../usability-findings/SKILL.md).
- Broader research synthesis: use [`/research-synthesize`](https://k8mak.com/skills/research-synthesize/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Generative interviews: use [`/interview-plan`](https://k8mak.com/skills/interview-plan/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Heuristic evaluation without users: use [`/ux-audit`](https://k8mak.com/skills/ux-audit/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
