---
name: sla-design
description: >-
  Design an SLA framework for a service: tiers, the SLIs that matter, targets
  with the cost of nines, measurement methodology and governance. Use when an
  internal platform, customer-facing product or vendor contract needs SLAs
  with targets you can measure and enforce. Triggers: "SLA", "service level
  agreement", "SLO", "SLI", "availability target", "uptime".
status: experimental
updated: 2026-12-24
category: Engineering
version: 1.0.0
license: MIT
distribution: public
tags: [operations, service-level, engineering]
---

# /sla-design -- Design SLA frameworks with metrics, targets, measurement methodology, and governance processes [Experimental]

Use this when a team or organization needs to define SLAs for a service (an internal platform, a customer-facing product or a vendor contract) and needs to set appropriate targets, establish measurement methodology, and build governance for monitoring and enforcement. You walk away with a draft SLA document that serves as the technical foundation; external SLAs will likely need legal review and a different format.

> **Related skills:** Use [`/instrumentation-plan`](https://k8mak.com/skills/instrumentation-plan/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for SLI/SLO technical implementation. Use [`/observability-plan`](https://k8mak.com/skills/observability-plan/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for monitoring strategy. Use `/stakeholder-comms` for communicating SLA changes. Use [`/incident-postmortem`](../incident-postmortem/SKILL.md) when SLA breaches occur. Feeds [`/vendor-evaluation`](https://k8mak.com/skills/vendor-evaluation/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) contract terms.

## You provide

Collected from the service owner and stakeholders:

- `{{service_name}}`: the service, and what it does at a technical and business level.
- `{{consumers}}`: who depends on it: internal teams, external customers, partners.
- `{{reliability_data}}` (optional): existing uptime, latency and error rate numbers. Without them, mark targets `[REVIEW: needs baseline data]`.
- `{{criticality}}`: what happens when the service is down: revenue, user and compliance impact.
- `{{informal_expectations}}`: what consumers already expect, even if not documented.
- `{{contracts}}` (optional): existing commitments in customer contracts or partner agreements.
- `{{reliability_budget}}`: engineering and infrastructure budget available for reliability improvements.

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing.

### Step 2: Define SLA tiers

Classify services by criticality. Each tier gets different target levels:

| Tier | Description | Examples | Typical availability target |
|---|---|---|---|
| Tier 1 | Revenue-critical, customer-facing | Payment processing, core API, auth | 99.95% - 99.99% |
| Tier 2 | Important internal or secondary services | Internal dashboards, async processing, search | 99.9% - 99.95% |
| Tier 3 | Non-critical services | Dev tools, internal wikis, batch jobs | 99% - 99.9% |

Assign the service to a tier. If consumers disagree on the tier, that disagreement is a useful signal: resolve it before setting targets.

### Step 3: Select metrics

Choose 3-5 SLIs (Service Level Indicators) that actually matter. Don't measure everything; measure what consumers care about.

| Category | Metric | Good for |
|---|---|---|
| Availability | Uptime percentage | Request-serving systems |
| Latency | p50, p95, p99 response times | User-facing APIs and UIs |
| Throughput | Requests per second capacity | Systems with known load patterns |
| Error rate | Percentage of failed requests | APIs and data pipelines |
| Durability | Data loss probability | Storage and database systems |
| Freshness | Data staleness (max age) | Async systems, caches, search indexes |
| Completeness | Percentage of data processed | ETL pipelines, event processing |

For each metric, document what exactly is measured ("HTTP 5xx responses as a percentage of total requests, excluding health checks"), where the measurement happens (load balancer, application or client) and why it matters to consumers.

### Step 4: Set targets

Fill in the targets template in [`reference/sla-templates.md`](reference/sla-templates.md) for availability, latency (p50, p95, p99) and error rate, each with its current baseline, measurement window, and for availability the allowable downtime and exclusions (planned maintenance with 72-hour notice, force majeure). Use current baseline data and industry benchmarks.

**The cost of nines:** Make this explicit in every SLA discussion.

| Availability | Downtime/month | Downtime/year |
|---|---|---|
| 99% | 7.3 hours | 3.65 days |
| 99.9% | 43 minutes | 8.77 hours |
| 99.95% | 22 minutes | 4.38 hours |
| 99.99% | 4.3 minutes | 52.6 minutes |
| 99.999% | 26 seconds | 5.26 minutes |

The downtime columns are arithmetic. Cost is not linear: Google's SRE book notes that [an incremental improvement in reliability may cost 100x more than the previous increment](https://sre.google/sre-book/embracing-risk/), in redundant infrastructure and in engineering time taken from features. Estimate the cost of each step for this service with the team rather than applying a generic multiplier. The target should match the business value, not engineering pride.

### Step 5: Design measurement methodology

Fill in the measurement template in [`reference/sla-templates.md`](reference/sla-templates.md) for each metric: data source, exact calculation, reporting cadence, measurement window, and edge cases (planned maintenance, dependent service failures, partial outages counted as binary or proportional, and who arbitrates disputes). The measurement methodology must be agreed upon before the targets are set. An SLA without clear measurement is just a hope.

### Step 6: Build governance processes

Fill in the governance template in [`reference/sla-templates.md`](reference/sla-templates.md): breach notification (alert at a warning threshold before the breach, who is notified, escalation), breach response (standard incident process, root cause analysis above a duration, an improvement plan after repeated breaches), credit and penalty mechanisms for external SLAs (credit cap typically 30% of the monthly fee), and regular reviews (monthly report, quarterly review, annual redesign).

### Step 7: Generate the SLA document

Assemble the SLA document from the template in [`reference/sla-templates.md`](reference/sla-templates.md): version, effective and review dates, owner, then eight sections: service description, metrics and targets, measurement methodology, exclusions, breach procedures, credits and remedies, review schedule, and approval by the service owner and key consumers.

### Step 8: Review

Before finalizing, ask:

- Are the targets achievable with current infrastructure and team capacity?
- Who pays for the additional reliability? (More nines = exponentially more cost in engineering and infrastructure.)
- Are the exclusions reasonable from the consumer's perspective?
- Does legal need to review the contract language for external SLAs?
- Is the measurement methodology automated, or does it depend on manual data collection?
- Can you actually alert on these metrics before a breach occurs?
- What happens during the first breach: is the governance process clear enough that people know what to do?

## Output contract

Save to `deliverables/sla-<service_name>-<date>.md`. For external SLAs, the final version will likely need legal review and a different format; this output serves as the technical foundation.

- [ ] The service is assigned a tier, and any consumer disagreement about the tier is resolved or named.
- [ ] There are 3-5 SLIs, each with what is measured, where, and why it matters to consumers.
- [ ] Every target has a current baseline, or `[REVIEW: needs baseline data]`.
- [ ] Availability targets show allowable downtime per month, and the cost of nines table is included.
- [ ] Each target level carries its business case: why this many nines and not one more.
- [ ] Exclusions are explicit.
- [ ] No target is tighter than the guarantees of the service's dependencies.
- [ ] Every metric has a measurement methodology with data source, calculation, cadence, window and edge cases.
- [ ] Governance covers notification before breach, escalation, response, credits for external SLAs and the review schedule.
- [ ] External SLAs carry `[REVIEW: legal review required]`.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Writing guidelines

- SLAs must be measurable. If you can't measure it, don't promise it.
- Targets should stretch but not break. An SLA you can't meet destroys trust faster than having no SLA at all.
- Be explicit about what's excluded. Vague exclusions create disputes.
- Include the business case for each target level. Why 99.9% and not 99.99%? Because the team's estimate of what the extra nine costs outweighs the business impact of the additional downtime it would prevent.
- Don't set SLAs tighter than your dependencies. If your database provider guarantees 99.95%, you can't promise 99.99% for a service that depends on it.
- Mark areas needing validation with `[REVIEW: needs baseline data]` or `[REVIEW: legal review required]`.

## Ruled out

- Never promise what you can't measure.
- Never set a target you can't meet; it destroys trust faster than having no SLA at all.
- Never leave exclusions vague.
- Never set an SLA tighter than your dependencies.
- Never set targets before the measurement methodology is agreed.
- Never measure everything; pick the 3-5 SLIs consumers care about.
- Never pick a target for engineering pride rather than business value.

## Not covered

- Implementing SLIs and SLOs in code: use [`/instrumentation-plan`](https://k8mak.com/skills/instrumentation-plan/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Monitoring strategy: use [`/observability-plan`](https://k8mak.com/skills/observability-plan/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Communicating SLA changes to different audiences: use `/stakeholder-comms`.
- Responding to a breach after it happens: use [`/incident-postmortem`](../incident-postmortem/SKILL.md).
- Vendor contract evaluation: use [`/vendor-evaluation`](https://k8mak.com/skills/vendor-evaluation/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
