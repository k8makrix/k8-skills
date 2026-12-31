---
name: screener-design
description: 'Write a participant screening survey with qualifying questions, a qualification matrix, a recruitment plan and an outreach message. Use when you need the right people for interviews, usability tests, diary studies or concept tests. Triggers: "screener", "recruit participants", "screening questions", "who should we talk to".'
status: stable
updated: 2026-12-25
category: UX Research
version: 1.0.0
license: MIT
distribution: public
tags: [research, recruiting, methodology]
---

# /screener-design -- Write participant screening surveys for research recruitment [Stable]

Use this when you need to recruit the right participants for user research: interviews, usability tests, diary studies or concept tests. You walk away with a screening survey with qualifying questions, disqualification criteria, a qualification matrix, recruitment channel recommendations and an outreach message. Recruiting the wrong people is the fastest way to waste a research budget.

> **Related skills:** Feeds [`/interview-plan`](https://k8mak.com/skills/interview-plan/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) and [`/usability-test-plan`](../usability-test-plan/SKILL.md). Follows [`/persona-create`](https://k8mak.com/skills/persona-create/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills), which defines the target user before you write the screener.

## You provide

- `{{study_type}}`: interviews, usability test, diary study, survey or concept test.
- `{{target_user}}`: who you need, by role, behavior, experience level and context. Link a persona if one exists.
- `{{participant_count}}`: how many, and any quotas ("3 power users, 3 new users").
- `{{disqualifiers}}`: who should not participate: competitors, employees, people who recently took part in research.
- `{{incentive}}`: what you are offering: gift card amount, product credit, early access.
- `{{channels}}`: where you will find these people: customer list, panel service, social media, in-product intercept.
- `{{timeline}}`: when participants must be confirmed by.

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing.

### Step 2: Design the screener

Use the participant count and quotas the user gave in Step 1.

Fill in the screener template in [`reference/screener-templates.md`](reference/screener-templates.md): a target profile (who we want, sample size, who to disqualify) and seven screening questions:

1. Q1, a demographic or role qualifier.
2. Q2, a behavior qualifier: what they actually do ("How often do you [relevant activity] in a typical week?").
3. Q3, an experience qualifier, which assigns segments ("How long have you been using [product/tool category]?").
4. Q4, a context qualifier (optional): team size, industry.
5. Q5, the disqualification check: "Do you or does anyone in your household work in [industry/competitor list]?"
6. Q6, availability: a no goes to the waitlist, not out.
7. Q7, consent to recording or observation: a no disqualifies.

### Step 3: Write the qualification matrix

Fill in the matrix template in [`reference/screener-templates.md`](reference/screener-templates.md): accepted and rejected answers per question, then the three tiers. **Must-qualify:** Q1, Q2, Q5 (all must pass). **Segment-by:** Q3 (use to fill quotas). **Nice-to-have:** Q4 (use for tiebreaking if over-recruited).

### Step 4: Recruitment plan

Fill in the recruitment plan template in [`reference/screener-templates.md`](reference/screener-templates.md): each channel with expected yield, timeline, cost and what it is best for (customer email list, panel service, in-product intercept, social media or community, internal dogfooding). The panel row carries the sourced recruiting fee and incentive ranges. Name a recommended approach (primary channel plus a backup if the primary underperforms) and how much to over-recruit by. A common rule of thumb is 20-30%, for example 7 recruited for 5 sessions; adjust it to your own no-show history. For scale, [Nielsen, "Recruiting Test Participants for Usability Studies", Nielsen Norman Group, 2003](https://www.nngroup.com/articles/recruiting-test-participants-for-usability-studies/) reports an average no-show rate of 11% and says rates vary a lot from one study to the next.

### Step 5: Outreach message

Draft the recruitment message from the template in [`reference/screener-templates.md`](reference/screener-templates.md): a subject line naming the incentive and the time asked, who you are looking for, what's involved, the incentive, and a link to the screener. It is a draft the user sends; this skill sends nothing.

### Step 6: Review and validate

Ask the user:
- Do the screening questions actually distinguish your target users from everyone else?
- Is the screener short enough? (A common rule of thumb, not a measured cut-off: keep it to 8 questions or fewer, 5-6 if you can. In [User Interviews' analysis of over 42,000 screeners](https://www.userinterviews.com/screener-dropoff-report), the median screener had 7 questions, and dropoff rose with each open-ended question while staying fairly flat as closed-ended ones were added, so cut open-ended questions first.)
- Are the disqualification criteria too strict? (Over-screening is as bad as under-screening.)
- Will the recruitment channels reach the right people in time?

## Output contract

Present the screener as formatted text in the conversation. The user copies it into their survey tool (Google Forms, Typeform, panel platform) and adapts formatting as needed.

- [ ] The target profile names who we want, the sample size with any quotas, and who is disqualified.
- [ ] Every screening question maps each answer to qualify, disqualify, a segment or the waitlist.
- [ ] Qualifying questions screen for behavior, not demographics alone.
- [ ] The disqualification check covers competitors, employees and anyone in research within the last 6 months.
- [ ] Availability and consent questions are included.
- [ ] The qualification matrix marks must-qualify, segment-by and nice-to-have questions.
- [ ] The recruitment plan names a primary channel, a backup, and an over-recruit number (20-30% as a starting point).
- [ ] The screener has 8 questions or fewer and takes under 3 minutes.
- [ ] The recruitment message is presented as a draft for the user to send.
- [ ] Prose is plain and direct, with no em-dashes.

## Screener design rules

- **Screen for behavior, not demographics.** "Uses project management software 3+ times per week" is better than "Age 25-40 in tech industry."
- **Hide the qualifying answers.** Don't make it obvious which answer gets you in. Randomize option order. Include plausible wrong answers.
- **One question per concept.** Don't ask "How often do you use X and how satisfied are you?": split it.
- **Keep it under 3 minutes.** Long screeners reduce response rates and attract people who have too much free time (not your target user).
- **Always include a disqualification check** for competitors, employees, and recent research participants (within 6 months).
- **Over-recruit.** Some people will not show up. Recruiting 20-30% extra is a common rule of thumb, not a measured rate: if you need 5, recruit 7, then adjust to your own no-show history.

## Ruled out

- Never screen on demographics when a behavior question would do.
- Never make it obvious which answer gets someone in.
- Never ask about two concepts in one question.
- Never write a screener that takes more than 3 minutes or runs past 8 questions.
- Never ship a screener without the disqualification check for competitors, employees and recent participants.
- Never recruit exactly the number of sessions you need; plan for no-shows.
- Never over-screen: criteria that are too strict are as bad as criteria that are too loose.

## Not covered

- Planning the interviews the screener recruits for: use [`/interview-plan`](https://k8mak.com/skills/interview-plan/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Planning a usability test: use [`/usability-test-plan`](../usability-test-plan/SKILL.md).
- Planning a diary study: use [`/diary-study-plan`](../diary-study-plan/SKILL.md).
- Designing a research survey (not a screener): use [`/survey-design`](../survey-design/SKILL.md).
- Defining who the target user is: use [`/persona-create`](https://k8mak.com/skills/persona-create/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
