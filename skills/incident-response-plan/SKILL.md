---
name: incident-response-plan
description: >-
  Create a security incident response plan: severity levels, playbooks per
  incident type, roles, notification timelines, evidence preservation and the
  post-incident process. Use when an organization needs a plan before an
  incident, or a live incident needs structure. Triggers: "incident response",
  "security incident", "breach response", "containment", "evidence preservation".
status: experimental
updated: 2026-12-24
category: Engineering
version: 1.0.0
license: MIT
distribution: public
tags: [operations, incident-management, planning]
---

# /incident-response-plan -- Create an incident response plan for security events [Experimental]

Use this when an organization needs a security incident response plan before an incident happens, or when a security incident has occurred and the response needs structure. It covers the full lifecycle: detection, containment, eradication, recovery and lessons learned. You walk away with a markdown plan the on-call team can follow under stress: severity matrix, playbooks, roles, notification timelines, evidence procedures and the post-incident handoff.

> **Related skills:** Use `/crisis-comms-playbook` for the communication framework during security scenarios. Hands off to [`/incident-postmortem`](../incident-postmortem/SKILL.md) for blameless post-incident review. Use `/stakeholder-comms` for breach notification drafting and [`/compliance-map`](../compliance-map/SKILL.md) for regulatory notification requirements.

## You provide

- `{{org_name}}`: the organization, for the plan's title and filename.
- `{{team_structure}}`: who is on-call, who has production access, who has authority to take systems offline.
- `{{systems_in_scope}}`: production services, data stores, infrastructure, third-party integrations.
- `{{monitoring}}`: existing monitoring and alerting: SIEM, log aggregation, intrusion detection, uptime monitoring.
- `{{regulatory_requirements}}`: GDPR (72-hour notification), state breach notification laws, PCI-DSS, HIPAA, industry-specific mandates. If unknown, use [`/compliance-map`](../compliance-map/SKILL.md) first.
- `{{channels}}`: incident Slack channel, phone tree, video bridge, and an out-of-band channel if primary channels are compromised.
- `{{legal_contacts}}`: internal counsel, external breach counsel, cyber insurance carrier.
- `{{incident_history}}` (optional): past incidents, what worked, what didn't.

## Process

### Step 1: Gather organization context

Ask for anything in **You provide** that is missing.

### Step 2: Define incident severity levels

Build a classification matrix specific to security events from the template in [`reference/severity-and-playbook.md`](reference/severity-and-playbook.md): Critical (S1, immediate, all hands), High (S2, under 1 hour), Medium (S3, under 4 hours) and Low (S4, next business day), each with criteria, examples, response time and escalation.

### Step 3: Build response playbooks per incident type

Write a playbook for each type: data breach, unauthorized access, malware/ransomware, DDoS, insider threat, supply chain compromise. Each follows the template in [`reference/severity-and-playbook.md`](reference/severity-and-playbook.md): detection triggers, immediate containment (first 30 minutes), evidence preservation, communication protocol (who, which channel, by when, and what not to do), escalation path, eradication, recovery, and whether regulatory notification is required. Playbooks must be usable under stress: clear numbered steps, not dense paragraphs. Someone reading this at 2 AM during an active breach should be able to follow it.

### Step 4: Map roles and responsibilities

Define the response team with clear ownership, a backup and an activation method for each, using the table in [`reference/roles.md`](reference/roles.md): Incident Commander (owns the response, makes containment decisions, controls communication cadence), Technical Lead (leads investigation, directs containment and eradication), Communications Lead (internal and external messaging, coordinates with PR), Legal Counsel (notification obligations, evidence preservation, liability) and Executive Sponsor (authorizes business-impacting decisions, such as taking revenue systems offline). Define who activates the plan and how: war room channel creation, bridge line, physical assembly point.

### Step 5: Generate notification timeline templates

Align notification sequences with regulatory deadlines. Use `/stakeholder-comms` to draft breach notifications.

