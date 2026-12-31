---
name: project-setup
description: >-
  Detect which PM tool the team uses, delegate project setup to the matching
  skill, and register the project in a cross-engagement registry. Use when
  starting a new engagement or product initiative and you need the project set
  up and findable. Triggers: "set up the project", "new engagement setup",
  "project registry", "which PM tool".
status: experimental
updated: 2026-12-24
category: Integrations & Automation
version: 1.0.0
license: MIT
distribution: public
tags: [tooling, project-management, setup]
---

# /project-setup -- Detect your PM tool, set up the project, and register it [Experimental]

Use this when starting a new engagement or product initiative: it is the entry point. It detects which PM tool the team uses, delegates to the right setup skill, and maintains a project registry spreadsheet so you always know where everything lives across engagements. You walk away with the project set up in Linear, Jira or GitHub, a new registry row, and a summary of what is set up and what is still to do.

> **Related skills:** Delegates to [`/linear-project-setup`](../linear-project-setup/SKILL.md), [`/jira-project-setup`](../jira-project-setup/SKILL.md) or [`/github-project-setup`](../github-project-setup/SKILL.md). Offers `/claude-project-setup`, `/tool-setup` and `/engagement-kickoff` as follow-ups. The registry feeds the `/update-artifacts` manifest.

## You provide

- `{{name}}`: the engagement or initiative name.
- `{{pm_tool}}` (optional): Linear, Jira or GitHub. Detected in Step 1 when connected; asked when not.
- `{{context}}` (optional): anything already gathered, such as milestones or PRD references, to pass to the setup skill.
- `{{registry_fields}}`: Slack channel, Notion page, roadmap location, team members and start date, asked for in Step 3 when not already known. The Uncertainty policy below says which can be assumed.

## Process

### Step 1: Detect or ask which PM tool

Probe MCP connectivity to see what's available:

| Tool | How to check | Connected? |
|---|---|---|
| Linear | `list_teams` | (yes/no) |
| Jira | `search_mcp_registry(["jira", "atlassian"])` | (yes/no) |
| GitHub | `gh auth status` via Bash | (yes/no) |

**If exactly one tool is connected:** Suggest it.
> "I see Linear is connected. Want to set up the project there?"

**If multiple tools are connected:** Ask which one to use.

**If none are connected:** Ask the user which tool the team uses, then help connect it or fall back to conversation-only setup.

### Step 2: Delegate to the setup skill

Pass any context already gathered (project name, milestones, PRD references) to the appropriate skill:

- Linear -> [`/linear-project-setup`](../linear-project-setup/SKILL.md)
- Jira -> [`/jira-project-setup`](../jira-project-setup/SKILL.md)
- GitHub -> [`/github-project-setup`](../github-project-setup/SKILL.md)

Wait for the setup skill to complete. It returns project metadata: name, tool, URL, team, milestone count, issue count.

### Step 3: Update the project registry

Maintain a project registry at `./project-registry.csv` (or `.xlsx` if the xlsx skill is available). This is the master index of "where is everything" across all engagements.

**If the registry exists:** Load it and add a new row for this project.

**If no registry exists:** Create it with these columns:

| Column | Description |
|---|---|
| Project | Engagement or initiative name |
| PM Tool | Linear / Jira / GitHub |
| Tool URL | Direct link to the project in the PM tool |
| Slack Channel | Team Slack channel (ask user) |
| Notion Page | Stakeholder wiki or status page (ask user, or "none") |
| Roadmap Location | Where the roadmap lives (Notion, Miro, Slides, or "none") |
| Confluence Space | Confluence URL if Jira + Confluence (or "n/a") |
| Team Members | Comma-separated names |
| Start Date | Engagement start date |
| Status | Active / Paused / Completed |

**Registry row for this project:**

Ask the user for any fields not already known (Slack channel, Notion page, roadmap location, team members, start date). Then write the row.

```
Tool: Write (CSV) or xlsx skill
File: ./project-registry.csv
Action: Append row with project metadata
```

### Step 4: Export artifact manifest (optional)

If an `artifact-manifest.md` exists (from `/update-artifacts`), offer to export it as a second sheet or CSV:

```
"You have an artifact manifest with {{N}} artifacts. Want me to export it alongside the project registry?"
```

If yes, create `./artifact-manifest.csv` with columns: Name, Type, Location, Audience, Frequency, Tool, Chain To, Last Updated.

If using xlsx, add as a second tab named "Artifact Manifest" in the same workbook as the registry.

### Step 5: Offer companion setups

After the PM tool and registry are set up:

> "Project is registered. Want me to also:
> - Set up the Claude project for this engagement? (`/claude-project-setup`)
> - Generate a tool setup guide for the team? (`/tool-setup`)
> - Create a kickoff package? (`/engagement-kickoff`)"

### Step 6: Output

Present the final summary:

```
## Project Setup Complete

**Project:** {{name}}
**PM Tool:** {{tool}} -- {{URL}}
**Registry:** Updated at ./project-registry.csv (row {{N}})

### What's set up
- [x] {{tool}} project with {{N}} milestones, {{N}} issues
- [x] Project registry updated
- [ ] Claude project (run /claude-project-setup)
- [ ] Tool setup guide (run /tool-setup)
- [ ] Kickoff package (run /engagement-kickoff)
```

## Uncertainty policy

| Topic | Tolerance | Action |
|-------|-----------|--------|
| Which PM tool to use | Low | STOP and ask -- foundational decision |
| Slack channel name | Medium | Assume + flag [ASSUMED] -- easy to correct in registry |
| Notion page URL | Medium | Assume + flag [ASSUMED] if user mentioned one, otherwise ask |
| Team members list | High | Best guess from context -- registry is easily updated |
| Start date | Medium | Assume today if not specified, flag [ASSUMED] |

**Default:** STOP and ask when a topic is not listed above.

## Output contract

- [ ] The PM tool was confirmed by the user or was the only connected tool; it was never assumed.
- [ ] The setup skill for that tool ran and returned its project metadata.
- [ ] `./project-registry.csv` (or the `.xlsx`) has a row for this project with all ten columns filled or marked "none" or "n/a".
- [ ] Every assumed value carries `[ASSUMED]`, as the Uncertainty policy allows.
- [ ] If an artifact manifest exists, its export was offered.
- [ ] The companion setups were offered.
- [ ] The final summary shows the project, tool URL, registry location and row, and a checklist of what is and isn't set up.

## Ruled out

- Never pick the PM tool on the user's behalf: it is a foundational decision, so stop and ask.
- Never guess on a topic the Uncertainty policy does not list; the default is to stop and ask.

## Not covered

- The tool-specific project build: use [`/linear-project-setup`](../linear-project-setup/SKILL.md), [`/jira-project-setup`](../jira-project-setup/SKILL.md) or [`/github-project-setup`](../github-project-setup/SKILL.md).
- The Claude project for the engagement: use `/claude-project-setup`.
- A tool setup guide for the team: use `/tool-setup`.
- The kickoff package: use `/engagement-kickoff`.
- Maintaining the artifact manifest: use `/update-artifacts`.

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
