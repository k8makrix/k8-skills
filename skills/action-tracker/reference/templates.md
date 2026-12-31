# /action-tracker templates

## Commitment record (Step 2)

```markdown
| Field | Value |
|-------|-------|
| Description | {{specific, verifiable commitment}} |
| Owner | {{who made the commitment}} |
| Recipient | {{who is waiting on it}} |
| Deadline | {{explicit or inferred date}} |
| Source | {{meeting/slack/email}} |
| Source date | {{when the commitment was made}} |
| Status | {{open / done / overdue / at-risk}} |
```

## Commitment ledger (Step 4)

```markdown
# Commitment Ledger -- {{date_range}}

## {{workstream_1}}

| # | Commitment | Owner | Recipient | Deadline | Status | Source |
|---|-----------|-------|-----------|----------|--------|--------|
| 1 | {{description}} | {{owner}} | {{recipient}} | {{deadline}} | {{status}} | {{source, date}} |
| 2 | {{description}} | {{owner}} | {{recipient}} | {{deadline}} | {{status}} | {{source, date}} |

**Overdue ({{count}}):** Items 1, 4
**At-risk ({{count}}):** Items 6, 7
**No deadline set ({{count}}):** Items 9

## {{workstream_2}}
{{same format}}

---
**Totals:** {{total_open}} open | {{total_overdue}} overdue | {{total_at_risk}} at-risk | {{total_done}} completed this period
```

## Nudge messages (Step 5)

```markdown
## Nudge messages

### {{commitment_description}}
**To:** {{owner}}
**Channel:** {{suggested: Slack DM / email / meeting}}
**Draft:** "{{2 sentences max -- warm, specific, professional. Reference the original commitment and ask for an update or revised timeline.}}"
```

## Week-over-week reconciliation (Step 6)

```markdown
## Week-over-week reconciliation

**Closed this week ({{count}}):**
- {{commitment}} -- completed {{date}}

**Unchanged / stale ({{count}}):**
- {{commitment}} -- open since {{original_date}}, now {{days}} days old

**New this week ({{count}}):**
- {{commitment}} -- added {{date}} from {{source}}

**Rolled deadlines ({{count}}):**
- {{commitment}} -- deadline moved from {{old}} to {{new}}
```
