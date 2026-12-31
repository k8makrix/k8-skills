# Survey templates

## Objectives and structure (Step 2)

```
## Survey Design -- (Topic, date)

### Objectives
1. (Primary objective -- the most important thing to measure)
2. (Secondary objective)
3. (Tertiary objective -- nice-to-have)

### Survey structure
- **Estimated completion time:** (Rule of thumb: target 3-5 minutes. Maximum 7 minutes.)
- **Total questions:** (Target 8-15. Maximum 20.)
- **Section flow:**
  1. Screening / demographics (2-3 questions)
  2. Core research questions (5-8 questions)
  3. Open-ended follow-up (1-2 questions)
  4. Closing / optional contact info (1 question)
```

## Survey questions (Step 3)

```
### Survey questions

**Section 1: Context (2-3 questions)**

Q1: (Role/segment qualifier)
- Type: Multiple choice
- Options: (List options)
- Purpose: Segmentation

Q2: (Usage frequency or experience level)
- Type: Multiple choice / Scale
- Options: (List options)
- Purpose: Context for interpreting later answers

---

**Section 2: Core questions (5-8 questions)**

Q3: (Satisfaction or attitude question)
- Type: Likert scale (1-5)
- Scale: 1 = Strongly disagree ... 5 = Strongly agree
- Statement: "(Clear, single-concept statement -- e.g., 'I can find what I need in the product quickly')"
- Purpose: (What this measures)

Q4: (Importance/priority ranking)
- Type: Rank order or MaxDiff
- Items: (List 4-6 items to rank)
- Purpose: (What this measures)

Q5: (Behavior frequency, asked as a count over a recent, named period)
- Type: Multiple choice
- Question: "In the last 7 days, how many times did you (behavior)?"
- Options: 0 / 1 / 2-3 / 4 or more (start at 0, no gaps, no overlaps, cover the largest answer)
- Purpose: (What this measures)

Q6: (Feature preference or satisfaction)
- Type: Matrix / Rating scale
- Items: (List items being rated)
- Scale: (1-5 or similar)
- Purpose: (What this measures)

---

**Section 3: Open-ended (1-2 questions)**

Q_open1: "What is the single biggest improvement we could make to [product/feature]?"
- Type: Free text
- Purpose: Surface themes not covered by closed questions. Provides quotes for readouts.

Q_open2: (Optional) "Is there anything else you'd like to share?"
- Type: Free text
- Purpose: Catch-all for unexpected insights.

---

**Section 4: Closing**

Q_close: "Would you be willing to participate in a follow-up interview? (15-20 minutes, [incentive])"
- Type: Yes/No + optional email field
- Purpose: Recruiting for qualitative follow-up
```

## Bias check (Step 4)

```
### Bias check

| # | Question | Check | Pass? |
|---|---|---|---|
| Q3 | (Question text) | Single concept? (Not double-barreled) | Y/N |
| Q3 | | Neutral framing? (Not leading) | Y/N |
| Q3 | | Balanced scale? (Equal positive/negative options) | Y/N |
| Q3 | | Exhaustive options? (Respondent can always find their answer) | Y/N |
| Q3 | | Mutually exclusive? (Options don't overlap) | Y/N |
| Q4 | (Question text) | Same checks | |
```

## Distribution and sample plan (Step 5)

```
### Distribution plan

| Item | Detail |
|---|---|
| Channel | (In-product, email, panel, social) |
| Target sample size | (See calculator below) |
| Expected response rate | (Use your own past rate if you have one. Published 2025 benchmarks: in-product about 8-28% by placement; email up to about 49% on opted-in lists and far lower on cold lists; panel 61-90% per survey. Sources below.) |
| Invitations needed | (Sample size / response rate) |
| Timeline | (Launch date, reminder schedule, close date) |
| Incentive | (If any) |

### Sample size guidance
- For directional insights (not statistically rigorous): 50-100 responses, as a rule of thumb
- For segment comparisons (comparing 2-3 groups): 100-200 per segment, as a rule of thumb
- For statistical significance at 95% confidence, ±5% margin: ~385 responses (Cochran's formula for a large population; see [Qualtrics, "Determining Sample Size"](https://www.mohawkcollege.ca/sites/default/files/Institutional%20Research/Qualtrics-Determining-Sample-Size.pdf))
- Response-rate sources, all vendor or panel data: in-product, [Survicate 2025](https://survicate.com/reports/survey-response-rate-benchmarks/) (median 7.64% web widget, 18.69% mobile app) and [Refiner 2025](https://refiner.io/blog/in-app-survey-response-rates/) (average 27.52%); email, [SurveyMonkey 2025](https://www.surveymonkey.com/learn/survey-best-practices/survey-response-rate-benchmarks/) (average 49.17% on its platform); panel, [Pew Research Center 2023](https://www.pewresearch.org/methods/2023/09/07/benchmarking-methodology/) (61%, 71% and 90% across three probability panels)
- For NPS benchmarking: size the sample from the smallest difference from the benchmark you need to detect; smaller differences need more responses

### Reminder schedule
- Day 0: Initial invitation
- Day 3: First reminder (to non-responders)
- Day 7: Final reminder
- Day 10: Close survey
```

## Analysis plan (Step 6)

```
### Analysis plan

| Question | Analysis method | What you're looking for |
|---|---|---|
| Q3 (Likert) | Mean + distribution | Central tendency and spread. Look for bimodal distributions (two camps). |
| Q4 (Ranking) | Frequency of top-3 placement | Which items consistently rank highest? |
| Q5 (Frequency) | Cross-tab by segment (Q1) | Does behavior differ by role/segment? |
| Q6 (Matrix) | Mean per item + segment comparison | Which items rate highest/lowest? Where do segments diverge? |
| Q_open1 | Thematic coding (manual or AI-assisted) | Group responses into themes. Count theme frequency. Pull representative quotes. |

### Reporting
- State who was invited, how many answered and who could not have answered (for example, people who left before the survey went out). Put this beside the results, not in an appendix.
- Use `/research-synthesize` for full synthesis of survey results
- Use `/research-readout` for stakeholder presentation of findings
```
