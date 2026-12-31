# Illustration: /change-readiness-assessment on an invented case

This is not from real work. The company, the people and every detail below are invented to show the full output of [`/change-readiness-assessment`](../SKILL.md). The scores illustrate the method; they are not findings about any real organization.

## Inputs given

- **Organization:** a mid-size logistics software company, about 400 people, 9 product teams. It has delivered through fixed-scope projects with a central project office for 11 years.
- **Change:** move the 9 product teams from project-based delivery (scope and date set by the project office) to outcome-based teams, each with a dedicated product manager and a quarterly outcome it owns.
- **Sponsor:** the chief product officer, 8 months in the role. Has the CEO's backing and budget for 4 product manager hires. Does not control the project office, which reports to the chief operating officer.
- **Timeline:** leadership expects all 9 teams to be "running the new way" in 2 quarters.
- **Previous attempts:** an agile rollout 3 years ago. Teams were trained, the project office kept setting scope and dates, and the old way returned within a year.
- **Known resistance:** delivery managers are openly asking what their job becomes. Two senior engineers say "we did this already". Sales leaders want to keep quoting dates to customers.
- **Available data:** last year's engagement survey (free-text comments only) and retro notes from 4 of the 9 teams.

---

# Change Readiness Assessment: mid-size logistics software company (invented)
## Change: 9 product teams move from project-based delivery to outcome-based teams
**Date:** 2026-12-25
**Assessor:** illustration, no real assessor

## Executive Summary

The organization is not ready to move all 9 teams in 2 quarters. It scores 13 of 25, in the "significant risk" band, and two blockers would sink the change however well it is run: the project office still owns scope and dates, and delivery managers have been given no future role. Redesign the rollout to start with 2 volunteer teams, and settle those two questions before anything is announced company-wide.

## Readiness Dimensions

| Dimension | Score (1-5) | Evidence | Risk level |
|-----------|-------------|----------|------------|
| Leadership alignment | 3 | The CEO and chief product officer agree on the goal. The chief operating officer has not agreed that the project office stops setting scope and dates. Sales leadership has not been asked. | Medium |
| Middle management capacity | 2 | Delivery managers run the day-to-day and are the group with most to lose. Their future role is undefined. Retro notes from 2 teams mention managers "waiting to see". | High |
| Team capability | 3 | Engineers and designers work in sprints already. Only 3 of 9 teams have a product manager; 4 hires are funded, which leaves 2 teams without one. Few people have run discovery or set an outcome metric. | Medium |
| Cultural compatibility | 2 | For 11 years success has meant "on time, on scope". Survey comments describe teams as "order takers". Outcome ownership asks for the opposite habit. | High |
| Infrastructure readiness | 3 | Product analytics exists but covers 5 of 9 product areas. Budgeting is per project, annually. Both are fixable, but not for all teams inside 2 quarters. `[REVIEW: need more data on the budgeting cycle dates]` | Medium |

## Resistance Map

| Pattern | Where observed | Severity | Root cause |
|---------|---------------|----------|------------|
| **Rational skepticism** -- "Show me evidence this works" | Senior engineers on 2 teams | Med | The agile rollout 3 years ago changed the ceremonies and nothing else |
| **Loss aversion** -- "I'll lose status/autonomy/expertise" | Delivery managers; the project office | High | Their authority comes from owning scope and dates, which is exactly what moves to the teams |
| **Change fatigue** -- "Not another initiative" | Engineers and designers across teams | Med | One failed rollout, plus a tooling migration last year |
| **Capacity overload** -- "I can't do my job AND learn a new way" | The 3 existing product managers | Med | Each already covers more than one team |
| **Trust deficit** -- "Leadership doesn't follow through" | Teams that lived through the last rollout | Med | Leadership let the project office override teams last time |
| **Identity threat** -- "This changes who I am professionally" | Delivery managers | High | "I deliver projects on time" is the professional identity; the new model has no project to deliver |
| **Silent compliance** -- "I'll nod along and do nothing" | Predicted in sales and account management | Med | They were not consulted and will keep quoting dates to customers |

**Detail for each Medium or High pattern**

