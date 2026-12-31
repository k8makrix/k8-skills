# Triage report template and severity matrix -- /jira-triage

## Triage report (Step 5)

Produce a structured triage report for review:

---

## Jira Triage: (Project Key)

**Date:** (date)
**Issues triaged:** (N)
**Filter:** (description of filter used)

### Triage summary
| Category | Count | High confidence | Needs review |
|----------|-------|----------------|--------------|
| Bug | (n) | (n) | (n) |
| Feature | (n) | (n) | (n) |
| Tech Debt | (n) | (n) | (n) |
| Question | (n) | (n) | (n) |
| Spike | (n) | (n) | (n) |

### Issue-by-issue triage
| Issue | Summary | Category | Confidence | Suggested assignee | Reasoning |
|-------|---------|----------|------------|-------------------|-----------|
| (KEY-123) | (summary) | Bug | High | @alice (security team) | Describes auth failure; security component |
| (KEY-124) | (summary) | Feature | Medium | @bob (frontend) | Requests UI change; could also be enhancement |

### Needs manual review
(List issues where confidence is Low or category is ambiguous)

### Recommended actions
1. Apply high-confidence categorizations (N issues)
2. Review medium-confidence items (N issues)
3. Manually triage low-confidence items (N issues)

---

## Severity matrix and bug workflow (Step 5b)

**Severity classification:**

| Level | Label | Definition | Response SLA | Escalation |
|-------|-------|-----------|-------------|------------|
| SEV-1 | Critical | Service down, data loss, security breach | Immediate -- drop everything | Page on-call + engineering lead |
| SEV-2 | Major | Significant degradation, large user subset affected | Within 4 hours | Notify team lead |
| SEV-3 | Minor | Limited impact, workaround available | Within 1 sprint | Triage into backlog |
| SEV-4 | Low | Cosmetic, edge case, no user-facing impact | Best effort | Standard backlog prioritization |

**Bug lifecycle workflow:**
Reported -> Triaged -> Assigned -> In Progress -> Fixed -> In Review -> Verified -> Closed

Transition rules:
- **Reported -> Triaged:** Triage owner assigns severity and category (this skill automates this step)
- **Triaged -> Assigned:** Route to owner based on component and severity
- **Fixed -> In Review:** Code review required before verification
- **In Review -> Verified:** QA or reporter confirms the fix resolves the issue
- **Any state -> Closed (Won't Fix):** Requires written rationale
