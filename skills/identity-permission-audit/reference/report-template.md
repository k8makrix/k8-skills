# Audit report template

```
# Identity Permission Audit -- {{client_name}}

**Generated:** (date)
**Cloud environment(s):** (AWS/Azure/GCP/hybrid)
**Identity provider(s):** (Entra ID/Okta/AWS IAM)
**Total identities assessed:** (count by type)

## Permission Scope Scorecard

| Dimension | Score | Key finding |
|-----------|-------|-------------|
| Least-privilege adherence | (R/Y/G) | (one sentence) |
| Access review cadence | (R/Y/G) | (one sentence) |
| Service account hygiene | (R/Y/G) | (one sentence) |
| Credential lifecycle | (R/Y/G) | (one sentence) |
| Resource ownership | (R/Y/G) | (one sentence) |
| AI baseline quality | (R/Y/G) | (one sentence) |

## Highest-Risk Identities

(Ranked list of identities or roles with the widest permission gaps and highest blast radius)

1. (Identity/role) -- Gap: (description) -- Risk: (what an attacker could do)
2. (Identity/role) -- Gap: (description) -- Risk: (what an attacker could do)
3. (Identity/role) -- Gap: (description) -- Risk: (what an attacker could do)

## Remediation Plan

### Immediate (this sprint)
- (Action) -- reduces (risk) -- rollback plan: (how to revert if it breaks something)

### Short-term (next 30 days)
- (Action) -- reduces (risk) -- estimated effort: (S/M/L)

### Structural (ongoing)
- (Practice to adopt) -- prevents (recurrence pattern)

## AI Baseline Improvement Forecast

If permissions are tightened per the remediation plan:
- Expected reduction in AI false positive rate: (qualitative estimate)
- Baseline stabilization timeline: (days/weeks after changes)
- Identities that will benefit most from tighter behavioral profiles: (list)

## Compliance Alignment

| Finding | Framework | Control | Status |
|---------|-----------|---------|--------|
| (finding) | (SOC 2 / ISO / etc.) | (control ID) | (gap/partial/met) |

## Open Questions
- (Unresolved items)
```
