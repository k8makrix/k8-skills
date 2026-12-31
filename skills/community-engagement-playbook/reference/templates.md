# Community engagement playbook: section templates

## Step 1: Platform selection

Recommend the right platform based on the community goal, audience, and capacity.

```
### Platform Selection

**Recommended platform:** {{platform name}}
**Rationale:** {{why this platform fits the goal, audience, and capacity}}

**Platform comparison (evaluated):**
| Criteria | Slack | Discord | Circle | Facebook Groups | Forum (Discourse) |
|----------|-------|---------|--------|----------------|-------------------|
| Audience fit | {{fit}} | {{fit}} | {{fit}} | {{fit}} | {{fit}} |
| Async vs real-time | {{balance}} | {{balance}} | {{balance}} | {{balance}} | {{balance}} |
| Discoverability | {{low/med/high}} | {{level}} | {{level}} | {{level}} | {{level}} |
| Moderation tools | {{quality}} | {{quality}} | {{quality}} | {{quality}} | {{quality}} |
| Cost at scale | {{cost}} | {{cost}} | {{cost}} | {{cost}} | {{cost}} |
| Content persistence | {{how long content stays findable}} | {{persistence}} | {{persistence}} | {{persistence}} | {{persistence}} |
| Team capacity match | {{fit for stated capacity}} | {{fit}} | {{fit}} | {{fit}} | {{fit}} |

**Platform setup essentials:**
- Channel/space structure: {{recommended channels and their purposes}}
- Onboarding flow: {{what happens when someone joins}}
- Integrations needed: {{tools to connect, e.g., calendar, bot, analytics}}
```

If the audience skews heavily toward a specific platform (e.g., developers prefer Discord, executives prefer Slack), weight that heavily in the recommendation and note it explicitly.

## Step 2: Member journey mapping

Design the path from stranger to community ambassador.

```
### Member Journey

**Stage 1: Newcomer (Day 1-7)**
- Entry point: {{how they find and join the community}}
- First experience: {{what they see and do in the first 5 minutes}}
- Welcome ritual: {{specific action, e.g., "Auto-welcome DM with 3 starter questions" or "Welcome thread where they introduce themselves"}}
- Quick win: {{what makes them feel valued immediately, e.g., "Get their first question answered within 4 hours"}}
- Success signal: {{observable behavior that says they are engaged, e.g., "Posted an introduction" or "Replied to one thread"}}

**Stage 2: Regular (Week 2-8)**
- Trigger: {{what moves them from newcomer to regular, e.g., "Participated in 3+ discussions"}}
- Engagement hooks: {{what keeps them coming back, e.g., "Weekly discussion thread on a topic they care about"}}
- Value delivery: {{what they get that they cannot get elsewhere}}
- Success signal: {{e.g., "Visits 3+ times per week" or "Initiated a discussion"}}

**Stage 3: Contributor (Month 2-6)**
- Trigger: {{what marks the shift, e.g., "Shared original content or answered someone's question substantively"}}
- Recognition: {{how you acknowledge contributors, e.g., "Shoutout in weekly digest" or "Contributor badge"}}
- Enablement: {{what you give them to contribute more, e.g., "Ability to create discussion threads" or "Invitation to host an AMA"}}
- Success signal: {{e.g., "Creates content or answers questions weekly"}}

**Stage 4: Ambassador (Month 6+)**
- Trigger: {{what earns ambassador status, e.g., "Consistently helps others, brings in new members, co-creates content"}}
- Benefits: {{what ambassadors receive, e.g., "Direct access to leadership, early product access, co-marketing opportunities"}}
- Responsibilities: {{what is expected, e.g., "Welcome 2 newcomers per week, moderate 1 channel, host 1 event per quarter"}}
- Success signal: {{e.g., "Other members tag them as a go-to person"}}

**Journey drop-off risks:**
| Stage | Common Drop-off Reason | Mitigation |
|-------|----------------------|------------|
| Newcomer | No response to first post | {{specific tactic}} |
| Regular | Content gets repetitive | {{specific tactic}} |
| Contributor | Effort feels unrecognized | {{specific tactic}} |
| Ambassador | Burnout | {{specific tactic}} |
```

## Step 3: Engagement rituals

Design recurring activities that create habit and belonging.

```
### Engagement Rituals

**Daily:**
- {{ritual, e.g., "Daily question prompt posted at 9am in #general"}}
- Owner: {{who is responsible}}
- Effort: {{time per day}}

**Weekly:**
- {{ritual, e.g., "Weekly wins thread -- members share one professional win from the week"}}
- {{ritual, e.g., "Expert office hours -- 30-minute live Q&A with a guest or community leader"}}
- Owner: {{who is responsible}}
- Effort: {{time per week}}

**Monthly:**
- {{ritual, e.g., "Monthly AMA with an industry leader"}}
- {{ritual, e.g., "Monthly challenge -- members complete a task and share results"}}
- Owner: {{who is responsible}}
- Effort: {{time per month}}

**Quarterly:**
- {{ritual, e.g., "Quarterly community retrospective -- what is working, what to change"}}
- {{ritual, e.g., "Quarterly member spotlight series"}}
- Owner: {{who is responsible}}
- Effort: {{time per quarter}}

**Total weekly time commitment:** {{hours}} (must fit within stated team capacity of {{TEAM_CAPACITY}})
```

