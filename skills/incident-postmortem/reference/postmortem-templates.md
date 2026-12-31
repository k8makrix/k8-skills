# Postmortem templates

## Step 2: Timeline

```
### Timeline

| Time (UTC) | Event | Source | Actor |
|-----------|-------|--------|-------|
| (timestamp) | (what happened) | (alert / Slack / deploy log / customer report) | (person or system) |

**Key timestamps:**
- **Detection:** (when did we first know?) -- (how: alert / customer report / engineer noticed)
- **Escalation:** (when did the right people get involved?)
- **Mitigation:** (when was the bleeding stopped?)
- **Resolution:** (when was the root fix applied?)
- **Communication:** (when were customers/stakeholders informed?)

**Time gaps to investigate:**
- Detection to escalation: (N minutes) -- (acceptable? too slow?)
- Escalation to mitigation: (N minutes) -- (what slowed this down?)
```

## Step 3: Contributing factors

```
### Contributing factors

**Process factors:**
- (e.g., "Deployment happened on Friday afternoon with no one watching metrics")
- (e.g., "Runbook was outdated -- referenced services that were decommissioned 6 months ago")

**Technical factors:**
- (e.g., "No circuit breaker on the payment service dependency")
- (e.g., "Database connection pool exhaustion under load -- no connection limit alerting")

**Human factors:**
- (e.g., "On-call engineer was unfamiliar with the payment service -- joined the team 2 weeks ago")
- (e.g., "Alert fatigue -- 47 low-priority alerts in the previous 24 hours masked the real signal")

**Organizational factors:**
- (e.g., "No staging environment that mirrors production load patterns")
- (e.g., "Team responsible for the failing service was dissolved last quarter -- no clear owner")
```

## Step 4: Detection and response assessment

```
### Detection and response assessment

| Phase | What happened | What worked | What didn't |
|-------|-------------|-------------|-------------|
| Detection | (how was it discovered?) | (good: automated alert fired in < 2 min) | (bad: alert was noisy, buried in other alerts) |
| Triage | (how was severity assessed?) | (good: clear severity rubric existed) | (bad: took 20 min to determine customer impact) |
| Communication | (who was notified, when?) | (good: status page updated within 5 min) | (bad: internal Slack channel was wrong, half the team missed it) |
| Mitigation | (how was bleeding stopped?) | (good: feature flag killed the bad code path in 3 min) | (bad: rollback took 45 min because deploy pipeline was queued) |
| Resolution | (how was it fully fixed?) | (good: fix was straightforward once understood) | (bad: no tests existed for this code path) |
```

## Step 5: Incident postmortem document

```
## Postmortem: {{incident title}}

**Date of incident:** {{date}}
**Severity:** {{SEV level and label}}
**Duration:** {{detection to resolution}}
**Author:** {{who wrote this}}
**Postmortem date:** {{when this review happened}}

### Summary
(2-3 sentences: what happened, what the impact was, how it was resolved.)

### Impact
- **Users affected:** (number or percentage)
- **Duration of impact:** (time from user-facing impact start to resolution)
- **Revenue impact:** (if measurable)
- **SLA impact:** (any SLA breach?)
- **Data impact:** (any data loss or corruption?)

### Timeline
(From Step 2)

### Contributing factors
(From Step 3)

### Detection and response assessment
(From Step 4)

### What went well
- (Things that worked during the incident -- call them out explicitly)
- (Fast detection, clear communication, effective mitigation, good teamwork)

### Action items

| ID | Action | Type | Owner | Due date | Status |
|----|--------|------|-------|----------|--------|
| 1 | (specific action) | Prevent / Detect / Mitigate / Process | (team or role) | (date) | Open |
| 2 | (specific action) | (type) | (team or role) | (date) | Open |

**Action item types:**
- **Prevent:** Stop this class of incident from happening (e.g., add input validation)
- **Detect:** Catch it faster next time (e.g., add alerting on connection pool usage)
- **Mitigate:** Reduce impact when it does happen (e.g., add circuit breaker)
- **Process:** Improve how we respond (e.g., update runbook, rotate on-call training)

### Follow-up schedule
- **Action item review:** (date -- 2 weeks after postmortem)
- **Retro check-in:** (date -- next retro to confirm actions are progressing)
```

## Step 5: Project postmortem document

```
## Project Postmortem: {{project name}}

**Project period:** {{start date}} -- {{end date}}
**Team:** {{team members and roles}}
**Author:** {{who wrote this}}
**Postmortem date:** {{when this review happened}}

### Summary
(2-3 sentences: what the project was, what was delivered, overall assessment.)

### Goals vs. Outcomes

| Goal | Target | Actual | Assessment |
|------|--------|--------|------------|
| (goal 1) | (success criteria) | (what happened) | Met / Partially met / Not met |

### What went well
- (Practices, decisions, or dynamics that worked)

### What we would do differently
- (Specific changes, not blame -- what would we adjust if starting over?)

### Lessons learned

**Process:** (what we learned about how we work)
**Technical:** (what we learned about the technology or architecture)
**People:** (what we learned about team dynamics, communication, collaboration)
**Stakeholders:** (what we learned about stakeholder management, expectations, communication)

### Recommendations for future projects
- (Reusable patterns, warnings, or advice for the next team)

### Action items

| ID | Action | Owner | Due date | Status |
|----|--------|-------|----------|--------|
| 1 | (specific action) | (person or team) | (date) | Open |
```
