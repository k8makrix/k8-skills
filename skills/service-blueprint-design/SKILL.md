---
name: service-blueprint-design
description: 'Map a service end to end in five layers, from what the customer sees to the systems behind it, with a failure-point table, service metrics and prioritized fixes. Use when backstage handoffs, approvals or systems are breaking what the customer experiences. Triggers: "service blueprint", "front stage and backstage", "map the service end to end", "where does the service break".'
status: stable
updated: 2026-12-25
category: Design
version: 1.0.0
license: MIT
distribution: public
tags: [service-design, ux, operations]
---

# /service-blueprint-design -- Map front-stage experience, backstage processes, and support systems for a service [Stable]

Use this when you need to understand how a service actually works end to end: not just the user-facing experience, but the people, processes and systems behind it. Service blueprints expose the handoffs, dependencies and failure points that journey maps miss, because journey maps only show the customer's side. It is particularly valuable in healthcare, government and enterprise contexts, where backstage complexity drives front-stage breakdown. You walk away with a five-layer blueprint, a failure-point table with root causes, service metrics, and prioritized improvements.

> **Related skills:** Complements [`/journey-map`](../journey-map/SKILL.md), which maps the user's perspective only. Feeds [`/information-architecture`](https://k8mak.com/skills/information-architecture/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for product structure decisions.

## You provide

- `{{service}}`: the service being blueprinted, for example "new patient onboarding", "enterprise customer implementation" or "product return and refund".
- `{{scope}}`: the start and end points of the service episode, for example "from first contact to first successful use".
- `{{customer_segment}}`: the primary user of this service.
- `{{pain_points}}`: where things break down today.
- `{{stakeholders}}`: the teams, roles and systems involved in delivering the service.
- `{{available_data}}` (optional): support tickets, process documentation, workflow diagrams, CRM data, interviews.

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing: service, scope, customer segment, known pain points, stakeholders and available data.

### Step 2: Map the five layers

Build the blueprint in five horizontal layers, reading top to bottom, using the template in [`reference/blueprint-template.md`](reference/blueprint-template.md):

1. **Physical evidence:** what the customer sees, touches or receives at each step (screens, emails, documents, physical spaces).
2. **Customer actions:** what the customer does at each step.
3. **Front-stage actions:** what employees do that the customer can see (calls, emails, in-person interactions).
4. **Backstage actions:** what employees do that the customer cannot see (data entry, approvals, handoffs between teams).
5. **Support processes:** systems, tools, policies and third-party services that enable the backstage.

The three lines matter:
- **Line of interaction** separates what the customer experiences from what the organization does.
- **Line of visibility** separates what the customer can see from what's hidden.
- **Line of internal interaction** separates front-line employees from back-office processes.

### Step 3: Identify failure points

Walk through each column and mark failure points in the failure-point table in [`reference/blueprint-template.md`](reference/blueprint-template.md): step, layer, failure mode, frequency, impact and root cause.

Common failure patterns to look for:
- **Handoff drops:** information lost when responsibility passes between teams.
- **Wait states:** customer stuck waiting with no visibility into what's happening.
- **Manual bridges:** humans manually connecting two systems that should talk to each other.
- **Single points of failure:** one person or system whose absence breaks the service.
- **Policy friction:** internal policies that create customer pain without corresponding business value.
- **Visibility gaps:** backstage problems the customer can feel but nobody front-stage can explain.

### Step 4: Calculate service metrics

Fill the service metrics table in [`reference/blueprint-template.md`](reference/blueprint-template.md), current against target: end-to-end time from the customer's perspective, number of handoffs, customer-facing wait states (count and total duration), touch points requiring human intervention, failure rate (the service doesn't complete successfully), and customer effort score if available.

### Step 5: Design improvements

For each high-impact failure point, propose an improvement using the opportunity block in [`reference/blueprint-template.md`](reference/blueprint-template.md): current state, the failure it addresses, the proposed change, layers affected, effort, impact, and whether it is an automation candidate (could AI or automation replace this step?).

Prioritize improvements that:
- Remove handoffs (fewer handoffs, fewer failure points).
- Make backstage visible to front-stage (employees can explain what's happening).
- Convert wait states to active states (the customer can do something while waiting).
- Automate manual bridges between systems.
- Reduce customer effort without increasing employee effort.

### Step 6: Review with the user

Present the blueprint in the output format in [`reference/blueprint-template.md`](reference/blueprint-template.md) and ask:
- Does this accurately represent how the service works today?
- Are there steps, systems or roles I'm missing?
- Which failure points hurt the most?
- Which improvements are feasible given current constraints?

## Output contract

- [ ] The output follows the format in `reference/blueprint-template.md`: blueprint, failure points, service metrics, improvement opportunities, next steps.
- [ ] The blueprint has all five layers and the three lines (interaction, visibility, internal interaction) are marked.
- [ ] Every system is named ("Salesforce CRM", "Epic EHR"), never "backend system".
- [ ] Every role is named ("Benefits coordinator reviews eligibility in WorkDay"), never "someone processes the request".
- [ ] Every failure point has a root cause, not just a symptom, plus a frequency and impact rating.
- [ ] Every high-impact failure point has an improvement with effort, impact and an automation-candidate answer.
- [ ] Everything unconfirmed is marked `[REVIEW: need to validate with <role>]`.
- [ ] The next steps include validating the blueprint with front-line employees and the failure points with customer data.
- [ ] Someone who wasn't in the room can read it: everything is labelled.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Writing guidelines

- Blueprints should be readable by someone who wasn't in the room when you made them. Label everything.
- Name the systems. "Backend system" is not useful. "Salesforce CRM" or "Epic EHR" is.
- Name the roles. "Someone processes the request" is not useful. "Benefits coordinator reviews eligibility in WorkDay" is.
- Failure points should include root causes, not just symptoms. "Customer waits too long" is a symptom. "Approval requires manual email from a manager who checks email twice a day" is a root cause.
- Mark anything you're unsure about with `[REVIEW: need to validate with <role>]`.

## Ruled out

- Never write a generic system or role name ("backend system", "someone processes the request"). Name it.
- Never record a symptom as a failure point's root cause.
- Never present an unvalidated step, system or role as confirmed; mark it `[REVIEW: ...]`.

## Not covered

- The customer's perspective on its own: use [`/journey-map`](../journey-map/SKILL.md).
- Product structure decisions that follow from the blueprint: use [`/information-architecture`](https://k8mak.com/skills/information-architecture/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
