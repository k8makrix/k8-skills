# Compliance map templates

## Control mapping table (Step 3)

```markdown
| Req ID | Requirement Description | Current Control | Control Type | Maturity (1-5) | Evidence Available | Gap Status |
|---|---|---|---|---|---|---|
| {{req_id}} | {{requirement}} | {{current_control_or_none}} | Preventive / Detective / Corrective | {{1-5}} | {{yes/partial/no}} | Fully Met / Partially Met / Not Met |
```

**Maturity scale:**
1. **Ad hoc** -- done inconsistently, no documentation
2. **Repeatable** -- done consistently but not documented
3. **Defined** -- documented policy and procedure exists
4. **Managed** -- documented, measured, and reviewed periodically
5. **Optimized** -- continuously improved based on metrics

The critical distinction: "we do this informally" vs. "we have documented evidence." Auditors care about evidence. An undocumented control is, for audit purposes, a gap.

## Gap remediation table (Step 4)

```markdown
| Req ID | Gap Description | Remediation Action | Effort (S/M/L) | Suggested Control | Evidence Needed | Owner |
|---|---|---|---|---|---|---|
| {{req_id}} | {{what_is_missing}} | {{specific_action}} | {{effort}} | {{control_description}} | {{what_auditor_wants}} | {{team_or_person}} |
```

Distinguish between:
- **Documentation gaps** -- the control exists but isn't written down (often quick wins)
- **Process gaps** -- the procedure doesn't exist and needs to be built
- **Technical gaps** -- tooling or infrastructure changes required
- **Evidence gaps** -- the control runs but doesn't produce audit-ready evidence

## Readiness scorecard (Step 5)

```markdown
## Readiness Scorecard -- {{framework}} -- {{date}}

| Domain | Total Requirements | Fully Met | Partially Met | Not Met | Coverage % |
|---|---|---|---|---|---|
| {{domain}} | {{total}} | {{met}} | {{partial}} | {{not_met}} | {{percentage}} |

**Overall readiness:** {{percentage}}%
**Critical gaps blocking certification/attestation:** {{count}}
**Estimated remediation timeline:** {{weeks/months}}
```

Flag any single gap that would block certification on its own (e.g., no encryption at rest for a SOC 2 confidentiality criterion).

## Audit preparation timeline (Step 6)

```markdown
## Audit Preparation Timeline

### {{audit_date - 12 weeks}}: Evidence gathering begins
- [ ] Assign evidence owners per domain
- [ ] Create shared evidence repository with access controls
- [ ] Begin collecting {{specific_evidence_types}}

### {{audit_date - 8 weeks}}: Gap remediation deadline
- [ ] All critical gaps remediated
- [ ] Documentation reviewed and updated
- [ ] Control testing completed internally

### {{audit_date - 4 weeks}}: Dry run
- [ ] Internal audit simulation
- [ ] Interview preparation for key personnel
- [ ] Evidence package reviewed for completeness

### {{audit_date - 1 week}}: Final preparation
- [ ] Evidence repository finalized
- [ ] Logistics confirmed (auditor access, rooms, schedules)
- [ ] Point of contact assigned for auditor questions
```
