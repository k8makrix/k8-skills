---
name: qa-maturity-assessment
description: >-
  Assess a team's quality assurance maturity across 6 dimensions, from
  acceptance criteria to quality culture, scored on what the team actually
  does. Use when you need to know where a team stands on quality and which
  improvement matters most. Triggers: "QA maturity", "assess our testing",
  "quality maturity assessment", "how mature is our QA".
status: experimental
updated: 2026-12-24
category: Assessment & Diagnostics
version: 1.0.0
license: MIT
distribution: public
tags: [quality, assessment, maturity]
---

# /qa-maturity-assessment -- Assess a team's quality assurance maturity [Experimental]

Use this when you want to understand where a team stands on quality practices and identify the highest-leverage improvement. Works for any software team regardless of size or stack. The assessment covers 6 dimensions from acceptance criteria through quality culture, scored on consistent behavior rather than theoretical knowledge. You walk away with a scored assessment, the bottleneck dimension, two growth recommendations and one practice to adopt this sprint.

> **Related skills:** Feeds [`/quality-coaching-plan`](../quality-coaching-plan/SKILL.md), which builds the improvement roadmap from these results. Follows the structure of [`/ai-maturity-assess`](https://k8mak.com/skills/ai-maturity-assess/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills). Part of the `/qa-uplift` skillset.

## You provide

- `{{team_name}}`: the team being assessed.
- `{{team_composition}}`: size and roles. Dedicated QA? Embedded testers? Does the PM write AC?
- `{{product_type}}`: consumer app, B2B SaaS, internal tool, API/platform.
- `{{team_tenure}}`: how long the team has been together. It affects expectations for mature practices.
- `{{answers}}`: the team's answers to the behavioral questions in Step 2, about what they actually do, not what they aspire to.

## Process

### Step 1: Identify the team context

Ask for `{{team_composition}}`, `{{product_type}}` and `{{team_tenure}}`. These fill the header of [`reference/assessment-template.md`](reference/assessment-template.md).

### Step 2: Assess each dimension

For each of the 6 dimensions, ask 2-3 behavioral questions. Ask about what the team **actually does**, not what they aspire to.

**The 6 dimensions:**

1. **Acceptance Criteria Quality:** How well does the team write and use Gherkin AC?
2. **Test Design:** How systematically does the team identify what to test?
3. **Test Automation:** How much testing is automated, and how reliable is it?
4. **CI/CD Integration:** How tightly are tests integrated into the build and deploy pipeline?
5. **Defect Management:** How does the team find, classify, and learn from bugs?
6. **Quality Culture:** Who owns quality? Is it everyone's job or just QA's?

**Scoring levels:**
- 1 = Not Yet Started (no structured practice)
- 2 = Growing (ad hoc, inconsistent, individual effort)
- 3 = Meets Expectations (consistent practice, team-wide adoption)
- 4 = Exceeds Expectations (measurable, continuously improving, teaching others)
- 5 = Leading (industry-standard practice, shaping org-wide standards)

**Example questions:**

*Acceptance Criteria Quality:*
- "Walk me through the last story your team shipped. What did the acceptance criteria look like?"
- "When a story has ambiguous AC, what happens?"
- "Does the team write Gherkin scenarios, and if so, who writes them?"

*Test Design:*
- "How does the team decide what to test for a new feature?"
- "Do you use techniques like boundary value analysis or decision tables, or is it more intuitive?"

*Test Automation:*
- "What percentage of your AC have automated tests?"
- "How often do flaky tests block the pipeline?"

*CI/CD Integration:*
- "Do tests run automatically on every commit? What happens when they fail?"
- "How long does the test suite take to run?"

*Defect Management:*
- "When a bug reaches production, how does the team respond?"
- "Do you track where defects originate: requirements gap, test gap, or implementation gap?"

*Quality Culture:*
- "Who on the team feels responsible for quality?"
- "When was the last time the team changed a practice because of a quality issue?"

Ask one dimension at a time. Listen before moving on. Note each answer against its dimension; Step 3 scores from these notes, and Step 4 writes them into [`reference/assessment-template.md`](reference/assessment-template.md).

### Step 3: Score and explain

Score each dimension 1-5 based on **consistent team behavior** (not their best sprint). Briefly explain the reasoning for each score. Each score and its reasoning goes into the dimension table in [`reference/assessment-template.md`](reference/assessment-template.md).

### Step 4: Generate the assessment

Fill the template in [`reference/assessment-template.md`](reference/assessment-template.md): dimension scores with a one-sentence key observation each, the overall maturity level, the bottleneck dimension, two growth recommendations and one practice to adopt this sprint.

The overall maturity level uses the **weakest-link model**: your overall level equals your lowest dimension score. A team with strong automation but weak AC is still producing tests from unclear requirements.

### Step 5: Discuss

Ask:
- Does this assessment feel accurate to how your team works?
- Any scores you'd adjust based on context I didn't ask about?
- Want to build a coaching plan from these results using [`/quality-coaching-plan`](../quality-coaching-plan/SKILL.md)?

## Output contract

Present the assessment as formatted text in the conversation.

- [ ] All 6 dimensions are scored 1-5, each with a one-sentence key observation and the reasoning behind the score.
- [ ] Every score reflects consistent team behavior, not plans or the best sprint.
- [ ] The overall level equals the lowest dimension score (weakest link).
- [ ] The bottleneck dimension says why it matters and how it limits the others.
- [ ] Priority 1 targets the weakest dimension and Priority 2 the second weakest, each specific and actionable.
- [ ] One concrete practice the team can try in the next sprint is named.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Writing guidelines

- **Score on behavior, not aspiration.** "We plan to start writing Gherkin" is a 1-2, not a 3.
- **Be encouraging.** Low scores are starting points, not failures. Frame growth as achievable.
- **Be specific in recommendations.** "Improve testing" is too vague. "Start writing Gherkin AC for your top 3 user workflows, then generate failing e2e tests from them" is actionable.
- **One dimension at a time.** Don't rush. The conversation surfaces nuance that a questionnaire misses.
- **Gherkin is the throughline.** AC quality is the foundation: if AC is weak, everything downstream suffers.

## Ruled out

- Never score aspiration. A plan to start a practice is a 1-2, not a 3.
- Never score on the team's best sprint; score consistent behavior.
- Never frame low scores as failures.
- Never write a vague recommendation such as "Improve testing".
- Never rush through the dimensions or ask them all at once.

## Not covered

- Building the improvement roadmap from these scores: use [`/quality-coaching-plan`](../quality-coaching-plan/SKILL.md).
- Running the whole QA uplift arc: use `/qa-uplift`.
- Assessing AI maturity instead of QA: use [`/ai-maturity-assess`](https://k8mak.com/skills/ai-maturity-assess/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Writing the team's test strategy: use [`/test-strategy`](../test-strategy/SKILL.md).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
