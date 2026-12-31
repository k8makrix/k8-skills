---
name: training-retro
description: >-
  Run a 15-minute end-of-day retro during a multi-day training, workshop or
  boot camp and turn it into tomorrow's curriculum changes. Use when you are a
  trainer mid-course and need to adjust pace and exercises, not review team
  delivery. Triggers: "training retro", "end of day retro", "workshop
  feedback", "boot camp daily retro".
version: 1.0.0
license: MIT
distribution: public
tags: [facilitation, retrospectives, training]
status: experimental
updated: 2026-12-27
category: Facilitation & Ceremonies
---

# /training-retro -- Workshop-specific retrospective format [Experimental]

Use this when you are in the middle of a multi-day training, workshop or boot camp and need a quick end-of-day retro to adjust tomorrow's curriculum. You walk away with a 15-minute retro script and an instructor-only list of curriculum adjustments. It is a trainer's feedback loop, shorter and faster than a delivery retro, focused on learning pace and exercise effectiveness rather than team performance. For a team's retrospective after an iteration, use [`/retro-facilitator`](https://k8mak.com/skills/retro-facilitator/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

> **Related skills:** Variant of [`/retro-facilitator`](https://k8mak.com/skills/retro-facilitator/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) (team delivery retro). Used by `/d-and-f-boot-camp` at the end of each curriculum day.

## You provide

- `{{TRAINING_DAY}}`: which day of the training this is. Early retros focus on pace and clarity; later retros focus on application and confidence.
- `{{topics}}`: the sessions and exercises covered today, so the retro can reference them specifically.
- `{{participants}}`: how many. Under 10 can do a full-group round-robin; over 10 should use sticky notes.
- `{{signals}}` (optional): what you picked up during the day: confused faces during a session, high energy during an exercise, someone disengaged, pacing issues.
- `{{time}}`: how much time you have. 15 minutes is the target, 20 the maximum.

## Process

### Step 1: Gather context

Ask the user for anything in **You provide** that is missing. If the training follows a `/d-and-f-boot-camp` curriculum, take `{{topics}}` from that day's schedule. Longer than 20 minutes cuts into participants' energy for tomorrow.

### Step 2: Generate the retro script

Fill [`reference/retro-script.md`](reference/retro-script.md) for `{{TRAINING_DAY}}`: setup with three columns (**Worked** | **Adjust** | **More Of**), 3 minutes of silent writing, 5 minutes of share and cluster, 3 minutes of instructor response, a 1-minute closing confidence check on a 1-5 scale, and the instructor-only curriculum adjustment notes. Pick sticky notes or round-robin from `{{participants}}`, and reference `{{topics}}` by name.

### Step 3: Review and adjust

Present the filled [`reference/retro-script.md`](reference/retro-script.md) script and ask:
- Is 15 minutes realistic given your participants? (Some groups are more vocal and need more time for sharing.)
- Are there specific curriculum concerns you want to probe? (You can add a targeted question like "Was the hypothesis exercise clear enough to do on your own?")
- Do you want a confidence check at the end? (Useful for calibrating, but can be cut if time is tight.)

Adjust based on feedback. Present the script as formatted text in the conversation for the trainer to use at end of day.

## Output contract

- [ ] The script runs 15 minutes, and never more than 20.
- [ ] It uses exactly three columns: Worked, Adjust, More Of.
- [ ] The format (sticky notes or round-robin) matches the group size.
- [ ] The instructor response names the top 2-3 themes per column and states specific adjustments for tomorrow, or explains why a request can't be accommodated.
- [ ] The closing confidence check is included, unless the trainer chose to cut it.
- [ ] The curriculum adjustment notes cover sessions to extend, compress or cut, exercises to redesign, participants who may need coaching, and energy level.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Ruled out

- Never run a long retro. Participants are tired at end of day; 15 minutes max keeps it useful.
- Never add more columns. Don't use "liked / learned / lacked / longed for": that is a delivery retro format, not a training retro.
- Never just collect feedback. The instructor commits to adjustments on the spot, so participants see their feedback change tomorrow's plan.
- Never over-rotate. One person's feedback is not a curriculum change; look for patterns across several participants.
- Never allow debate or justification during sharing. Just capture.

## Writing guidelines

- **The confidence check is the leading indicator.** A roomful of 2s after Day 1 means slow down. A roomful of 4s means you can move faster or go deeper.
- **Daily retros allow real-time curriculum adjustment.**

## Not covered

- A team's delivery retrospective after an iteration: use [`/retro-facilitator`](https://k8mak.com/skills/retro-facilitator/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Designing the whole multi-day curriculum: use `/d-and-f-boot-camp`.
- A retro after a rollout or launch: use `/rollout-retro`.

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
