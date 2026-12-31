---
name: miro-review
description: >-
  Review a Miro board frame by frame against the latest source of truth and
  apply approved updates, moving items from mock to confirmed. Use when
  engagement context has changed (kickoff, contract, discovery session,
  milestone) and the board must catch up. Triggers: "review the Miro board",
  "update the board", "board is out of date", "mock to confirmed".
status: experimental
updated: 2026-12-24
category: Engagement Management
version: 1.0.0
license: MIT
distribution: public
tags: [tooling, miro, review]
---

# /miro-review -- Review and update Miro board content against current project state [Experimental]

Use this when engagement context has changed (after a kickoff meeting, contract update, discovery session, or milestone) and the Miro board needs to reflect what's now known vs. what's still hypothesized. This skill walks through each frame on a board, compares content to the latest source of truth, generates update actions, and applies the ones you approve. You walk away with an updated board, screenshots, and a review summary of what changed and what is still mock.

> **Related skills:** Uses [`/event-storm`](../event-storm/SKILL.md) for domain model updates. Uses [`/story-write`](https://k8mak.com/skills/story-write/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for story card content. Uses `/discovery-questions` for question refresh.

## You provide

- `{{board_url}}`: the Miro board URL to review.
- `{{trigger}}`: what changed, e.g. "kickoff meeting happened", "contract signed", "discovery session 1 complete".
- `{{source_files}}`: the source files to compare against: meeting notes, updated source documents, tickets.

## Process

### Step 1: Capture current board state

1. Navigate to `{{board_url}}` in the browser.
2. Use `miro.board.get()` to pull all frames, shapes, sticky notes, and text items.
3. Build an inventory:
   - Frame names and their "mock" vs. "confirmed" status
   - Key content in each frame (titles, labels, card text)
   - Source attribution boxes and their current references
   - Any VALIDATE tags or REVIEW markers

**Output:** a board inventory table: frame name, item count, mock/confirmed status, last known source file.

### Step 2: Compare against updated sources

For each frame, compare board content to `{{source_files}}`:

| Check | Question |
|---|---|
| **Accuracy** | Does the content still match the source of truth? |
| **Completeness** | Is anything from the new source missing from the board? |
| **Mock status** | Can any "mock" labels be upgraded to "confirmed"? |
| **Staleness** | Are any items outdated based on new information? |
| **New items** | Does the trigger introduce content that belongs on the board? |

The trigger table in [`reference/templates.md`](reference/templates.md#common-triggers-and-what-to-check) says which frames to prioritize for each kind of trigger.

### Step 3: Generate update plan

For each frame, produce a change list using the frame template in [`reference/templates.md`](reference/templates.md#step-3-frame-change-list): the status change, then UPDATE, ADD, REMOVE and RECLASSIFY items, each with its source file, and the old and new source attribution text. Use [`/event-storm`](../event-storm/SKILL.md), [`/story-write`](https://k8mak.com/skills/story-write/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) or `/discovery-questions` when a frame's content needs regenerating.

### Step 4: Present for approval

Present the full update plan to the user using AskUserQuestion with preview:
- Option 1: "Apply all updates" (preview shows full change list)
- Option 2: "Apply selectively" (preview shows change list with notes about cherry-picking)
- Option 3: "Review frame by frame" (preview shows first frame's changes only)

### Step 5: Execute approved updates

For each approved change:
1. Use the Miro JS API via the browser to locate the item by content or ID.
2. Update the content, style, or position as specified.
3. Update source attribution boxes with new references and dates.
4. If a frame changes from "Mock" to "Confirmed", update the frame title (remove the "Mock" prefix).
5. If new VALIDATE tags are needed, add them to high-uncertainty items.

### Step 6: Verify and screenshot

1. Zoom to fit all content.
2. Take a screenshot of each frame.
3. Present the updated board to the user for final review, with the review summary from [`reference/templates.md`](reference/templates.md#output-review-summary).
4. Note any items that still need manual adjustment in Miro.

## Output contract

- [ ] The review summary lists every change applied by frame, action, item and detail.
- [ ] Every UPDATE, ADD and RECLASSIFY names its source file.
- [ ] Only changes the user approved in Step 4 were applied.
- [ ] Every frame moved to confirmed has its title changed and its source attribution box updated.
- [ ] A frame with mixed content keeps the "Mock" prefix and notes which items are confirmed.
- [ ] Items still mock are listed with what needs to happen to confirm them.
- [ ] The next review trigger is named.
- [ ] Board language is crisp and stakeholder-friendly, with no em-dashes.

## Ruled out

- Never move the user's manual layout. Update content, not position.
- Never upgrade a frame to confirmed without changing its title and its source attribution box.
- Never drop the "Mock" prefix from a frame with mixed confirmed and mock content.
- Never apply updates before the user approves the plan.
- Never let the board drift from reality; run this after any significant engagement event.

## Not covered

- Rebuilding the domain model on the board: use [`/event-storm`](../event-storm/SKILL.md).
- Writing new story cards: use [`/story-write`](https://k8mak.com/skills/story-write/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Refreshing the open questions: use `/discovery-questions`.

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
