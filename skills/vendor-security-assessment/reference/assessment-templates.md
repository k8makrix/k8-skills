# Assessment templates

## Scoring criteria (Step 3)

```markdown
| Domain | Weight | Pass/Fail Items | Scored Items |
|---|---|---|---|
| Data Encryption | {{weight}}% | Encryption at rest (AES-256 or equivalent) -- MUST PASS | Key management maturity |
| Access Controls | {{weight}}% | MFA for admin access -- MUST PASS | RBAC granularity, access review cadence |
| Incident Response | {{weight}}% | Documented IR plan -- MUST PASS | Notification timeline, testing frequency |
| Compliance | {{weight}}% | SOC 2 Type II or equivalent -- MUST PASS (for sensitive data) | Audit recency, scope coverage |
| Business Continuity | {{weight}}% | None | RTO/RPO, DR testing frequency |
```

## Response scoring (Step 4)

```markdown
| Domain | Question | Vendor Response | Rating | Notes |
|---|---|---|---|---|
| {{domain}} | {{question}} | {{response_summary}} | Red / Yellow / Green | {{risk_note}} |
```

## Risk assessment (Step 5)

```markdown
## Vendor Risk Assessment -- {{vendor_name}} -- {{date}}

**Overall Risk Rating:** Low / Medium / High / Critical

**Red Flags:** {{count}}
{{list_red_flags}}

**Yellow Flags:** {{count}}
{{list_yellow_flags}}

**Residual Risks:**
- {{risk_description}} -- Likelihood: {{L}}, Impact: {{I}}

**Compensating Controls (your organization should implement):**
- {{control_description}} -- addresses {{residual_risk}}
```