If the total time commitment exceeds stated capacity, flag it: `[REVIEW: ritual calendar requires approximately {{X}} hours/week, which exceeds the stated capacity of {{TEAM_CAPACITY}}. Recommend cutting {{specific rituals}} or increasing capacity.]`

## Step 4: Moderation guidelines

```
### Moderation Guidelines

**Community rules (post these visibly):**
1. {{rule, e.g., "Be direct and respectful. Disagree with ideas, not people."}}
2. {{rule, e.g., "No self-promotion without context. Share your work when it genuinely helps the discussion."}}
3. {{rule, e.g., "Keep it confidential. What is shared in the community stays in the community unless someone gives permission."}}
4. {{rule, e.g., "No recruiting or sales pitches in public channels. Use #opportunities for job posts."}}
5. {{rule}}

**Enforcement ladder:**
1. **Gentle redirect:** DM the member, explain the issue, assume good intent
2. **Formal warning:** DM with clear statement of the rule violated and what happens next
3. **Temporary mute:** 24-48 hour posting restriction with explanation
4. **Removal:** Permanent ban with brief explanation

**Moderation responsibilities:**
- Who moderates: {{roles, e.g., "Community manager + 2 volunteer moderators from ambassador pool"}}
- Response time target: {{e.g., "Flag reviewed within 4 hours during business hours"}}
- Escalation path: {{e.g., "Moderators handle steps 1-2. Community manager handles steps 3-4."}}

**Edge cases to plan for:**
- {{scenario, e.g., "Member who is helpful but occasionally abrasive"}}
- {{scenario, e.g., "Vendor who keeps posting thinly disguised pitches"}}
- {{scenario, e.g., "Heated debate that is productive but uncomfortable"}}
```

## Step 5: Ambassador/champion program

```
### Ambassador Program

**Program name:** {{name, e.g., "Community Champions" or "{{Brand}} Advocates"}}

**Selection criteria:**
- {{criterion, e.g., "Active contributor for 3+ months"}}
- {{criterion, e.g., "Helped at least 5 other members (visible in thread history)"}}
- {{criterion, e.g., "Aligned with community values (no moderation issues)"}}

**Ambassador benefits:**
- {{benefit, e.g., "Monthly 1:1 with community leadership"}}
- {{benefit, e.g., "Early access to new features/content"}}
- {{benefit, e.g., "Co-branded content opportunities"}}
- {{benefit, e.g., "Annual ambassador gathering (virtual or in-person)"}}

**Ambassador responsibilities:**
- {{responsibility, e.g., "Welcome 2+ newcomers per week"}}
- {{responsibility, e.g., "Moderate assigned channel"}}
- {{responsibility, e.g., "Host or co-host 1 event per quarter"}}

**Cohort size:** {{recommended number, e.g., "Start with 3-5, grow to 1 ambassador per 50 active members"}}
**Renewal cycle:** {{e.g., "6-month terms with opt-in renewal"}}
```

## Step 6: Health metrics

```
### Community Health Metrics

**Growth metrics:**
| Metric | Definition | Target | Measurement Frequency |
|--------|-----------|--------|----------------------|
| Total members | All registered members | {{target}} | Monthly |
| Active members | Members who posted or reacted in last 30 days | {{target}} | Monthly |
| DAU/MAU ratio | Daily active / Monthly active | {{target, e.g., ">15% for healthy community"}} | Weekly |
| New member retention | % of new members active 30 days after joining | {{target, e.g., ">40%"}} | Monthly |

**Engagement metrics:**
| Metric | Definition | Target | Measurement Frequency |
|--------|-----------|--------|----------------------|
| Posts per active member | Average posts per active member per month | {{target}} | Monthly |
| Response time | Median time to first reply on a question | {{target, e.g., "<4 hours during business hours"}} | Weekly |
| Content creation ratio | % of members who create (not just consume) content | {{target, e.g., ">10% for a healthy community"}} | Monthly |
| Thread depth | Average replies per discussion thread | {{target}} | Monthly |

**Value metrics:**
| Metric | Definition | Target | Measurement Frequency |
|--------|-----------|--------|----------------------|
| NPS or satisfaction | Member satisfaction survey score | {{target}} | Quarterly |
| Referral rate | % of new members who joined via existing member referral | {{target}} | Monthly |
| Business impact | {{specific to goal, e.g., "support tickets deflected" or "leads sourced from community"}} | {{target}} | Monthly |

**Health dashboard cadence:**
- Weekly: DAU/MAU, response time, posting volume
- Monthly: Growth, retention, content creation ratio, active member count
- Quarterly: NPS survey, ambassador program review, ritual effectiveness review
```
