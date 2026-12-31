---
name: sprint-status-rovo
description: >-
  Aggregate one sprint or project status from Jira, Confluence and connected
  sources like Slack, with blockers, decisions and recommended actions. Use
  when you need a unified status without checking each tool by hand.
  Triggers: "sprint status", "Rovo aggregation", "cross-tool status",
  "where is the sprint at".
version: 1.0.0
license: MIT
distribution: public
tags: [tooling, atlassian, reporting]
status: experimental
updated: 2026-12-27
category: Integrations & Automation
---

# /sprint-status-rovo -- Cross-tool sprint and project status aggregation via Atlassian Rovo [Experimental]

Use this when you need a unified sprint or project status that pulls from Jira issues, Confluence pages and connected sources (Slack, Google Drive) in a single summary, without manually checking each tool. You walk away with a status report: overall health with its evidence, progress snapshot, blockers first, recent decisions, activity highlights and recommended actions. It requires the Rovo MCP server or Atlassian Premium/Enterprise, and end-to-end validation is still pending.

> **Related skills:** Use [`/rovo-search`](../rovo-search/SKILL.md) instead for open natural-language search. Hands off to [`/confluence-summarize`](../confluence-summarize/SKILL.md) for deep summarization of individual pages, and to [`/jira-triage`](../jira-triage/SKILL.md) to categorize and route new Jira issues.

## You provide

- `{{identifier}}`: Jira project key, sprint name or epic key, for example "CHECKOUT sprint 14" or "ENG-1234 epic".
- `{{scope}}` (optional): full sprint status, single epic rollup, or cross-project view.
- `{{time_window}}` (optional): current sprint, last N days, or a specific date range. Default: current sprint.
- `{{focus}}` (optional): blockers only, at-risk items, recent decisions, or all of the above. Default: all.
- `{{destination}}` (optional): conversation, Slack channel, Confluence page, Notion or file. Default: conversation.

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing. If the user gives partial input, default to current sprint, all focus areas, conversation output.

### Step 2: Query across sources

Use Rovo's cross-tool search to gather data from each connected source.

**Jira (via Jira MCP or Rovo search):**
- Sprint board status: tickets by state (To Do, In Progress, Done, Blocked).
- Blockers and flagged issues.
- Unassigned or stale tickets (no update in 3+ days).
- Sprint burndown trajectory (ahead, behind, on track).

**Confluence (via Confluence MCP or Rovo search):**
- Recently updated pages in the project space.
- Decision pages or ADRs modified during the sprint.
- Meeting notes referencing the project.

**Slack (via Rovo connected sources):**
- Recent threads mentioning the project or sprint.
- Escalations or help requests.
- Key decisions made in channels.

### Step 3: Synthesize the status summary

Combine the cross-tool data into the report in [`reference/status-template.md`](reference/status-template.md): header with overall health (On Track, At Risk, Off Track), progress snapshot, blockers and at-risk items, recent decisions, activity highlights and recommended actions.

### Step 4: Distribute (optional)

If the user asked for a tool destination in Step 1, prepare it as a draft the user approves before anything is posted:

- **Slack:** show the message for approval, then post it to the specified channel with `slack_send_message` only once approved.
- **Confluence:** prepare the sprint status page with `createConfluencePage` or `updateConfluencePage`, kept as a draft until the user approves publishing.
- **Notion:** prepare the page with `notion-create-pages` once the user approves the content.
- **File:** save to `./output/sprint-status/(project)-(date).md`.

Draft first: anything that posts or sends starts as a draft.

### Step 5: Review

Ask the user:
- Does the health assessment match your gut feel?
- Are there blockers or risks I missed?
- Should I drill into any specific issue or decision?
- Want me to set up a recurring status check?

## Output contract

Always produce Markdown in the conversation (the source of truth). Other destinations (Slack, Confluence, Notion, file) only as chosen in Step 1 and approved in Step 4.

- [ ] Overall health cites the specific data points that led to On Track, At Risk or Off Track.
- [ ] Every data point links back to Jira, Confluence or Slack.
- [ ] Blockers come first, then progress, then activity.
- [ ] Tickets with no update in 3+ business days are flagged as potentially stale.
- [ ] Decisions made in Slack but missing from Confluence or Jira are flagged in recommended actions.
- [ ] Nothing was posted to Slack, Confluence or Notion without the user's approval.
- [ ] No team performance judgments; facts and patterns only.
- [ ] Prose has no em-dashes.

## Ruled out

- Never state a health rating without the data behind it.
- Never include a data point without its source.
- Never editorialize: report facts from the tools, flag patterns, but make no team performance judgments.
- Never post or publish a status before the user approves the draft.

## Not covered

- Open questions that are not sprint status: use [`/rovo-search`](../rovo-search/SKILL.md).
- Summarizing one Confluence page in depth: use [`/confluence-summarize`](../confluence-summarize/SKILL.md).
- Categorizing and routing new Jira issues: use [`/jira-triage`](../jira-triage/SKILL.md).
- A sprint report for stakeholders from tickets and commits: use [`/sprint-report`](../sprint-report/SKILL.md).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
