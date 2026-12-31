# /change-readiness-assessment templates

## Readiness dimensions (Step 2)

```
## Change Readiness Assessment: {{Organization}}
### Change: {{specific change being attempted}}
**Date:** {{today}}

### Readiness Dimensions

| Dimension | Score (1-5) | Evidence | Risk level |
|-----------|-------------|----------|------------|
| Leadership alignment | | | |
| Middle management capacity | | | |
| Team capability | | | |
| Cultural compatibility | | | |
| Infrastructure readiness | | | |
```

## Resistance map (Step 3)

```
### Resistance Map

| Pattern | Where observed | Severity | Root cause |
|---------|---------------|----------|------------|
| **Rational skepticism** -- "Show me evidence this works" | | High/Med/Low | |
| **Loss aversion** -- "I'll lose status/autonomy/expertise" | | High/Med/Low | |
| **Change fatigue** -- "Not another initiative" | | High/Med/Low | |
| **Capacity overload** -- "I can't do my job AND learn a new way" | | High/Med/Low | |
| **Trust deficit** -- "Leadership doesn't follow through" | | High/Med/Low | |
| **Identity threat** -- "This changes who I am professionally" | | High/Med/Low | |
| **Silent compliance** -- "I'll nod along and do nothing" | | High/Med/Low | |
```

## Overall readiness (Step 4)

```
### Overall Readiness

**Composite score:** {{sum of 5 dimensions}} / 25

| Range | Assessment | Recommendation |
|-------|-----------|----------------|
| 20-25 | Ready to proceed | Launch with standard change management |
| 15-19 | Proceed with targeted investment | Address the lowest-scoring dimensions before or during launch |
| 10-14 | Significant risk | Invest in readiness before launching; rushing will create failure that poisons future attempts |
| 5-9 | Not ready | The change will fail in its current form; redesign the approach or address foundational blockers first |

**This organization scores: {{score}} -- {{assessment}}**
```

## Critical blockers (Step 5)

```
### Critical Blockers

**Blocker 1: {{name}}**
- What: {{specific description}}
- Why it's fatal: {{what happens if this isn't addressed}}
- Evidence: {{what you observed or heard}}
- Addressable? {{Yes with investment / Yes but timeline risk / No -- redesign the change}}

**Blocker 2: {{name}}**
- (same structure)
```

## Output document

```
# Change Readiness Assessment: {{Organization}}
## Change: {{description}}
**Date:** {{today}}
**Assessor:** {{name/role}}

## Executive Summary
(2-3 sentences: what's the readiness verdict and what should happen next?)

## Readiness Dimensions
(Table from Step 2)

## Resistance Map
(Table and detail from Step 3)

## Overall Readiness Score
(Calculation and assessment from Step 4)

## Critical Blockers
(Detail from Step 5)

## Recommended Path
(Recommendation and next steps from Step 6)

## Risks to This Assessment
| Assumption | If wrong, then... |
|-----------|-------------------|
```
