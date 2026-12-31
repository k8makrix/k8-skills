---
name: jira-project-setup
description: >-
  Set up a Jira project with Epics, Stories, Bugs and Tasks, labels,
  components and an optional Confluence companion with PRD pages. Use when
  starting a new engagement or product initiative tracked in Jira. Triggers:
  "set up Jira", "create a Jira project", "Jira epics", "push stories to
  Jira", "Confluence PRD pages".
version: 1.0.0
license: MIT
distribution: public
tags: [tooling, jira, project-management]
status: experimental
updated: 2026-12-24
category: Integrations & Automation
---

# /jira-project-setup -- Set up a Jira project with Epics, issues, and Confluence companion [Experimental]

Use this when starting a new engagement or product initiative tracked in Jira. It creates the project structure: Epics (as Initiative or PRD-level groupings), Stories, Bugs and Tasks under each Epic, labels, components, and optionally a companion Confluence space with PRD pages linked to Epics. You walk away with the structure live in Jira, a list of the board settings to configure by hand, and a summary of everything created.

> **Related skills:** Uses [`/story-write`](https://k8mak.com/skills/story-write/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) story format. Works with the [`/project-setup`](../project-setup/SKILL.md) dispatcher. Feeds the `/update-artifacts` manifest. See also `/claude-project-setup` for the companion Claude AI project.

## You provide

- `{{project_name}}` and `{{project_key}}`: e.g. "Checkout Redesign" / CHECKOUT. The key is the uppercase prefix for issue IDs (CHECKOUT-1, CHECKOUT-2).
- `{{epics}}`: each an Initiative or PRD-level feature, with name, description (1-2 sentences on the goal and scope) and acceptance themes (optional: high-level outcomes this Epic delivers).
- `{{issues}}` (optional): Stories, Bugs or Tasks per Epic, with summary (title), issue type, description and priority (Highest, High, Medium, Low, Lowest; defaults to Medium).
- `{{labels}}`: the default set (Feature, Bug, Chore, Spike, Tech Debt) or custom.
- `{{components}}` (optional): for routing issues to sub-teams, e.g. Frontend, API, Mobile.
- `{{board_type}}`: Scrum (with sprints) or Kanban.
- `{{sprint_length}}` (if Scrum): typically 1 or 2 weeks.
- `{{confluence}}`: whether to create a Confluence space with PRD pages linked to each Epic (y/n).
- `{{team_members}}` (optional): for assignment suggestions.

## Process

### Step 1: Gather inputs

Collect everything in **You provide** that is missing. Accept structured input (from `/prd-draft`, `/starter-stories`, or a PRD document) or gather interactively.

### Step 2: Check Jira MCP connectivity

Test with `searchJiraIssuesUsingJql` using a trivial query (e.g., `project = "TEST" ORDER BY created DESC`). If the Atlassian MCP responds, it's connected.

If a Confluence companion is requested, also verify Confluence connectivity with `searchConfluenceUsingCql`.

If not connected, fall back to a setup plan the user executes manually.

### Step 3: Create Epics

Tool names in these steps depend on which Atlassian server you have connected. Use the matching tool yours exposes.

For each Epic:

```
Tool: jira_create_issue
Parameters:
  project: {{project key}}
  issuetype: Epic
  summary: {{Epic name}}
  description: {{Epic description}}
  labels: (if applicable)
```

Capture each Epic's key (e.g., CHECKOUT-1) for linking child issues.

**Note:** Some Jira instances require the "Epic Name" custom field in addition to summary. If the first create fails with a field error, retry with the Epic Name field populated.

### Step 4: Create child issues

For each issue under each Epic:

```
Tool: jira_create_issue
Parameters:
  project: {{project key}}
  issuetype: {{Story | Bug | Task}}
  summary: {{issue title}}
  description: {{issue description}}
  parent: {{Epic key from Step 3}}
  labels: [{{type labels}}]
  components: [{{component names}}] (if applicable)
  priority: {{priority, default Medium}}
```

**Batch handling:** If creating more than 10 issues, present the full list for approval before pushing. Push sequentially and report progress.

### Step 5: Board and sprint configuration

**What the API can do:** create sprints (if Scrum). Note the board ID from the project, then create a sprint via the Jira agile API.

**What requires manual steps:** board column configuration, swimlanes, quick filters and workflow customization typically require Jira admin access through the UI. Present these as manual instructions:

> "I've created the project structure. Here are the board settings to configure manually:
> - Board type: {{board_type}}
> - Columns: To Do, In Progress, In Review, Done (suggested)
> - Sprint length: {{sprint_length}} (if Scrum)
> - Quick filters: My Issues, Bugs Only (suggested)"

### Step 6: Create Confluence companion (if requested)

If the user opted for a Confluence space:

1. **Create the space** (if Confluence MCP supports it; otherwise instruct the user to create it manually and provide the space key).
2. **Create a PRD page per Epic:**

```
Tool: createConfluencePage
Parameters:
  spaceKey: {{space key}}
  title: "PRD: {{Epic name}}"
  body: (PRD template with sections: Problem, Users, Goals, Scope, Success Metrics, Open Questions)
```

3. **Link each page to its Jira Epic** by including the Epic key in the page body: "Jira Epic: [Epic key, e.g. CHECKOUT-1] -- (link to Epic)".
4. **Create an index page** that links to all PRD pages for easy navigation.

**If Confluence MCP is not connected:** generate the PRD content in conversation and tell the user where to paste it.

### Step 7: Review gate

Present the complete setup using [`reference/setup-summary-template.md`](reference/setup-summary-template.md): project and key with URL, board, Epics with issue counts, issues with type, Epic and priority, components, Confluence pages, and the manual setup checklist. Offer companion skills, the same as [`/linear-project-setup`](../linear-project-setup/SKILL.md) Step 7.

### Step 8: Output

Save the summary to conversation. If called from `/project-setup`, return project metadata for the registry sheet.

## Uncertainty policy

| Topic | Tolerance | Action |
|-------|-----------|--------|
| Project key | Low | STOP and ask -- determines all issue IDs, can't change later |
| Epic scope and names | Low | STOP and ask -- Epics define the project structure |
| Issue type (Story vs Bug vs Task) | Medium | Assume + flag [ASSUMED] -- easy to change |
| Component assignment | Medium | Assume + flag [ASSUMED] -- routing matters but is adjustable |
| Priority level | High | Best guess (default Medium) |
| Board type (Scrum vs Kanban) | Low | STOP and ask -- affects team workflow |
| Confluence page content | Medium | Assume + flag [ASSUMED] -- template content, user will edit |

**Default:** STOP and ask when a topic is not listed above.

## Output contract

- [ ] Every Epic and child issue was created (or, without the Atlassian MCP, written out as a manual setup plan), and every child issue names its parent Epic key.
- [ ] Every issue has a type (Story, Bug or Task) and a priority.
- [ ] Over 10 issues: the full list was approved before any were pushed.
- [ ] Every assumed issue type, component or Confluence content is flagged `[ASSUMED]`.
- [ ] Board settings the API can't set are listed as manual instructions.
- [ ] With a Confluence companion: one PRD page per Epic with the six sections, each naming its Epic key, plus an index page.
- [ ] The summary matches the template, issue counts per Epic add up to the total, and the manual setup checklist is included.

## Ruled out

- Never guess the project key, the Epic scope and names, or the board type; stop and ask.
- Never push more than 10 issues before the user approves the full list.
- Never guess on a topic the uncertainty policy doesn't list; stop and ask.

## Not covered

- Choosing the PM tool and registering the project: use [`/project-setup`](../project-setup/SKILL.md).
- The same setup in Linear: use [`/linear-project-setup`](../linear-project-setup/SKILL.md). In GitHub: use [`/github-project-setup`](../github-project-setup/SKILL.md).
- Categorizing and routing new issues once the project is running: use [`/jira-triage`](../jira-triage/SKILL.md).
- The companion Claude AI project: use `/claude-project-setup`.

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
