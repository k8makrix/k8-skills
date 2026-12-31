---
name: weekly-digest
description: >-
  Generate a multi-workstream weekly rollup a leader can scan in under 3
  minutes: decisions needed, a 30-second summary, workstream status and
  cross-cutting themes. Use when you oversee several parallel workstreams and
  leadership needs one digest. Triggers: "weekly digest", "leadership rollup",
  "multi-workstream summary", "status digest".
version: 1.0.0
license: MIT
distribution: public
tags: [reporting, communication, stakeholders]
status: experimental
updated: 2026-12-27
category: Engagement Management
---

# /weekly-digest -- Multi-workstream weekly rollup a leader can scan in under 3 minutes [Experimental]

Use this when you manage or oversee multiple parallel workstreams and need a single digest for leadership consumption. You walk away with a reporting artifact that shows what moved, what is stuck, and what needs attention across all active work, readable at 10 seconds, 30 seconds or 3 minutes. It is not a personal planning tool: use `/week-opener` for that.

> **Related skills:** Uses `/daily-wrapup` as source data. `/week-opener` is the personal orientation counterpart; this skill is the leadership-facing one. Uses `/stakeholder-comms` for audience calibration. Use [`/sprint-report`](../sprint-report/SKILL.md) instead for single-workstream reporting.

## You provide

- `{{workstreams}}`: the active engagements, projects, or initiatives to include.
- `{{audience}}`: who will read this (exec team, board, leadership peers, skip-level manager).
- `{{time_period}}` (optional): defaults to the past 7 days. Adjust for biweekly or monthly cadences.
- `{{sources}}`: daily-wrapup outputs, engagement journals, Linear project summaries, Slack highlights, shipped artifacts, key meeting outcomes.
- `{{omissions}}` (optional): anything sensitive that should be excluded for this audience.

## Process

### Step 1: Gather inputs

Collect everything in **You provide** from the user. Ask for anything missing, and always ask about omissions. `/daily-wrapup` outputs are the usual source data.

### Step 2: Synthesize per-workstream status

For each workstream, produce a structured summary:

```markdown
### {{workstream_name}}

**Headline:** {{One sentence -- what is the most important thing that happened or did not happen this week.}}

**Shipped / completed:**
- {{item with link or reference if available}}
- {{item}}

**Blocked / at risk:**
- {{blocker with owner and age}}

**Next week priorities:**
- {{priority 1}}
- {{priority 2}}
```

Rules:
- The headline is the most important element. It should work standalone.
- If a workstream had a quiet week, say "No significant updates this week". Do not pad with filler.
- Blocked items must include who owns the unblock and how long the block has persisted.

### Step 3: Identify cross-cutting themes

Look across all workstreams for patterns:

- **Shared risks:** risks that affect more than one workstream (e.g., key person dependency, platform outage, budget pressure)
- **Resource conflicts:** same person or team overcommitted across workstreams
- **Dependencies:** Workstream A waiting on Workstream B
- **Positive patterns:** momentum, reusable wins, compounding progress

Produce a short cross-cutting section only if real themes exist. Do not force connections. It fills "Cross-cutting themes" in [`reference/digest-template.md`](reference/digest-template.md).

### Step 4: Generate the digest

Assemble the full digest with the template in [`reference/digest-template.md`](reference/digest-template.md), using progressive disclosure: each tier should deliver value if the reader stops there. Order: decisions needed (omit entirely if none), a 30-second summary of 3 to 5 headline bullets, a workstream table (status, headline, blockers) followed by the per-workstream detail from Step 2, cross-cutting themes (omit if none), and an optional appendix of links.

### Step 5: Apply progressive disclosure

Verify the digest works at three reading depths:

1. **10 seconds:** the "Decisions needed" section answers "Do I need to act?"
2. **30 seconds:** the summary bullets answer "What moved this week?"
3. **3 minutes:** the full workstream detail answers "What is the state of each initiative?"

If the digest only works at the 3-minute level, restructure the sections of [`reference/digest-template.md`](reference/digest-template.md). The reader should be able to stop at any tier and have gotten value.

### Step 6: Review

Ask the user:

- Is any workstream missing from this digest?
- Does the tone match the audience? (Board members want different framing than peer leaders.)
- Are any items sensitive and should be omitted or softened?
- Is the "decisions needed" section accurate: will the reader expect these asks?
- Should any workstream get more or less detail than others?

Calibrate the framing for the audience with `/stakeholder-comms`.

## Output contract

Deliver as a markdown document. Suggest the user send it via email or Slack to the target audience, or paste it into a recurring status update thread.

- [ ] "Decisions needed" is at the top when any decision exists, each with enough context to act, and is omitted entirely when none does.
- [ ] Every workstream in `{{workstreams}}` appears in the table and has a one-sentence headline that answers "what changed?", not "what exists?"
- [ ] Every blocked item names who owns the unblock and how long the block has persisted.
- [ ] A quiet workstream says "No significant updates this week" and nothing else.
- [ ] Cross-cutting themes appear only when real; none are forced.
- [ ] Status indicators (green/amber/red or on-track/at-risk/blocked) appear only if the audience already uses them.
- [ ] The digest passes the 10-second, 30-second and 3-minute reading test from Step 5.
- [ ] Total length is under 2 pages; extra depth sits in the appendix.
- [ ] Everything in `{{omissions}}` is absent.

## Writing guidelines

- Decisions needed goes at the TOP, not buried. If the reader needs to act, tell them immediately.
- Headlines are the hardest part. Each one should answer "what changed?" not "what exists?"
- The digest replaces the meeting, not supplements it. Write it so the reader does not need to ask follow-up questions.
- Keep total length under 2 pages. If it is longer, you are including too much detail in the main body: move it to the appendix.

## Ruled out

- Never bury decisions needed below the summary.
- Never introduce RAG status to an audience that has never used it.
- Never pad with filler. A quiet week is "no significant updates", not three bullets of restated context.
- Never force connections between workstreams to fill the cross-cutting section.

## Not covered

- Planning your own week: use `/week-opener`.
- Reporting on a single workstream or sprint: use [`/sprint-report`](../sprint-report/SKILL.md).
- Rewriting one message for several audiences: use `/stakeholder-comms`.
- Capturing each day's work as source material: use `/daily-wrapup`.

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