**Internal:**
- T+0: Incident Commander notified, activates response team
- T+15min: Technical Lead confirms severity classification
- T+1hr: Executive Sponsor briefed (S1/S2 only)
- T+4hr: Legal Counsel briefed with preliminary scope

**External (if required):**
- T+24hr: regulatory body preliminary notification (where required)
- T+48hr: customer notification draft reviewed by Legal
- T+72hr: GDPR supervisory authority notification deadline
- T+varies: state breach notification deadlines (range from 30-90 days)

**Public communication (if required):** only after Legal and the Communications Lead approve. Every external and public message starts as a draft for that approval, never sent straight out. Template: acknowledge the incident, state what's known, describe actions taken, provide a contact for affected parties.

### Step 6: Define evidence preservation procedures

Before any remediation that might destroy evidence, capture:

- [ ] System logs (application, authentication, network, firewall): export and hash
- [ ] Memory dumps from affected systems
- [ ] Network packet captures from the incident timeframe
- [ ] Access records (who accessed what, when, from where)
- [ ] Malware samples (if applicable): isolate, do not delete
- [ ] Screenshots of attacker activity (if visible)
- [ ] Chain of custody documentation: who collected what, when, how it was stored

Store evidence in a separate, access-controlled location and document the chain of custody. If law enforcement involvement is possible, do not modify evidence.

### Step 7: Plan the post-incident process

1. **Immediate (within 48 hours):** hand off to [`/incident-postmortem`](../incident-postmortem/SKILL.md) for blameless review.
2. **Within 1 week:** complete regulatory reporting if required.
3. **Within 2 weeks:** customer follow-up with remediation details.
4. **Within 30 days:** insurance notification and claims process (if cyber insurance exists).
5. **Ongoing:** track remediation items from the postmortem to completion.

### Step 8: Review

Ask:
- Does the team have prior incident response experience?
- Are there legal requirements we haven't addressed?
- Who is the designated Incident Commander, and do they know?
- Does cyber insurance exist, and what are its notification requirements?
- Is there an out-of-band communication plan if primary channels (email, Slack) are compromised?
- Has the plan been tested with a tabletop exercise?

Deliver the plan as a markdown document, suggested filename `incident-response-plan-{{org_name}}-(date).md`, somewhere the on-call team can reach during an incident, not buried in a wiki nobody checks.

## Output contract

- [ ] The severity matrix has S1-S4, each with criteria, examples, response time and escalation.
- [ ] There is a playbook for each of the six incident types, in numbered steps, with every template section filled.
- [ ] Every role has a named backup and an activation method; contact details are specific placeholders, not left abstract.
- [ ] Notification timelines cite the specific regulatory deadline and its source for every framework in `{{regulatory_requirements}}`.
- [ ] Every action is marked "legally required" or "nice to have".
- [ ] External and public messages are drafts gated on Legal and Communications Lead approval.
- [ ] The evidence checklist comes before any remediation step, with chain of custody.
- [ ] Each playbook can be followed by someone who hasn't read the full plan.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Ruled out

- Never write a playbook as dense paragraphs. It must be usable under stress.
- Never leave contact information abstract. Use specific placeholders.
- Never remediate before evidence is captured, and never modify evidence if law enforcement may be involved.
- Never delete malware samples. Isolate them.
- Never post specifics publicly before Legal and the Communications Lead approve. Public and external messages start as drafts.
- Never bury the plan where the on-call team can't reach it during an incident.

## Not covered

- The communication framework for a crisis: use `/crisis-comms-playbook`.
- The blameless review after the incident: use [`/incident-postmortem`](../incident-postmortem/SKILL.md).
- Drafting the breach notification itself: use `/stakeholder-comms`.
- Working out which regulations apply: use [`/compliance-map`](../compliance-map/SKILL.md).
- Finding the threats before an incident: use [`/threat-model`](https://k8mak.com/skills/threat-model/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
