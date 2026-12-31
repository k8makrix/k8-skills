# SLA templates

## SLA targets (Step 4)

```markdown
## SLA targets -- {{service_name}}

### Availability
- **Target:** {{99.9%}} measured over {{monthly}} windows
- **Current baseline:** {{X%}} over the last {{N}} months
- **What this means:** {{43 minutes}} of allowable downtime per month
- **Exclusions:** Planned maintenance (with 72-hour notice), force majeure

### Latency
- **p50 target:** {{X}}ms
- **p95 target:** {{X}}ms
- **p99 target:** {{X}}ms
- **Current baseline:** p50={{X}}ms, p95={{X}}ms, p99={{X}}ms
- **Measurement point:** {{load balancer / application / client}}

### Error rate
- **Target:** < {{0.1%}} of requests over {{monthly}} windows
- **Current baseline:** {{X%}}
- **Definition:** HTTP 5xx responses / total responses, excluding {{exclusions}}
```

## Measurement methodology (Step 5)

```markdown
## Measurement methodology

### {{Metric name}}
- **Data source:** {{monitoring system, logs, synthetic checks}}
- **Calculation:** {{exact formula}}
- **Reporting cadence:** {{real-time dashboard + monthly report}}
- **Measurement window:** {{calendar month, rolling 30 days}}

### Edge case handling
- **Planned maintenance:** Excluded if announced {{72}} hours in advance via {{channel}}
- **Dependent service failures:** {{Excluded / Included with note}}
- **Partial outages:** {{How degraded service is counted -- binary or proportional}}
- **Dispute resolution:** {{Who arbitrates disagreements about whether the SLA was met}}
```

## Governance (Step 6)

```markdown
## Governance

### Breach notification
- **Detection:** Automated alerting when {{metric}} crosses {{warning threshold}} (before SLA breach)
- **Notification:** {{Who is notified, through what channel, within what timeframe}}
- **Escalation:** If breach continues beyond {{X}} minutes, escalate to {{role/team}}

### Breach response
- **Incident process:** Follow standard incident management process
- **Root cause analysis:** Required for any SLA breach exceeding {{X}} minutes
- **Improvement plan:** Required if SLA is breached {{N}} times in a {{quarter}}

### Credit/penalty mechanisms (for external SLAs)
- **Breach of availability target:** {{X%}} credit on monthly invoice
- **Breach of latency target:** {{X%}} credit on monthly invoice
- **Credit cap:** {{Maximum credit per month, typically 30% of monthly fee}}
- **Claim process:** {{How customers submit claims, response timeline}}

### Regular reviews
- **Monthly:** SLA performance report to {{stakeholders}}
- **Quarterly:** SLA review meeting -- assess targets, adjust if needed
- **Annual:** Full SLA redesign review
```

## SLA document (Step 7)

```markdown
# Service Level Agreement -- {{service_name}}

**Version:** {{1.0}}
**Effective date:** {{date}}
**Review date:** {{date + 1 year}}
**Owner:** {{team/person}}

## 1. Service description
{{What the service does, who it serves}}

## 2. Metrics and targets
{{From Step 4 -- metrics, targets, measurement windows}}

## 3. Measurement methodology
{{From Step 5 -- how each metric is measured}}

## 4. Exclusions
{{Planned maintenance, force majeure, dependent services}}

## 5. Breach procedures
{{From Step 6 -- notification, escalation, response}}

## 6. Credits and remedies
{{From Step 6 -- credit terms, claim process, caps}}

## 7. Review schedule
{{Monthly reporting, quarterly review, annual redesign}}

## 8. Approval
{{Signatures/approvals from service owner and key consumers}}
```
