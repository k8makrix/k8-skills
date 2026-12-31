# OKR cascade templates

## Step 2: Level definitions

```
## OKR Cascade Architecture: {{Organization}}
**Date:** {{today}}

### Level definitions

| Level | Scope | Owner | Cadence | Purpose |
|-------|-------|-------|---------|---------|
| L1 | Enterprise | CEO / Executive team | Annual, reviewed quarterly | The 2-3 outcomes that define organizational success |
| L2 | Business unit / Product line | VP / GM / Product Director | Quarterly | How each major unit contributes to L1 outcomes |
| L3 | Team / Squad | Team lead / PM | Quarterly | What each team will deliver and measure |
| L4 | Individual / Pair | IC / Pair | Iteration (1-2 weeks) | Sprint-level focus areas (optional, lightweight) |
```

## Step 3: L1-L2 cascade

```
### L1: Enterprise Objectives

**O1: {{Objective 1}}**
- KR1: {{Key Result}} | Baseline: {{current}} | Target: {{target}} | Data source: {{where this is measured}}
- KR2: {{Key Result}} | Baseline: {{current}} | Target: {{target}} | Data source: {{where this is measured}}
- KR3: {{Key Result}} | Baseline: {{current}} | Target: {{target}} | Data source: {{where this is measured}}

**O2: {{Objective 2}}**
- KR1-KR3 (same structure)

### L2: Business Unit Objectives

**{{Business Unit / Product Line}} -> supports L1-O1**

**O1: {{Objective}}**
- KR1: {{Key Result}} | Baseline: {{current}} | Target: {{target}} | Data source: {{source}}
  - **Connection to L1:** This KR directly contributes to L1-O1-KR{{X}} because {{explanation}}
```

## Step 4: L3 team objectives

```
### L3: Team Objectives

**{{Team Name}} -> supports L2-{{Unit}}-O{{X}}**

**O1: {{Objective}}**
- KR1: {{Key Result}} | Baseline: {{current}} | Target: {{target}} | Data source: {{source}}
  - **Connection to L2:** This KR contributes to L2-{{X}}-KR{{Y}} because {{explanation}}
  - **Leading indicator:** {{what we'll see moving before the KR moves}}
  - **Measurement definition:** {{exactly how this number is calculated -- no ambiguity}}
```

## Step 5: Cascade validation

```
### Cascade Validation

| Check | Status | Notes |
|-------|--------|-------|
| Every L2 objective traces to at least one L1 objective | Pass/Fail | |
| Every L3 objective traces to at least one L2 objective | Pass/Fail | |
| No orphan objectives (objectives with no parent connection) | Pass/Fail | {{list any orphans}} |
| No vanity metrics (metrics that can only go up or are not actionable) | Pass/Fail | {{list any suspects}} |
| Key results are measurable with existing data sources | Pass/Fail | {{list any without data sources}} |
| No team owns a KR they can't influence | Pass/Fail | {{list any misassignments}} |
| Targets are ambitious but achievable (not sandbagged, not fantasy) | Pass/Fail | {{list any concerns}} |
| Measurement definitions are unambiguous | Pass/Fail | {{list any that need tightening}} |
```

## Step 6: Review rhythm

```
### OKR Review Rhythm

| Review | Frequency | Participants | Format | Output |
|--------|-----------|-------------|--------|--------|
| L1 strategic review | Quarterly | Executive team | 90-min meeting | Go/adjust/stop decisions on strategic bets |
| L2 portfolio review | Monthly | VPs + PMs | 60-min meeting | Progress against L2, resource allocation decisions |
| L3 team health | Bi-weekly or per iteration | Team + PM | 15-min standup add-on or async | KR progress, blockers, leading indicator check |
| L1-L3 cascade refresh | Quarterly | Cross-level | Half-day workshop | New quarter's objectives set, cascade validated |

**Review meeting rules:**
- Lead with the data, not the narrative. Show the numbers first, then discuss.
- Focus on red and amber KRs. Green KRs don't need airtime.
- Distinguish between "behind and fixable" vs. "behind and we should change the target."
- Update baselines and targets as you learn. OKRs are not commitments carved in stone.
```

## Output: full document

```
# OKR Cascade Design: {{Organization}}
**Date:** {{today}}
**Planning period:** {{e.g., FY2026 / Q3 2026}}

## Cascade Architecture
(Level definitions from Step 2)

## L1: Enterprise Objectives
(From Step 3)

## L2: Business Unit Objectives
(From Step 3)

## L3: Team Objectives
(From Step 4)

## Cascade Validation
(Checks from Step 5)

## Review Rhythm
(From Step 6)

## Data Source Inventory
| Metric | Data source | Reliability | Owner | Access |
|--------|-----------|-------------|-------|--------|
```
