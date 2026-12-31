---
name: action-tracker
description: >-
  Track, reconcile and surface overdue commitments across workstreams, with
  draft nudges for the ones slipping. Use when promises made in meetings, Slack
  and email are outpacing anyone's memory of them. Triggers: "action tracker",
  "commitment tracking", "overdue items", "nudge list", "who owes what".
status: experimental
updated: 2026-12-27
category: Engagement Management
version: 1.0.0
license: MIT
distribution: public
tags: [project-management, tracking, accountability]
---

# /action-tracker -- Track, reconcile, and surface overdue commitments across workstreams [Experimental]

Use this when commitments are being made in meetings, Slack and emails faster than anyone can track them, and you need a single view of who owes what, what is overdue and what is at risk of being forgotten. You walk away with a reconciled ledger grouped by workstream and nudge messages drafted for you to review and send.

> **Related skills:** Uses `/daily-wrapup` as a commitment source. Uses `/meeting-notes` as an action item source. Uses `/week-opener` for the carry-forward section. Uses `/engagement-health-radar` for relationship signals from stale commitments.

## You provide

- `{{sources}}`: whatever holds the commitments: meeting notes (Granola transcripts, manual notes, `/meeting-notes` outputs), `/daily-wrapup` outputs from the period, key Slack threads, forwarded or summarized email promises, and other ledgers (existing trackers, Linear issues with due dates, shared docs).
- `{{workstreams}}`: the workstreams or engagements to include.
- `{{period}}` (optional): the tracking period. Default: the past 7 days.
- `{{last_ledger}}` (optional): last week's ledger, which turns on the reconciliation in Step 6.

## Process

### Step 1: Gather commitment sources

Ask for any `{{sources}}` not yet supplied, and for `{{workstreams}}` and `{{period}}`.

### Step 2: Normalize commitments

For each commitment in the sources, extract a structured record using the commitment record in [`reference/templates.md`](reference/templates.md): description, owner, recipient, deadline, source, source date, status.

- Make commitments specific and verifiable. "Follow up on the proposal" becomes "Send revised proposal to Sarah by Friday."
- If no explicit deadline was stated, flag it as "no deadline set". Do not invent one.
- Mark items **overdue** if past deadline. Mark **at-risk** if due within 48 hours.

### Step 3: Deduplicate

Scan for commitments that appear in more than one source (for example, discussed in a meeting and then confirmed in Slack). Merge duplicates, keeping:

- the earliest source date as provenance;
- the most specific version of the description;
- any updates from later sources (deadline moved, partially completed).

Flag merged items so the user can verify the merge was correct.

### Step 4: Generate the commitment ledger

Produce the ledger grouped by workstream or engagement, using the ledger template in [`reference/templates.md`](reference/templates.md): a table per workstream, the overdue, at-risk and no-deadline item lists under each, and the totals line at the end.

### Step 5: Produce the nudge list

For items approaching or past deadline, draft a suggested follow-up message for each, using the nudge template in [`reference/templates.md`](reference/templates.md) (to, suggested channel, draft).

- Warm, not nagging. Assume good intent.
- Reference the specific commitment and original context.
- Ask for either completion or a revised timeline: give them an out.
- Keep to 2 sentences maximum.

### Step 6: Weekly reconciliation mode (optional)

If the user provides `{{last_ledger}}`, produce the week-over-week diff in [`reference/templates.md`](reference/templates.md): closed this week, unchanged or stale, new this week, rolled deadlines.

Flag anything unchanged for more than 2 weeks as **stale** and recommend the user decide: push, drop, or escalate.

### Step 7: Review

Ask the user:
- Are any commitments missing from this ledger?
- Should any items be dropped (no longer relevant)?
- Who should receive the nudge messages, and through which channel?
- Are any items sensitive enough that the nudge should come from someone specific?

Deliver as a markdown document. Suggest the user keep a running ledger file per engagement or workstream, updated weekly.

## Output contract

- [ ] Every commitment is specific and verifiable: an action, a recipient and a date ("Send X to Y by Z"), not "follow up on X".
- [ ] Every commitment has an owner, a recipient, a deadline or "no deadline set", a source, a source date and a status.
- [ ] No deadline was invented; deadlineless items are listed as such under each workstream.
- [ ] Overdue means past deadline; at-risk means due within 48 hours.
- [ ] Every merged duplicate is flagged for the user to verify.
- [ ] The ledger is grouped by workstream and ends with the totals line.
- [ ] Every overdue or at-risk item has a nudge of 2 sentences or fewer that names the commitment and asks for completion or a revised timeline.
- [ ] Nudges are drafts for the user to send; none is sent by this skill.
- [ ] With a previous ledger, anything unchanged for more than 2 weeks is marked stale with a push, drop or escalate prompt.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Ruled out

- Never invent a deadline. A commitment with none is flagged "no deadline set", because deadlineless commitments decay fastest.
- Never log "follow up on X" as a commitment. Rewrite it as "send X to Y by Z" or flag it.
- Never treat silence as progress. Flag stale items explicitly.
- Never write a nudge that nags or shames. The goal is to help people keep promises.
- Never frame the ledger as surveillance. It is a tool for the user, not a weapon.
- Never send a nudge. Draft it; the user chooses who sends it and through which channel.

## Not covered

- Capturing action items from a single meeting: use `/meeting-notes`.
- Closing out the day's work: use `/daily-wrapup`.
- Planning the week ahead: use `/week-opener`.
- Reading the overall health of a client relationship: use `/engagement-health-radar`.

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
