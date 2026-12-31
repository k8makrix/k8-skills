# Accessibility maturity assessment template

Output template for [`/accessibility-maturity-assess`](../SKILL.md) Step 4. Fill every field; present it as formatted text in the conversation.

---

## Accessibility Maturity Assessment: {{organization or team name}}

**Date:** {{date}}
**Scope:** {{what they build}}
**Compliance context:** {{legal requirements or "none specified"}}

### Dimension scores

| Dimension | Score | Key observation |
|---|---|---|
| Leadership and culture | (1-5) | (one sentence) |
| Process integration | (1-5) | (one sentence) |
| Design practices | (1-5) | (one sentence) |
| Engineering practices | (1-5) | (one sentence) |
| Testing and QA | (1-5) | (one sentence) |

### Overall maturity level: {{lowest score}} -- {{level name}}

The overall level uses the weakest-link model. A team with strong engineering practices but no process integration will ship accessible code inconsistently, because nothing ensures it happens on every story.

### Biggest gap: {{dimension name}}

(Why this dimension is the bottleneck. How it limits the other dimensions.)

### What's working

(1-2 strengths to build on. Be specific.)

### 90-day action plan

**Month 1: Foundation**
- (Specific, actionable step targeting the biggest gap)
- (Second action)

**Month 2: Process**
- (Action that embeds accessibility into existing workflows)
- (Second action)

**Month 3: Scale**
- (Action that makes the improvement stick: training, automation, or accountability)
- (Second action)

### Recommended next steps

- [ ] Run [`/accessibility-audit`](https://k8mak.com/skills/accessibility-audit/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) on the highest-traffic product to get a baseline
- [ ] Identify an accessibility champion on the team
- [ ] Add accessibility acceptance criteria to the next 5 user stories (use [`/accessibility-ac-generate`](../../accessibility-ac-generate/SKILL.md))
