---
name: jira-triage
description: >-
  Auto-categorize and route new Jira issues via Rovo, with a confidence score
  and a reason for every call, as a report for human review. Use when a Jira
  backlog has uncategorized or unrouted issues and you want them classified and
  routed before anyone applies changes. Triggers: "Jira triage", "issue
  routing", "auto-categorize", "Rovo".
status: experimental
updated: 2026-12-27
category: Integrations & Automation
version: 1.0.0
license: MIT
distribution: public
tags: [tooling, jira, triage]
---

# /jira-triage -- Auto-categorize and route new Jira issues via Rovo [Experimental]

Use this when your team has a backlog of uncategorized or unrouted Jira issues and you want to auto-classify them by type, suggest routing based on team expertise and workload, and produce a triage output for human review before applying changes. You walk away with a triage report: a summary by category, an issue-by-issue table with confidence, suggested assignee and reasoning, a manual review list and recommended actions. It requires the Rovo MCP server or Atlassian Premium/Enterprise; end-to-end validation is still pending.

> **Related skills:** Use `/bug-triage` instead for the standalone bug workflow and severity matrix without the Jira/Rovo dependency. Pairs with [`/sprint-status-rovo`](../sprint-status-rovo/SKILL.md) for cross-tool sprint status, [`/confluence-summarize`](../confluence-summarize/SKILL.md) to summarize Confluence pages and [`/rovo-search`](../rovo-search/SKILL.md) for natural-language cross-tool search.

## You provide

- `{{project_key}}`: the Jira project to triage, for example "CHECKOUT" or "PLATFORM".
- `{{issue_filter}}`: all untriaged, created in the last N days, a specific JQL filter, or a list of issue keys.
- `{{taxonomy}}`: the default (Bug, Feature, Tech Debt, Question, Spike) or a custom list.
- `{{routing_rules}}`: route by component, by team or by individual, plus any known assignments (for example, "security issues always go to @alice").
- `{{output_mode}}`: review-first (produce recommendations) or auto-apply (update issues directly). Defaults to review-first unless the user explicitly requests auto-apply.

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing. Default to review-first mode unless the user explicitly requests auto-apply.

### Step 2: Fetch issues

Query Jira for the target issues using the specified filter, through the Rovo MCP:

- Use `searchJiraIssuesUsingJql` with the user's JQL, or default to untriaged issues.
- Fetch summary, description, labels, components, reporter, created date and priority.
- If there are more than 50 issues, process in batches and warn the user about volume.

### Step 3: Categorize each issue

For each issue, analyze the summary and description to classify it:

- **Bug:** describes broken behavior, regression, error or crash.
- **Feature:** requests new functionality, capability or a user-facing change.
- **Tech Debt:** refactoring, dependency updates, performance improvements, code cleanup.
- **Question:** asks for information, clarification or guidance.
- **Spike:** needs investigation or research before work can be estimated.

Assign a **confidence score** (High, Medium or Low) based on how clearly the issue matches the category. Flag Low-confidence items for manual review.

### Step 4: Suggest routing

For each categorized issue, suggest routing based on:

- **Component mapping:** if the issue mentions or is tagged with a component, route to the owning team.
- **Keyword matching:** match domain terms to team expertise areas.
- **Workload balancing:** if team member data is available, prefer less-loaded assignees.
- **Historical patterns:** if Rovo can surface who previously worked on similar issues, use that signal.
- **User-specified rules:** apply any explicit routing rules from Step 1.

### Step 5: Generate the triage output

Produce the structured triage report in [`reference/triage-report.md`](reference/triage-report.md) for review: date, issues triaged, filter, triage summary table, issue-by-issue table, needs manual review, recommended actions.

### Step 5b: Generate a severity matrix and bug workflow (optional)

If the triaged issues include bugs, or the user requests it, add the severity classification (SEV-1 to SEV-4) and the bug lifecycle workflow with its transition rules from [`reference/triage-report.md`](reference/triage-report.md). For the same workflow without Jira or Rovo, use `/bug-triage`.

### Step 6: Apply changes (if approved)

If the user approves the triage, or selected portions of it:

- Use `editJiraIssue` to update the issue type or labels with the assigned category.
- Use `editJiraIssue` to set the suggested assignee.
- Add a comment to each triaged issue noting the auto-triage source.
- Report what was applied and what was skipped.

**Never auto-apply without explicit user approval.** Always default to review-first.

### Step 7: Review

Ask the user:
- Are the categories accurate? Any systematic misclassifications?
- Are the routing suggestions reasonable?
- Should I adjust the taxonomy or routing rules for next time?
- Want me to apply the approved changes now?

## Output contract

| Format | Location | Notes |
|--------|----------|-------|
| Markdown | Conversation or saved file | Always produced. Source of truth for triage decisions. |
| Jira | Updated issues | Only after explicit user approval. |
| File | `./output/jira-triage/(project)-(date).md` | Local file. |

- [ ] The report follows the template: summary table, issue-by-issue table, needs manual review, recommended actions.
- [ ] Every categorization and routing suggestion has a one-line reason.
- [ ] Every issue has a High, Medium or Low confidence score, and every Low-confidence issue is in Needs manual review.
- [ ] An issue that could be two categories (Bug or Tech Debt) is Medium, not High.
- [ ] With 50+ issues, the output is chunked into reviewable batches of 10-20.
- [ ] Nothing was written to Jira without explicit approval, and the report says what was applied and what was skipped.
- [ ] Labels, components and fields the user did not ask to change are untouched.

## Ruled out

- Never auto-apply triage without explicit user approval. Review-first is the default.
- Never inflate confidence scores.
- Never give a categorization or routing suggestion without a reason.
- Never overwrite labels, components or fields the user didn't ask to change.

## Not covered

- A bug workflow and severity matrix without Jira or Rovo: use `/bug-triage`.
- Sprint status across Jira, Confluence and Slack: use [`/sprint-status-rovo`](../sprint-status-rovo/SKILL.md).
- Finding information across tools: use [`/rovo-search`](../rovo-search/SKILL.md).
- Summarizing a Confluence page: use [`/confluence-summarize`](../confluence-summarize/SKILL.md).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
