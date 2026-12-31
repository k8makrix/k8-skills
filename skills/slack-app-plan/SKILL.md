---
name: slack-app-plan
description: >-
  Plan a Slack integration from desired outcome to implementation path: pick
  one approach (webhook, Workflow Builder, Bolt, MCP server or slash command),
  with scopes, steps and starter code. Use when someone wants Slack
  functionality and needs the right approach. Triggers: "Slack bot", "Slack
  app", "webhook", "Bolt", "slash command".
version: 1.0.0
license: MIT
distribution: public
tags: [engineering, integration, slack]
status: stable
updated: 2026-12-27
category: Integrations & Automation
---

# /slack-app-plan -- Plan a Slack integration from desired outcome to implementation path [Stable]

Use this when someone wants to add Slack functionality to their product or workflow and needs help choosing the right approach, from simple webhooks to full Bolt apps to AI-powered MCP integrations. You walk away with one recommended approach, the scopes it needs, implementation steps, working starter code, pitfalls, and when to upgrade.

> **Related skills:** Pairs with [`/mcp-integration-plan`](https://k8mak.com/skills/mcp-integration-plan/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) when the answer is an MCP server.

## You provide

- `{{outcome}}`: what should happen in Slack, for example "notify a channel when a deploy finishes", "collect standup responses" or "let users query our API from Slack".
- `{{data_flow}}`: is Slack the source (events come from Slack), the destination (you push to Slack), or both?
- `{{interactivity}}`: does the user need to click buttons, fill forms, or just read messages?
- `{{audience}}`: internal team tool, or distributed to multiple workspaces?
- `{{stack}}`: the product's language or framework, and where it is hosted.
- `{{constraints}}` (optional): no public URL, no server, compliance requirements, budget.

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing.

### Step 2: Match outcome to implementation path

Use this decision flow to recommend the right approach.

| If the outcome is... | Recommend | Why |
|---|---|---|
| Post a message when something happens | **Incoming Webhook** | Simplest option -- one URL, one POST request, done |
| Simple multi-step automation (standup, triage, approvals) | **Workflow Builder** | No code needed; built into Slack |
| React to Slack events, handle commands, show modals | **Bolt app (Socket Mode)** | Full SDK; no public URL needed for internal tools |
| Production app serving multiple workspaces | **Bolt app (HTTP)** | Standard deployment; OAuth for distribution |
| AI agent that reads/writes Slack | **MCP server** | Connects Claude Code or other AI tools to Slack APIs |
| Lightweight slash command with external logic | **Slash command + serverless function** | Minimal infrastructure |

If the outcome spans multiple categories, recommend the simplest path that covers all requirements.

### Step 3: Generate the implementation plan

Fill in [`reference/plan-template.md`](reference/plan-template.md): recommended approach and why, what you'll need, required scopes, implementation steps, starter code, what to watch out for, and what to do if you outgrow this approach.

### Step 4: Review

Ask the user:
- Does this match your constraints (hosting, language, timeline)?
- Do you need a more detailed code example for any step?
- Want me to generate the app manifest YAML for this setup?

## Output contract

Present the plan as formatted text in the conversation.

- [ ] Exactly one recommended approach, chosen from the Step 2 table based on the inputs.
- [ ] The plan leads with the outcome, not Slack's API taxonomy.
- [ ] Every required scope has a one-line reason.
- [ ] Starter code is 10-30 lines that run as-is with tokens filled in, not pseudocode.
- [ ] Pitfalls are specific to the approach (for example, slash commands must be acknowledged within 3 seconds; Socket Mode needs an app-level token, not a bot token).
- [ ] Trade-offs are stated honestly, including when the approach stops scaling, and the "if you outgrow this" note says what to upgrade to.
- [ ] Points to [Slack's developer docs](https://docs.slack.dev/) for depth.
- [ ] Prose has no em-dashes.

## Ruled out

- Never lead with the API instead of the outcome.
- Never list all six approaches and say "pick one." Choose for them based on the inputs.
- Never ship pseudocode as starter code.
- Never hide a trade-off: if webhooks are simpler but won't scale, say so.

## Not covered

- Planning an MCP integration beyond Slack: use [`/mcp-integration-plan`](https://k8mak.com/skills/mcp-integration-plan/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Full Slack API reference: read [Slack's developer docs](https://docs.slack.dev/).
- Bolt patterns in depth: read the Bolt guides in [Slack's developer docs](https://docs.slack.dev/).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
