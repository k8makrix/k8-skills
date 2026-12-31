---
name: linear-project-setup
description: >-
  Set up a Linear project with milestones, issues, labels and cycle settings
  through the Linear MCP. Use when starting a new engagement or product
  initiative that will be tracked in Linear. Triggers: "set up Linear",
  "create a Linear project", "Linear milestones", "push stories to Linear",
  "new project in Linear".
version: 1.0.0
license: MIT
distribution: public
tags: [tooling, linear, project-management]
status: experimental
updated: 2026-12-24
category: Integrations & Automation
---

# /linear-project-setup -- Set up a Linear project with milestones, issues, and labels [Experimental]

Use this when starting a new engagement or product initiative that will be tracked in Linear. It creates the full project structure: project, milestones (as Epic-level groupings), issues (stories, bugs, chores) under each milestone, labels and cycle configuration. You walk away with the project live in Linear and a summary table of everything created; when Linear isn't connected, a setup plan you can execute manually.

> **Related skills:** Uses [`/story-write`](https://k8mak.com/skills/story-write/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) story format for individual issues. Works with the [`/project-setup`](../project-setup/SKILL.md) dispatcher. Feeds the `/update-artifacts` manifest. See also `/claude-project-setup` for the companion Claude AI project.

## You provide

- `{{project_name}}`: what the team calls this initiative, e.g. "Checkout Redesign".
- `{{project_description}}`: 1-3 sentences on what this project delivers and why.
- `{{team}}`: which Linear team to associate. If unknown, list available teams and ask.
- `{{milestones}}`: each an Epic or PRD-level feature, with name, description (1-2 sentences) and target date (optional).
- `{{issues}}` (optional): stories, bugs or chores per milestone, with title (use the `/story-write` persona format if the user wants: "As a (persona), I want..."), type (Feature, Bug or Chore), description (can be brief at setup; flesh out later) and priority (Urgent, High, Normal, Low; defaults to Normal).
- `{{labels}}`: the default set (Feature, Bug, Chore, Spike, Tech Debt) or custom labels.
- `{{cycles}}` (optional): cycle length and start date for the first cycle.
- `{{lead}}` (optional): the project lead.

## Process

Tool names below depend on which Linear server you have connected. Use the matching tool yours exposes.

### Step 1: Gather inputs

Collect everything in **You provide** that is missing. Accept structured input (from `/prd-draft`, `/starter-stories`, or a PRD document) or gather interactively. If the user provides a PRD, `/prd-draft` output, or similar document, extract milestones and issues from it rather than asking for each one.

### Step 2: Check Linear MCP connectivity

Test with `list_teams` (no parameters). If it returns teams, Linear MCP is connected. Record the available teams for Step 1 if the user hasn't specified one yet.

If not connected, follow the fallback pattern: `search_mcp_registry` -> `suggest_connectors` -> wait or fall back to conversation-only output (a setup plan the user can execute manually).

### Step 3: Create the project

```
Tool: save_project
Parameters:
  name: {{project name}}
  description: {{project description}}
  addTeams: [{{team name or ID}}]
  lead: {{project lead or "me"}} (if specified)
  state: "planned" (or "started" if work begins immediately)
```

Capture the returned project ID and URL.

### Step 4: Create milestones

For each milestone:

```
Tool: save_milestone
Parameters:
  project: {{project name or ID from Step 3}}
  name: {{milestone name}}
  description: {{milestone description}}
  targetDate: {{target date in ISO format}} (if provided)
```

Capture each milestone's ID for linking issues in Step 6.

### Step 5: Create labels (if custom)

Check existing labels with `list_issue_labels`. For any labels in the user's taxonomy that don't already exist:

```
Tool: create_issue_label
Parameters:
  name: {{label name}}
  color: {{hex color}} (any distinct colors: blue, red, gray, purple, orange for the default set)
```

Skip this step if using only labels that already exist on the workspace.

### Step 6: Create issues

For each issue under each milestone:

```
Tool: save_issue
Parameters:
  title: {{issue title}}
  description: {{issue description}}
  team: {{team name or ID}}
  project: {{project name or ID}}
  milestone: {{milestone name or ID}}
  labels: [{{type label -- Feature, Bug, or Chore}}]
  priority: {{1-4, default 3}}
```

**Batch handling:** If creating more than 10 issues, present the full list for approval before pushing any. Push sequentially and report progress:
> "Created 4 of 12 issues under milestone 'User Authentication'..."

### Step 7: Review gate

Present the complete setup as a summary table using [`reference/setup-summary-template.md`](reference/setup-summary-template.md): project, team, lead, milestones with target dates and issue counts, issues with type, milestone and priority, and labels created. Then ask whether anything should change, and offer `/claude-project-setup`, `/tool-setup` and registration through [`/project-setup`](../project-setup/SKILL.md).

### Step 8: Output

Save the summary to conversation. If called from `/project-setup`, return the project metadata (name, URL, team, milestone count, issue count) for the registry sheet.

## Uncertainty policy

| Topic | Tolerance | Action |
|-------|-----------|--------|
| Team assignment | Low | STOP and ask -- wrong team means issues appear in the wrong board |
| Milestone scope | Low | STOP and ask -- milestones define the project structure |
| Issue type (Feature vs Bug vs Chore) | Medium | Assume + flag [ASSUMED] -- easy to relabel |
| Priority level | High | Best guess (default Normal) -- easy to adjust |
| Label colors | High | Best guess from defaults |
| Cycle configuration | Medium | Assume + flag [ASSUMED] -- suggest team default |

**Default:** STOP and ask when a topic is not listed above.

## Output contract

- [ ] The project, every milestone and every issue were created (or, without Linear MCP, written out as a manual setup plan).
- [ ] Every issue sits under a milestone and carries a type label (Feature, Bug or Chore) and a priority.
- [ ] No label was created that already existed on the workspace.
- [ ] Over 10 issues: the full list was approved before any were pushed.
- [ ] Every assumed issue type or cycle setting is flagged `[ASSUMED]`.
- [ ] The summary matches the template: counts per milestone add up to the issue total, and the project URL is included.
- [ ] When called from `/project-setup`, the metadata (name, URL, team, milestone count, issue count) is returned.

## Ruled out

- Never guess the team or the milestone scope; stop and ask.
- Never push more than 10 issues before the user approves the full list.
- Never guess on a topic the uncertainty policy doesn't list; stop and ask.

## Not covered

- Choosing the PM tool and registering the project: use [`/project-setup`](../project-setup/SKILL.md).
- The same setup in Jira: use [`/jira-project-setup`](../jira-project-setup/SKILL.md). In GitHub: use [`/github-project-setup`](../github-project-setup/SKILL.md).
- The companion Claude AI project: use `/claude-project-setup`.
- Writing the stories themselves: use [`/story-write`](https://k8mak.com/skills/story-write/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Picking what to work on once the project exists: use `/linear-pick-work`.

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
