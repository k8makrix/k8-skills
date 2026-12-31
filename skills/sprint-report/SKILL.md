---
name: sprint-report
description: >-
  Generate a one-page iteration report for stakeholders: what shipped, what
  carried over and why, what you learned, what's next and what you need, from
  your tracker and notes or from git commits and merged PRs. Use when an
  iteration just ended and leadership or the wider team needs to hear what
  happened. Triggers: "sprint report", "iteration summary", "carry-over",
  "end of sprint update", "sprint summary from commits", "commit-based reporting".
status: stable
updated: 2026-12-25
category: Product Management
distribution: public
tags: [engineering, reporting, git]
---

# /sprint-report -- Generate an iteration report [Stable]

Use this when the iteration just ended and you need to communicate what happened: what shipped, what carried over, what you learned, and what's next. You walk away with a concise report in plain language for stakeholders, leadership, or the broader team, ready to share as a draft. It has two modes: **from notes**, built from your tracker export and notes, and **from commits**, built from GitHub commits and merged PRs instead of manual self-reports, which is more accurate than asking engineers what they worked on and reduces reporting overhead. You can run the commits mode alongside your tracker, too.

> **Related skills:** Draws on [`/demo-feedback`](https://k8mak.com/skills/demo-feedback/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) and [`/retro-synthesize`](https://k8mak.com/skills/retro-synthesize/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for the demo and retro inputs. Hand the finished report to `/broadcast-status` to post it to several surfaces at once. The from-commits mode's full original text is in [`reference/sprint-report-commits-process.md`](reference/sprint-report-commits-process.md).

## You provide

Paste raw data in any format: tracker exports, notes, bullet points.

- `{{iteration_goal}}`: what you set out to accomplish this week.
- `{{stories}}`: each committed story with its status: done, carried over, or dropped. In the from-commits mode, the planned stories or tickets, with IDs if available.
- `{{demo_feedback}}`: reactions from the demo: what landed, what raised questions.
- `{{retro_highlights}}` (optional): key takeaways from the retrospective, if it has happened.
- `{{metrics}}` (optional): velocity, stories completed, cycle time, or any other tracked data.
- `{{learnings}}`: research findings, technical discoveries, risks surfaced.
- `{{audience}}`: who reads it. Executives want impact and risks; technical stakeholders want details.
- `{{date_range}}` (from commits): iteration start and end dates (e.g., "Feb 24 - Feb 28").
- `{{repository}}` (from commits): which repo(s) to pull from, by name or URL.
- `{{commits}}` (from commits, optional): pasted `git log` output or a list of merged PRs, when GitHub is not connected.

## Process

### Step 1: Choose a mode

- **From notes** (default): the user has a tracker export, notes or bullet points. Go to Step 2.
- **From commits**: the user wants the report built from GitHub commits and merged PRs. Go to Step 5.
- **Both**: run the from-commits mode, and use the from-notes inputs (demo feedback, retro highlights, metrics, learnings) as its non-code context.

### Step 2 (from notes): Gather iteration data

Ask for anything in **You provide** that is missing. Demo reactions may already be captured by [`/demo-feedback`](https://k8mak.com/skills/demo-feedback/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) and retro takeaways by [`/retro-synthesize`](https://k8mak.com/skills/retro-synthesize/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

### Step 3 (from notes): Generate the report

```
# Iteration Report -- (Date range)

## Summary
(2-3 sentences: what we accomplished and the key takeaway for this iteration.)

## Delivered
- (Item 1 -- described in user-facing terms, not ticket IDs)
- (Item 2)
- (Item 3)

## Carried Over
- (Item 1 -- what it is and why it carried over. Be specific: "scope was larger than estimated because of X" not "took longer than expected")
- (None -- if everything shipped)

## Key Learnings
- (What we discovered that affects the plan going forward)
- (Research findings, technical discoveries, or process insights)

## Next Iteration Preview
- (What we plan to work on next -- current plan, not a commitment)
- (Any new work entering the backlog)

## Risks & Needs
- (Risk 1 -- specific and actionable, with what we need from stakeholders)
- (None identified -- if no current risks)
```

### Step 4 (from notes): Review and refine

Ask the user:
- Are the delivered items accurate? (Is everything listed actually shipped, not still in staging?)
- Are the carry-over explanations honest? (Don't soften bad news.)
- Is the next iteration preview realistic? (Don't promise what you haven't planned.)
- Does the tone match your audience? (Executives want impact and risks. Technical stakeholders want details.)
- Anything to add, remove, or reframe?

Adjust as needed, then go to the Output contract.

### Step 5 (from commits): Gather inputs

Ask for the date range, repository, iteration goal, planned stories, and any non-code context: retro highlights, demo feedback, learnings, risks (commits won't capture these). If the user has GitHub MCP connected, pull the data directly. Otherwise, ask them to paste the output of `git log --oneline --since="(start date)" --until="(end date)" --merges`, or a list of merged PRs from the GitHub UI. Detail: Step 1 of [the process file](reference/sprint-report-commits-process.md).

### Step 6 (from commits): Analyze commits and PRs

For each merged PR or significant commit: summarize what it delivered in user-facing terms, note the ticket or story IDs it references (from PR titles, branch names or commit messages), and group related changes, so several commits or PRs serving one feature become one Delivered item. If commit messages are terse one-liners, cross-reference PR descriptions or ticket data for context. Detail: Step 2 of [the process file](reference/sprint-report-commits-process.md).

### Step 7 (from commits): Cross-reference against the plan

- **Delivered:** planned stories with matching commits or PRs (confirmed shipped).
- **Carried over:** planned stories with no matching commits (not started or still in progress).
- **Unplanned work:** commits that don't match any planned story (bugs, tech debt, ad-hoc requests).

Flag open PRs separately: work in review is not the same as work that shipped. Detail: Step 3 of [the process file](reference/sprint-report-commits-process.md).

### Step 8 (from commits): Generate the report

Use the from-notes format from Step 3, with three additions: a **Source:** line ("Generated from GitHub commits and merged PRs"), a PR and story reference on each Delivered item, and an **Unplanned Work** section after Carried Over. The Summary and Key Learnings are the user's to write or heavily edit: commits tell you *what*, not *why*, and they don't capture learnings. The full template is Step 4 of [`reference/sprint-report-commits-process.md`](reference/sprint-report-commits-process.md).

### Step 9 (from commits): Review and enrich

Ask the user:
- Are the delivered items accurate? (Is everything listed actually deployed, not just merged?)
- For carried-over items: what happened? (Deprioritized? Blocked? Underestimated?)
- Any unplanned work that's missing? (Not all work shows up in commits: meetings, research, design reviews.)
- What were the key learnings this iteration? (The most valuable part of the report, and the part commits can't provide.)
- Does the summary narrative reflect what actually mattered this week?

Adjust based on feedback, then go to the Output contract. Detail: Step 5 of [the process file](reference/sprint-report-commits-process.md).

## Output contract

Both modes: present the report as formatted text in the conversation for the user to share via email, Slack, or their preferred channel. If you send it through a connector, create a draft for the user to approve (for example Gmail `create_draft`), never a sent message.

- [ ] The report fits on one page.
- [ ] Every delivered item says what users can now do, not a ticket number or technical change, and is actually shipped (from notes: not in staging; from commits: deployed, not just merged).
- [ ] From commits: no open PR is listed under Delivered, and related commits are grouped into one item.
- [ ] Every carried-over item names what it is and a specific reason.
- [ ] From commits: the report has a Source line and an Unplanned Work section, or "None" under it.
- [ ] Every risk is specific and says what is needed from stakeholders, or the section says "None identified".
- [ ] The Next Iteration Preview is there, labelled as the current plan, not a commitment.
- [ ] No jargon, and no acronym without explanation.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Writing guidelines

- **Keep it under one page.** Stakeholders will ask for details if they want them.
- **User-facing language.** Describe delivered work in terms of what users can now do, not ticket numbers or technical changes. "Users can now export reports as PDF" is better than "Merged PR #412: add pdf-export endpoint."
- **Honest carry-over explanations.** "Took longer than expected" is weak. "Scope was larger than estimated because we discovered X" is useful.
- **Specific risks.** "Things might be slow" is useless. "We're blocked on API access from the data team" is actionable. Include what you need from stakeholders.
- **Forward-looking.** Always include what's next. The report isn't just accountability, it's visibility.
- **Plain language.** This goes to people who don't read Jira. No jargon, no acronyms without explanation.
- **From commits:** commits tell you *what* shipped, not *why* it matters; the user adds the narrative, the strategic framing and the "so what". Unplanned work isn't bad: sometimes bug fixes and production issues are the most important thing the team did. The full original guidelines are in [`reference/sprint-report-commits-process.md`](reference/sprint-report-commits-process.md).

## Ruled out

- Never soften bad news in a carry-over explanation.
- Never promise in the preview what you haven't planned.
- Never list an item as delivered while it is still in staging, or while its PR is still open or merged but not deployed.
- Never describe delivered work by ticket IDs.
- Never infer intent from commit messages.
- Never list 15 commits that touch the same feature as 15 bullet points; group them into one delivered item.
- Never frame unplanned work judgmentally.
- Never send the report straight to stakeholders from a connector, in either mode; it goes out as a draft the user approves.

## Not covered

- Running or synthesizing the retro: use [`/retro-facilitator`](https://k8mak.com/skills/retro-facilitator/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) and [`/retro-synthesize`](https://k8mak.com/skills/retro-synthesize/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Capturing demo reactions: use [`/demo-feedback`](https://k8mak.com/skills/demo-feedback/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Posting one status update to several surfaces: use `/broadcast-status`.
- A daily client standup summary: use `/client-standup-summary`.

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.

Invented example, not a real run: [`reference/sprint-report-commits-examples.md`](reference/sprint-report-commits-examples.md).
