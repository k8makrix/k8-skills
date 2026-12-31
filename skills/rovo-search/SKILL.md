---
name: rovo-search
description: >-
  Run one natural-language search across Jira, Confluence, Slack and connected
  sources, and return a ranked, source-linked answer. Use when the information
  you need spans several Atlassian tools: project status, decision history, or
  who worked on what. Triggers: "Rovo", "cross-tool search", "Atlassian
  search", "unified search", "search Jira and Confluence".
version: 1.0.0
license: MIT
distribution: public
tags: [tooling, atlassian, search]
status: experimental
updated: 2026-12-27
category: Integrations & Automation
---

# /rovo-search -- Natural-language cross-tool search across Jira, Confluence, Slack, and connected sources [Experimental]

Use this when you need to find information that spans multiple Atlassian tools: project status across Jira and Confluence, decision history across Confluence and Slack, or people and expertise questions. Rovo searches across all connected sources in one query. You walk away with a direct answer where one exists, ranked results by source with links, the cross-references between them, and suggested follow-ups. It requires the Rovo MCP server or Atlassian Premium/Enterprise, and end-to-end validation is still pending.

> **Related skills:** Use [`/sprint-status-rovo`](../sprint-status-rovo/SKILL.md) instead for structured sprint status (more opinionated than raw search). Hands off to [`/confluence-summarize`](../confluence-summarize/SKILL.md) for deep summarization of a specific page. Pairs with [`/jira-triage`](../jira-triage/SKILL.md) to auto-categorize Jira issues.

## You provide

- `{{question}}`: what you want to find, in natural language, for example "What's blocking the checkout redesign?" or "Who worked on the payment API last quarter?"
- `{{sources}}` (optional): search everywhere, or limit to specific tools (Jira only, Confluence only, Slack only). Default: all sources.
- `{{time_scope}}` (optional): any time, last week, last month, or a specific date range. Default: any time.
- `{{depth}}` (optional): quick answer, or comprehensive with full source listing. Default: quick answer.

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing. Default to all sources, any time, quick answer.

### Step 2: Execute the search

Route the query to the search tools that fit the question type.

**For project or sprint status questions:**
- Search Jira via `searchJiraIssuesUsingJql` for relevant issues.
- Search Confluence via `searchConfluenceUsingCql` for project pages.
- Use Rovo search via `search` (Atlassian MCP) for cross-tool results.

**For decision or history questions:**
- Search Confluence for decision pages, ADRs and meeting notes.
- Search Slack via `slack_search_public` for discussion threads.
- Search Jira for linked issues and comments.

**For people or expertise questions:**
- Search Jira for recent assignees and contributors.
- Search Confluence for page authors in the relevant space.
- Search Slack for active participants in relevant channels.

**For general knowledge questions:**
- Use Rovo search across all connected sources.
- Cast a wide net first, then narrow based on initial results.

### Step 3: Compile and rank results

Organize results by relevance and source using [`reference/results-template.md`](reference/results-template.md): header (date, sources searched, results found), top answer, results by source (Jira, Confluence, Slack tables), cross-references and suggested follow-ups.

### Step 4: Drill down (optional)

If the user wants more detail on a specific result:

- **Jira issue:** fetch full issue details via `getJiraIssue`.
- **Confluence page:** invoke [`/confluence-summarize`](../confluence-summarize/SKILL.md) for a structured summary.
- **Slack thread:** use `slack_read_thread` to get the full conversation.

### Step 5: Review

Ask the user:
- Did this answer your question?
- Should I search with different terms or in different sources?
- Want me to drill into any of these results?

## Output contract

Always produce Markdown in the conversation (the source of truth). Optionally save it to `./output/rovo-search/(query-slug)-(date).md`.

- [ ] Every result names the tool it came from and has a direct link.
- [ ] When the results clearly answer the question, the top answer leads; otherwise it says "No clear single answer -- see results below".
- [ ] Results are ranked by relevance, not recency.
- [ ] 5-10 results per source at most.
- [ ] Contradictions between sources are flagged (Jira says "done", Confluence says "in progress").
- [ ] Cross-references connect results across tools, for example a Confluence decision page that references a blocked issue.
- [ ] Only results the user has permission to see are returned.
- [ ] Prose has no em-dashes.

## Ruled out

- Never return a result without source attribution and a direct link.
- Never return only a list of links when the results clearly answer the question.
- Never rank by recency over relevance.
- Never over-fetch: quality over quantity.
- Never let a contradiction between tools pass silently.
- Never return results outside the user's access boundaries.

## Not covered

- Structured sprint or project status: use [`/sprint-status-rovo`](../sprint-status-rovo/SKILL.md).
- Deep summarization of one Confluence page: use [`/confluence-summarize`](../confluence-summarize/SKILL.md).
- Categorizing and routing Jira issues: use [`/jira-triage`](../jira-triage/SKILL.md).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