- **Rational skepticism.** Who: senior engineers on 2 teams. Why: they watched the last change fail and are right to ask what is different. Signal it is getting worse: they stop attending working sessions, or say "we'll wait it out" in retros.
- **Loss aversion.** Who: delivery managers and the project office lead. Why: the change removes their decision rights and nobody has said what replaces them. Signal: decisions about scope get escalated back to the project office; delivery managers start interviewing elsewhere.
- **Change fatigue.** Who: engineers and designers. Why: two large changes in 3 years, one abandoned. Signal: attendance at change sessions falls; jokes about "this year's model".
- **Capacity overload.** Who: the 3 product managers. Why: they are the only people who can model the new role, and they are already stretched. Signal: discovery work is the first thing dropped each sprint.
- **Trust deficit.** Who: long-tenured team members. Why: last time leadership did not back the teams when it counted. Signal: teams ask for decisions in writing; nobody volunteers to go first.
- **Identity threat.** Who: delivery managers. Why: their expertise is real and the new model does not name a use for it. Signal: "that's not my job" in planning; pushing for the old status reports to continue.
- **Silent compliance.** Who: sales and account managers (predicted, not yet observed). Why: their commitments to customers are built on dates. Signal: contracts keep naming delivery dates for specific features after the change starts.

## Overall Readiness Score

**Composite score:** 3 + 2 + 3 + 2 + 3 = 13 / 25

| Range | Assessment | Recommendation |
|-------|-----------|----------------|
| 20-25 | Ready to proceed | Launch with standard change management |
| 15-19 | Proceed with targeted investment | Address the lowest-scoring dimensions before or during launch |
| 10-14 | Significant risk | Invest in readiness before launching; rushing will create failure that poisons future attempts |
| 5-9 | Not ready | The change will fail in its current form; redesign the approach or address foundational blockers first |

**This organization scores: 13 -- Significant risk**

## Critical Blockers

**Blocker 1: The project office still owns scope and dates**
- What: the project office, under the chief operating officer, sets scope and delivery dates for every team. The sponsor does not control it.
- Why it's fatal: a team cannot own an outcome while someone else decides what it builds and by when. This is what undid the agile rollout 3 years ago.
- Evidence: the reporting line; the history of the last attempt; no agreement yet between the two executives.
- Addressable? Yes with investment: it needs an explicit agreement between the chief product officer and chief operating officer, at least for the pilot teams.

**Blocker 2: Delivery managers have no defined future**
- What: the group that runs daily delivery has been told the model is changing and not told what their role becomes.
- Why it's fatal: they can slow every decision without ever refusing one, and teams will follow the managers they know.
- Evidence: delivery managers are asking the question openly; "waiting to see" in retro notes.
- Addressable? Yes but timeline risk: designing the role with them takes weeks, and it has to happen before the pilot starts.

**Blocker 3: Sales still sells dates**
- What: customer contracts and renewals promise specific features by specific dates.
- Why it's fatal: every such promise turns an outcome team back into a project team.
- Evidence: sales leaders say they want to keep quoting dates. `[REVIEW: need more data on how many current contracts carry dated commitments]`
- Addressable? Yes with investment: agree what sales can promise for pilot-team products, and honour existing commitments.

## Recommended Path

**Redesign.** The score is 13 (the 10-14 band) and blocker 1 needs the rollout itself to change, not only more preparation. Moving all 9 teams in 2 quarters repeats the last attempt. Change the scope and the sequence: 2 volunteer teams first, with the decision rights and the delivery manager role settled for those teams, then expand on evidence.

**Next steps this week**
1. The sponsor meets the chief operating officer to agree that the project office does not set scope or dates for the 2 pilot teams.
2. Ask for volunteer teams. Do not assign them.
3. Invite 3 delivery managers to help design what their role becomes in a pilot team.
4. Ask sales leadership which current contracts carry dated feature commitments.

**Who needs to be in the room for the readiness conversation:** the chief product officer, the chief operating officer, the project office lead, one delivery manager, one product manager and the head of sales.

**What to tell the sponsor:** "You have the mandate and the budget, and you do not yet have the conditions. If we launch all 9 teams now, the project office keeps deciding scope, delivery managers wait it out, and in a year we are where the last rollout ended, with less trust. Start with 2 teams that want it, settle who decides what for those teams, and let the result make the case for the other 7."

## Risks to This Assessment

| Assumption | If wrong, then... |
|-----------|-------------------|
| The chief operating officer has not agreed to change the project office's role | If agreement already exists, leadership alignment rises to 4, the score to 14, and blocker 1 becomes a communication task |
| Retro notes from 4 teams represent all 9 | If the other 5 teams are more positive, more than 2 pilot teams may be possible |
| Sales resistance is predicted, not observed | If sales is already willing to sell outcomes, blocker 3 drops off the list |
| Delivery managers' concern is role loss, not disagreement with the model | If they disagree with the model itself, co-designing the role will not be enough and the diagnosis needs another look |
