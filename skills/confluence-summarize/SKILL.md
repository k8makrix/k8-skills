---
name: confluence-summarize
description: >-
  Summarize a Confluence page into key decisions, action items, open questions
  and facts vs. opinions, using the Confluence or Rovo MCP. Use when you need
  to understand a long spec, decision page, meeting notes or RFC without
  reading all of it. Triggers: "Confluence summary", "wiki summary", "page
  digest", "summarize this Confluence page".
status: experimental
updated: 2026-12-27
category: Content & Communication
version: 1.0.0
license: MIT
distribution: public
tags: [tooling, confluence, documentation]
---

# /confluence-summarize -- Summarize Confluence pages into structured key decisions, action items, and open questions [Experimental]

Use this when you need to quickly understand a long Confluence page (a spec, decision page, meeting notes or RFC) without reading the whole thing. You walk away with a structured summary that separates decisions from opinions, labels each decision final or tentative, and extracts action items and open questions. It requires a Confluence MCP or Rovo MCP server; end-to-end validation is still pending.

> **Related skills:** Use [`/sprint-status-rovo`](../sprint-status-rovo/SKILL.md) for cross-tool sprint status across Confluence, Jira and Slack. Use [`/jira-triage`](../jira-triage/SKILL.md) to categorize Jira issues. Use [`/rovo-search`](../rovo-search/SKILL.md) for natural-language search across tools.

## You provide

- `{{page}}`: the Confluence page, as a URL, page ID, or page title plus space key.
- `{{depth}}` (optional): quick (one paragraph), standard (structured sections) or deep (section-by-section breakdown). Default: standard.
- `{{focus}}` (optional): everything, or specific aspects (decisions only, action items only, technical details only). Default: everything.
- `{{destination}}` (optional): conversation, Slack channel, Notion page, Confluence comment or file. Default: conversation.

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing. Default to standard depth, all aspects, conversation output.

### Step 2: Fetch the page content

Retrieve the full page content through the Confluence or Rovo MCP:

- Use `getConfluencePage` with the page ID (markdown format preferred).
- If only a title was provided, use `searchConfluenceUsingCql` to find the page first.
- Check page length. If it is over 2000 words, note this and confirm the whole page is covered without truncation.
- Also fetch page metadata: author, last edited date, space.

### Step 3: Analyze and extract

Read the full page and extract:

- **Key decisions:** statements that represent finalized choices (look for "we decided", "the team agreed", "going with", resolution sections). Note whether each appears final or tentative, and who made or endorsed it if stated.
- **Action items:** tasks assigned to specific people (look for "TODO", "@mention will", action item sections, checkboxes). Include assignee, due date if mentioned, and status (done, pending, unknown).
- **Open questions:** unresolved items (look for "TBD", "open question", "needs discussion", "?" in headers), and questions raised in comments or inline discussions.
- **Facts vs. opinions:** distinguish data-backed statements from opinions, preferences or suggestions. Flag where the page presents opinions as if they were conclusions.
- **Context:** what prompted the page (linked issues, previous decisions, RFC context), who the audience is, and related pages or issues referenced.

### Step 4: Generate the summary

Write the summary in the format in [`reference/template.md`](reference/template.md): header (space, author, last updated, page length), TL;DR (2-3 sentences), key decisions, action items, open questions, section breakdown (standard and deep summaries), facts vs. opinions, and related content.

### Step 5: Distribute (optional)

If the user asked for a tool destination in Step 1, show the exact text and where it will go, and post only once the user approves it:

- **Slack:** `slack_send_message` to the channel the user named.
- **Confluence:** `createConfluenceFooterComment` to add the summary as a footer comment on the original page.
- **Notion:** `notion-create-pages` at the location the user named.
- **File:** save to `./output/confluence-summaries/(space)-(page-title).md`.

The markdown summary in the conversation or saved file is always produced and is the source of truth.

### Step 6: Review

Ask the user:
- Does the summary capture the key points?
- Are any decisions or action items missing?
- Should I drill into any specific section?
- Want me to summarize related or child pages too?

## Output contract

- [ ] The summary covers the whole page; nothing was truncated, and a long page was processed in sections.
- [ ] Every decision is labelled Final or Tentative ("we're leaning toward X" is tentative).
- [ ] Every action item has an assignee, or is marked "Unassigned".
- [ ] Opinions stated without evidence are marked as opinions, not facts.
- [ ] Any page over 1000 words has the section-by-section table.
- [ ] The page's own domain terms are kept, not normalized or simplified.
- [ ] The header gives space, author, last updated date and approximate word count.
- [ ] Nothing was posted to Slack, Confluence or Notion before the user approved the text.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Ruled out

- Never truncate. Process the full page content; if it is very long, work in sections but cover everything.
- Never label a decision final when the page only leans toward it.
- Never guess an assignee. Flag the action as "Unassigned".
- Never conflate facts and opinions. "React is the best choice" without evidence is an opinion.
- Never normalize or simplify the page's technical terms.

## Not covered

- Sprint status across Confluence, Jira and Slack: use [`/sprint-status-rovo`](../sprint-status-rovo/SKILL.md).
- Categorizing Jira issues: use [`/jira-triage`](../jira-triage/SKILL.md).
- Finding pages or answers across tools: use [`/rovo-search`](../rovo-search/SKILL.md).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
