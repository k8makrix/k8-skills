---
name: github-project-setup
description: >-
  Set up a GitHub project with milestones as epics, typed and prioritized
  issues, a label taxonomy and a Projects v2 board, using the gh CLI. Use when
  a team tracks product work in GitHub and needs the structure created, not
  described. Triggers: "set up GitHub project", "GitHub milestones and issues",
  "Projects v2 board", "create GitHub issues".
status: experimental
updated: 2026-12-24
category: Integrations & Automation
version: 1.0.0
license: MIT
distribution: public
tags: [tooling, github, project-management]
---

# /github-project-setup -- Set up a GitHub project with milestones, issues, and board views [Experimental]

Use this when tracking product work in GitHub. It creates the project structure: milestones (as Epic-level groupings), issues (stories, bugs, chores) linked to milestones, labels, and a Projects v2 board with views. You walk away with the structure live in the repo and a summary listing what was created and what still needs the web UI. This skill uses the `gh` CLI via Bash, not an MCP server. GitHub Projects v2 uses GraphQL under the hood; `gh project` commands provide the CLI interface.

> **Related skills:** Uses [`/story-write`](https://k8mak.com/skills/story-write/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) story format. Dispatched by [`/project-setup`](../project-setup/SKILL.md). Feeds `/update-artifacts` manifest. See also `/claude-project-setup` for the companion Claude AI project. Mirrors [`/linear-project-setup`](../linear-project-setup/SKILL.md) for Linear.

## You provide

- `{{owner/repo}}`: the repository (for example `acme/checkout-app`). If the project spans multiple repos, pick the primary one for milestones and issues; the board can link issues from multiple repos. STOP and ask if unsure: the wrong repo puts issues in the wrong place.
- `{{organization}}` (optional): if creating an org-level project board rather than repo-level. STOP and ask: it determines who can see the board.
- `{{project_name}}`: the name for the GitHub Project board.
- `{{milestones}}`: each represents an Epic or PRD-level feature, with title, description and optional due date (ISO format). STOP and ask: milestones define the project structure.
- `{{issues}}` (optional): per milestone, with title, type (feature, bug or chore, applied as labels), body (description, acceptance criteria) and optional priority (P0-P3).
- `{{label_taxonomy}}`: the default set (Feature, Bug, Chore, Spike, Tech Debt), or custom.
- `{{board_views}}`: which views to configure (Board, Table, Roadmap).

## Process

### Step 1: Gather inputs

Ask for everything in **You provide** that is missing. Apply this uncertainty policy; when a topic is not listed, STOP and ask.

| Topic | Tolerance | Action |
|-------|-----------|--------|
| Repository (owner/repo) | Low | STOP and ask -- wrong repo means issues in the wrong place |
| Milestone scope | Low | STOP and ask -- milestones define the project structure |
| Issue type label | Medium | Assume + flag [ASSUMED] -- labels are easy to change |
| Priority label | High | Best guess (default P2) |
| Project board fields | Medium | Assume + flag [ASSUMED] -- fields can be adjusted in the UI |
| Organization vs user project | Low | STOP and ask -- determines who can see the board |

### Step 2: Check GitHub CLI availability

Run `gh auth status` via Bash. If `gh` is authenticated, proceed. If not:
> "The GitHub CLI (`gh`) is not authenticated. Run `gh auth login` to connect, then I'll continue."

If `gh` is not installed:
> "The GitHub CLI is required for this skill. Install it from https://cli.github.com/ and run `gh auth login`."

If the user can't install or authenticate, fall back to conversation-only output: a setup plan with the commands to run.

### Step 3: Create labels

Check existing labels, then create each label in the taxonomy that doesn't exist:

```bash
gh label list --repo {{owner/repo}} --json name
gh label create "{{label name}}" --color "{{hex without #}}" --description "{{description}}" --repo {{owner/repo}}
```

Default labels to create (if missing): feature (0075ca), bug (d73a4a), chore (808080), spike (7057ff), tech-debt (e4a64e), P0 (b60205), P1 (d93f0b), P2 (fbca04), P3 (0e8a16).

### Step 4: Create milestones

For each milestone, then capture each milestone's number for linking issues:

```bash
gh api repos/{{owner}}/{{repo}}/milestones --method POST --field title="{{title}}" --field description="{{description}}" --field due_on="{{ISO date}}"
```

### Step 5: Create issues

For each issue:

```bash
gh issue create --repo {{owner/repo}} --title "{{title}}" --body "{{body}}" --milestone "{{milestone title}}" --label "{{type label}}" --label "{{priority label}}"
```

**Batch handling:** if creating more than 10 issues, present the full list for approval before running any commands. Create sequentially and report progress.

### Step 6: Create project board (optional)

If the user wants a Projects v2 board, create it, capture the project number, add the custom fields, then link issues:

```bash
gh project create --owner {{owner or @me}} --title "{{project name}}"
gh project field-create {{project-number}} --owner {{owner}} --name "Priority" --data-type "SINGLE_SELECT" --single-select-options "P0,P1,P2,P3"
gh project field-create {{project-number}} --owner {{owner}} --name "Type" --data-type "SINGLE_SELECT" --single-select-options "Feature,Bug,Chore,Spike"
gh project item-add {{project-number}} --owner {{owner}} --url "{{issue URL}}"
```

View configuration (Board vs Table vs Roadmap layout, column assignments) may require the GitHub web UI. Present instructions for manual configuration if needed.

### Step 7: Review gate

Present the complete setup using [`reference/summary-template.md`](reference/summary-template.md): repository, board URL, milestones, issues, labels created, and the manual setup still needed. Offer companion skills, the same as [`/linear-project-setup`](../linear-project-setup/SKILL.md) Step 7.

### Step 8: Output

Save the summary to the conversation. If called from [`/project-setup`](../project-setup/SKILL.md), return project metadata for the registry sheet.

## Output contract

- [ ] `gh auth status` was checked before any write command, or the run fell back to a plan with the commands.
- [ ] Repository, milestone scope and org-vs-user project were confirmed, not assumed.
- [ ] Every assumed issue type label or board field is flagged `[ASSUMED]`; unset priorities default to P2.
- [ ] Only missing labels were created; existing labels were left alone.
- [ ] Every issue is linked to a milestone and carries a type label.
- [ ] More than 10 issues were approved as a list before any were created.
- [ ] The summary matches the template, lists every milestone and issue created, and names the manual setup still needed.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Ruled out

- Never guess the repository, the milestone scope, or whether the board is org-level or user-level. STOP and ask.
- Never create more than 10 issues without presenting the full list for approval first.
- Never run write commands when `gh` is unauthenticated; fall back to the plan.

## Not covered

- Choosing the PM tool and keeping the project registry: use [`/project-setup`](../project-setup/SKILL.md).
- The same setup in Linear or Jira: use [`/linear-project-setup`](../linear-project-setup/SKILL.md) or [`/jira-project-setup`](../jira-project-setup/SKILL.md).
- Writing the stories themselves: use [`/story-write`](https://k8mak.com/skills/story-write/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- The companion Claude AI project: use `/claude-project-setup`.

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
