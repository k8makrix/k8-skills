---
name: survey-design
description: 'Design a survey from objectives to analysis plan: question flow, scales, a bias check, a distribution and sample plan and an analysis approach. Use when you need "how many" or "how much" from a larger sample, not "why". Triggers: "survey", "questionnaire", "survey questions", "how many responses do I need".'
status: stable
updated: 2026-12-25
category: UX Research
version: 1.0.0
license: MIT
distribution: public
tags: [research, ux, methodology]
---

# /survey-design -- Design a survey from objectives to analysis plan [Stable]

Use this when you need quantitative data from a larger sample: measuring attitudes, satisfaction, feature preferences or behavior frequency. You walk away with a complete survey: objectives, question design, scale selection, bias checks, a distribution plan and an analysis approach. Surveys answer "how many" and "how much"; for "why", use interviews instead.

> **Related skills:** Use [`/interview-plan`](https://k8mak.com/skills/interview-plan/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) instead for qualitative depth. Feeds [`/research-synthesize`](https://k8mak.com/skills/research-synthesize/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for post-survey analysis. Pairs with [`/screener-design`](../screener-design/SKILL.md) when targeting a specific segment.

## You provide

- `{{research_questions}}`: what you need to learn ("How satisfied are users with onboarding?", "Which features do enterprise users value most?").
- `{{decisions}}`: what will change based on the results. If nothing changes, don't survey.
- `{{audience}}`: who should respond: segment, sample size target, any quotas.
- `{{channel}}`: how you will reach respondents: in-product, email, panel, social.
- `{{existing_data}}` (optional): qualitative findings the survey should validate at scale. Surveys are best when grounded in prior qualitative work.
- `{{constraints}}`: timeline, budget, tool (Typeform, Google Forms, SurveyMonkey, Qualtrics).

## Process

### Step 1: Gather inputs

First check that a survey is the right tool:

| You need | Use |
|---|---|
| Why people do something, in their words | [`/interview-plan`](https://k8mak.com/skills/interview-plan/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) |
| How common something is across a group you cannot gather | A survey: this skill |
| What the people in this room think, now | A live poll. Report it as the room's view, never as a sample |
| Whether people can use something | [`/usability-test-plan`](../usability-test-plan/SKILL.md) |

Then ask for anything in **You provide** that is missing.

### Step 2: Define survey objectives and structure

Fill in the objectives and structure template in [`reference/survey-templates.md`](reference/survey-templates.md): primary, secondary and tertiary objectives, then the structure. As rules of thumb to adjust, target 3-5 minutes (maximum 7) and 8-15 questions (maximum 20), flowing through screening and demographics (2-3 questions), core research questions (5-8), open-ended follow-up (1-2) and closing with optional contact info (1).

### Step 3: Write the questions

Write each question from the question template in [`reference/survey-templates.md`](reference/survey-templates.md), with its type, options or scale, and purpose. The four sections: context (role or segment, usage frequency), core questions (Likert statements on a single concept, rank order or MaxDiff, behavior frequency asked as a count over a recent, named period, and a feature matrix), open-ended (the single biggest improvement, plus an optional catch-all) and closing (willingness to join a follow-up interview, for qualitative recruiting).

Behavior frequency options start at 0, have no gaps and no overlaps, and cover the largest answer: "In the last 7 days, how many times did you (behavior)? 0 / 1 / 2-3 / 4 or more".

### Step 4: Bias check

Review each question against the bias check table in [`reference/survey-templates.md`](reference/survey-templates.md): single concept, neutral framing, balanced scale, exhaustive options, mutually exclusive options.

Common bias traps to catch:
- **Leading questions:** "How much do you love our new feature?" → "How would you rate your experience with the new feature?"
- **Double-barreled:** "How satisfied are you with speed and reliability?" → Split into two questions
- **Acquiescence bias:** All questions phrased positively → Mix positive and negative statements
- **Social desirability:** "Do you read the documentation?" → "In the last 7 days, how many times did you open the documentation?" with 0 as an option
- **Vague frequency:** "How often do you export reports? Often / Sometimes / Rarely" → "How many reports did you export in the last 7 days? 0 / 1 / 2-3 / 4 or more". One person's "often" is another's "rarely"
- **Missing options:** No "Not applicable" or "I don't know" when these are legitimate answers

### Step 5: Distribution and sample plan

Fill in the distribution plan in [`reference/survey-templates.md`](reference/survey-templates.md): channel, target sample size, expected response rate, invitations needed (sample size / response rate, shown as math), timeline and incentive. Use the user's own past response rate if they have one; otherwise the sourced 2025 benchmarks in that file. Size the sample from its guidance: as rules of thumb, 50-100 responses for directional insights and 100-200 per segment for comparing 2-3 groups; about 385 for 95% confidence at ±5% margin (Cochran's formula for a large population, sourced there). For NPS benchmarking, size the sample from the smallest difference from the benchmark you need to detect. Add the reminder schedule: invitation on day 0, reminders on days 3 and 7, close on day 10.

### Step 6: Analysis plan

Fill in the analysis plan in [`reference/survey-templates.md`](reference/survey-templates.md): one analysis method per question and what you're looking for (distributions and bimodal camps for Likert, top-3 frequency for rankings, cross-tabs by segment, thematic coding for open text). For reporting: state who was invited, how many answered and who could not have answered (for example, people who left before the survey went out), beside the results, not in an appendix. Use [`/research-synthesize`](https://k8mak.com/skills/research-synthesize/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for full synthesis and [`/research-readout`](https://k8mak.com/skills/research-readout/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for the stakeholder presentation.

### Step 7: Review and validate

Ask the user:
- Can you complete this survey in under 5 minutes? (Time yourself.)
- Is every question earning its place? (If removing a question wouldn't change a decision, cut it.)
- Are the scales consistent? (Don't mix 5-point and 7-point scales without reason.)
- Will the target audience understand every question without context? (Test with 2-3 people before launching.)
- Is the analysis plan clear? (If you don't know what you'll do with the data, don't collect it.)

## Output contract

Present the survey design as formatted text in the conversation. The user copies questions into their survey tool and adapts formatting. Follow up with [`/research-synthesize`](https://k8mak.com/skills/research-synthesize/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) after data collection.

- [ ] The tool check in Step 1 was made, and a survey is the right tool for the research questions.
- [ ] Every question ties to a named decision and has a stated purpose.
- [ ] The survey has at most 20 questions and takes at most 7 minutes (rule-of-thumb caps), or the plan says why it runs longer.
- [ ] Every scale has anchors, and scales are consistent.
- [ ] Every behavior question asks for a count over a recent, named period, starting at 0 with no gaps or overlaps.
- [ ] Every question passes the bias check, or the failure is fixed.
- [ ] The distribution plan shows invitations needed as sample size divided by response rate, and names where the response rate came from.
- [ ] The analysis plan names a method for every question.
- [ ] The reporting note says who was invited, who answered and who could not have answered.
- [ ] Prose is plain and direct, with no em-dashes.

## Survey design rules

- **Every question must tie to a decision.** If the answer won't change what you do, don't ask it.
- **Shorter is always better.** [SurveyMonkey's data](https://www.surveymonkey.com/curiosity/survey_questions_and_completion_rates/) finds drop-off rises most sharply with each added question up to about 15. Aiming for around 10 is a rule of thumb, not a measured optimum.
- **Closed questions measure, open questions discover.** Use closed for quantitative data, open for unexpected insights.
- **Scales need anchors.** "1-5" means nothing. "1 = Never, 5 = Daily" means something.
- **Don't survey when you should interview.** If you don't yet know the right questions to ask, do qualitative research first.
- **Pilot before launch.** Send to 3-5 people and watch them take it. Fix confusion before it reaches 300 people.
- **Plan the analysis before writing questions.** If you don't know how you'll analyze the data, you're collecting the wrong data.

**Framework source:** the tool check, the counted-behavior questions and the coverage note adapt ideas from Paweł Huryn's [`survey-design`](https://github.com/phuryn/pm-skills) skill (MIT), which draws on Caroline Jarrett's *Surveys That Work*.

## Ruled out

- Never survey when nothing will change based on the results.
- Never report a live poll as a sample; it is the room's view.
- Never survey when you should interview: if you don't yet know the right questions, do qualitative research first.
- Never ask a question that won't change what you do.
- Never use a scale without anchors, or mix 5-point and 7-point scales without reason.
- Never ask vague frequency ("often", "sometimes", "rarely"); ask for a count.
- Never launch without piloting with 3-5 people.
- Never collect data you don't know how you'll analyze.
- Never bury who could not have answered in an appendix.

## Not covered

- Qualitative "why" research: use [`/interview-plan`](https://k8mak.com/skills/interview-plan/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Testing whether people can use something: use [`/usability-test-plan`](../usability-test-plan/SKILL.md).
- Screening participants for a specific segment: use [`/screener-design`](../screener-design/SKILL.md).
- Synthesizing the results: use [`/research-synthesize`](https://k8mak.com/skills/research-synthesize/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Presenting the findings to stakeholders: use [`/research-readout`](https://k8mak.com/skills/research-readout/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
