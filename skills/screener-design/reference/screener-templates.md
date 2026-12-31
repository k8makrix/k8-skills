# Screener templates

## Screener template (Step 2)

```
## Participant Screener -- (Study name, date)

### Target profile
- **Who we want:** (1-2 sentence description of the ideal participant)
- **Sample size:** (Number needed, with any segment quotas)
- **Disqualify:** (Who should not participate)

### Screening questions

**Q1: (Demographic/role qualifier)**
(Multiple choice or short answer)
- (Option A) → Qualifies
- (Option B) → Qualifies
- (Option C) → Disqualify
- (Option D) → Disqualify

**Q2: (Behavior qualifier -- what they actually do)**
(e.g., "How often do you [relevant activity] in a typical week?")
- Never → Disqualify
- 1-2 times → (Qualifies for segment A)
- 3+ times → (Qualifies for segment B)

**Q3: (Experience qualifier)**
(e.g., "How long have you been using [product/tool category]?")
- Less than 1 month → (Qualifies for "new user" segment)
- 1-6 months → (Qualifies for "growing" segment)
- 6+ months → (Qualifies for "experienced" segment)

**Q4: (Context qualifier -- optional)**
(e.g., "What is your team size?" or "What industry do you work in?")

**Q5: (Disqualification check)**
"Do you or does anyone in your household work in [industry/competitor list]?"
- Yes → Disqualify
- No → Continue

**Q6: (Availability)**
"Are you available for a [duration] session between [date range]?"
- Yes → Continue
- No → Waitlist

**Q7: (Consent)**
"This session will be [recorded/observed]. Do you consent to [recording details]?"
- Yes → Continue
- No → Disqualify
```

## Qualification matrix (Step 3)

```
### Qualification matrix

| Question | Qualifies | Disqualifies | Notes |
|---|---|---|---|
| Q1: Role | (Accepted answers) | (Rejected answers) | |
| Q2: Behavior | (Accepted answers) | (Rejected answers) | |
| Q3: Experience | (Accepted answers) | (Rejected answers) | Segment by answer |
| Q4: Context | (Accepted answers) | (Rejected answers) | Optional filter |
| Q5: Conflicts | No conflicts | Any conflict | Hard disqualify |

**Must-qualify:** Q1, Q2, Q5 (all must pass)
**Segment-by:** Q3 (use to fill quotas)
**Nice-to-have:** Q4 (use for tiebreaking if over-recruited)
```

## Recruitment plan (Step 4)

```
### Recruitment plan

| Channel | Expected yield | Timeline | Cost | Best for |
|---|---|---|---|---|
| Customer email list | (e.g., your own past response rate to customer emails; it varies widely by list) | 3-5 days | Free | Existing users |
| Panel service (UserTesting, Respondent, etc.) | (e.g., 1-2 days for common profiles) | 1-3 days | Recruiting fee of about $40-100 per session ([Respondent](https://www.respondent.io/pricing) and [User Interviews](https://www.userinterviews.com/pricing) list prices), plus an incentive of about $80-140 per hour ([User Interviews incentives report, 2022 data](https://www.userinterviews.com/blog/research-incentives-report)) | Specific demographics |
| In-product intercept | (e.g., high volume, low effort per recruit) | Ongoing | Free | Current active users |
| Social media / community | (e.g., variable, harder to screen) | 3-7 days | Free-low | Niche audiences |
| Internal dogfooding | (e.g., immediate availability) | Same day | Free | Quick hallway tests only |

**Recommended approach:** (Primary channel + backup if primary underperforms)
**Over-recruit by:** (Rule of thumb: 20-30% -- e.g., recruit 7 for 5 sessions to account for no-shows. Adjust to your own no-show history.)
```

## Recruitment message (Step 5)

```
### Recruitment message

Subject: (e.g., "Help us improve [product] -- [incentive] for [duration] of your time")

Hi [Name],

We're looking for people who [brief description of target user] to participate in a [duration] [study type]. Your feedback will directly shape how we [what the research informs].

What's involved:
- [Duration] [remote/in-person] session
- [Brief description of what they'll do]
- [Incentive] as a thank-you

Interested? [Link to screener survey] or reply to this email.

(Researcher name)
```
