# Severity matrix and playbook template

## Severity levels (Step 2)

```markdown
| Severity | Criteria | Examples | Response Time | Escalation |
|---|---|---|---|---|
| Critical (S1) | Active data breach, ransomware, complete system compromise | Customer PII exfiltrated, ransomware encrypting production, root access compromised | Immediate -- all hands | CEO, Legal, Board (if applicable) |
| High (S2) | Unauthorized access detected, credential compromise, active exploitation | Admin credentials leaked, lateral movement detected, zero-day exploitation | < 1 hour | VP Engineering, CISO, Legal |
| Medium (S3) | Suspicious activity, policy violation, contained compromise | Anomalous access patterns, unauthorized configuration change, phishing success (contained) | < 4 hours | Security team lead, Engineering manager |
| Low (S4) | Failed attack attempt, minor policy deviation | Blocked brute force, policy exception request, low-severity vulnerability discovered | Next business day | Security team |
```

## Playbook template per incident type (Step 3)

```markdown
## {{incident_type}} Playbook

### Detection triggers
- {{specific_alert_or_signal_1}}
- {{specific_alert_or_signal_2}}

### Immediate containment (first 30 minutes)
1. {{containment_step_1}}
2. {{containment_step_2}}
3. {{containment_step_3}}

### Evidence preservation
- [ ] {{evidence_item_1}}
- [ ] {{evidence_item_2}}

### Communication protocol
- Notify: {{role}} via {{channel}} within {{timeframe}}
- Do NOT: {{action_to_avoid}}

### Escalation path
- If {{condition}}, escalate to {{role}}

### Eradication steps
1. {{eradication_step}}

### Recovery steps
1. {{recovery_step}}

### Regulatory notification required?
- {{framework}}: {{requirement_and_deadline}}
```
