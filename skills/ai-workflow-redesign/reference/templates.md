# /ai-workflow-redesign templates

## Step 2: Map the current workflow

```
## Current Workflow: {{Workflow Name}}

| Step | Actor | Action | Time | Pain level | Notes |
|------|-------|--------|------|------------|-------|
| 1 | {{role}} | {{what they do}} | {{duration}} | None/Low/Med/High | {{context}} |
| 2 | {{role}} | {{what they do}} | {{duration}} | None/Low/Med/High | {{context}} |
```

## Step 3: Classify each step for AI potential

```
### AI Opportunity Classification

| Step | Classification | Rationale | Risk if AI handles it |
|------|---------------|-----------|----------------------|
| {{step}} | {{classification}} | {{why}} | {{what could go wrong}} |
```

## Step 4: Design the new workflow

```
## Redesigned Workflow: {{Workflow Name}}

| Step | Actor | Action | AI role | Time (new) | Change from current |
|------|-------|--------|---------|------------|-------------------|
| 1 | {{human/AI/both}} | {{what happens}} | {{what AI does specifically}} | {{duration}} | {{what changed and why}} |
| 2 | {{human/AI/both}} | {{what happens}} | {{what AI does specifically}} | {{duration}} | {{what changed and why}} |
```

## Step 5: Define the human-AI operating model

```
### Human-AI Operating Model

#### Role changes
| Role | Current responsibilities | New responsibilities | What they stop doing | What they start doing |
|------|----------------------|---------------------|--------------------|--------------------|
| {{role}} | {{current}} | {{new}} | {{removed}} | {{added}} |

#### Quality assurance
| AI-handled step | Review method | Review frequency | Escalation trigger |
|----------------|--------------|-----------------|-------------------|
| {{step}} | {{how quality is checked}} | {{every time / sample / exception-based}} | {{when to pull a human in}} |

#### Feedback loop
| Signal | Source | Frequency | Action |
|--------|--------|-----------|--------|
| AI output quality | {{human reviewers, automated checks}} | {{cadence}} | {{what to do when quality drops}} |
| Process efficiency | {{time tracking, throughput metrics}} | {{cadence}} | {{what to adjust}} |
| User/customer impact | {{satisfaction scores, error reports}} | {{cadence}} | {{what to escalate}} |
```

## Step 6: Estimate the impact

```
### Impact Estimate

| Metric | Current | Projected | Improvement | Confidence |
|--------|---------|-----------|-------------|------------|
| End-to-end time | {{time}} | {{time}} | {{%}} | High/Med/Low |
| Human hours per cycle | {{hours}} | {{hours}} | {{%}} | High/Med/Low |
| Error rate | {{%}} | {{%}} | {{change}} | High/Med/Low |
| Cost per cycle | {{cost}} | {{cost}} | {{savings}} | High/Med/Low |
| Capacity (cycles per period) | {{count}} | {{count}} | {{increase}} | High/Med/Low |

**Assumptions behind these estimates:**
- {{list assumptions so the user can evaluate confidence}}
```

## Step 7: Assess team AI design readiness

Most teams can adopt AI tools. Fewer can design the human-AI interaction well. Assess the team's readiness to design (not just use) the AI-integrated workflow:

| Capability | Current state | Gap | Recommendation |
|------------|--------------|-----|----------------|
| **AI interaction design** -- Can the team design how users interact with AI outputs (confidence display, error recovery, progressive disclosure)? | (None / Basic / Strong) | {{gap}} | {{recommendation -- e.g., pair with UX on AI-specific patterns}} |
| **Evaluation discipline** -- Can the team define and measure AI quality for this workflow? | (None / Basic / Strong) | {{gap}} | {{recommendation -- e.g., run [`/ai-eval-design`](https://k8mak.com/skills/ai-eval-design/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) before launch}} |
| **Trust calibration** -- Does the team understand how users will form trust (or distrust) with the AI components? | (None / Basic / Strong) | {{gap}} | {{recommendation -- e.g., include trust metrics}} |
| **Failure mode design** -- Has the team designed what happens when the AI is wrong, slow, or unavailable? | (None / Basic / Strong) | {{gap}} | {{recommendation -- e.g., write a fallback for each AI step}} |

If most capabilities are "None," close those gaps alongside the workflow redesign, not after it.

## Step 8: Plan the transition

```
### Transition Plan

**Phase 1: Shadow mode ({{duration}})**
- AI runs in parallel with current process
- Humans continue doing the work; AI output is compared but not used
- Purpose: validate AI quality before trusting it

**Phase 2: Augmented mode ({{duration}})**
- AI produces first drafts; humans review and edit
- Measure edit distance (how much humans change AI output)
- Purpose: build trust and calibrate quality gates

**Phase 3: Operational mode (ongoing)**
- AI handles classified steps; humans handle judgment and exceptions
- Quality assurance runs on defined cadence
- Purpose: the new normal

**Rollback trigger:** {{what would cause you to revert to the old workflow}}
```

## Output format

```
# AI Workflow Redesign: {{Workflow Name}}
**Organization:** {{name}}
**Date:** {{today}}

## Current Workflow
(Map from Step 2)

## AI Opportunity Classification
(Table from Step 3)

## Redesigned Workflow
(Map from Step 4)

## Human-AI Operating Model
(Detail from Step 5)

## Impact Estimate
(Table from Step 6)

## Transition Plan
(Phases from Step 8)
```
