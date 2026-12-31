# DX dimension signals

#### 2a. Local development environment

| Signal | What to check | Red flag |
|--------|--------------|----------|
| Setup time | How long for a new engineer to go from clone to running app? | > 1 day |
| Reliability | Does the local env break frequently? Do engineers waste time fixing it? | Weekly "it works on my machine" issues |
| Parity | Does local env match staging/prod? | Significant drift causing surprises at deploy |
| Documentation | Is setup documented and current? | Engineers rely on asking teammates |

#### 2b. CI/CD and deployment

| Signal | What to check | Red flag |
|--------|--------------|----------|
| Build time | End-to-end CI pipeline duration | > 15 minutes |
| Flaky tests | Percentage of test runs that fail then pass on retry | > 2% |
| Deploy frequency | How often the team deploys to production | < 1/week for an active team |
| Deploy confidence | Do engineers deploy without anxiety? | Deploys require "deploy captain" or are batched weekly |
| Rollback ease | Can a bad deploy be reverted quickly? | Manual rollback or no rollback at all |

#### 2c. Code review and collaboration

| Signal | What to check | Red flag |
|--------|--------------|----------|
| Time to first review | Median time from PR open to first review | > 24 hours |
| PR cycle time | Median time from PR open to merge | > 2 business days |
| Review bottleneck | Do PRs wait for specific people? | > 30% of PRs blocked on one person |
| Review quality | Are reviews substantive or rubber-stamps? | Mostly "LGTM" with no comments |
| Pairing culture | Does the team pair or mob? | Knowledge stuck in silos |

#### 2d. Knowledge access and onboarding

| Signal | What to check | Red flag |
|--------|--------------|----------|
| Onboarding time | How long until a new engineer ships their first meaningful PR? | > 4 weeks |
| Documentation | Are architecture decisions, runbooks, and domain context documented? | "Ask Sarah, she knows" |
| Bus factor | Are there critical systems only one person understands? | Bus factor = 1 for any production system |
| Search and discovery | Can engineers find answers without asking someone? | Tribal knowledge dominates |

#### 2e. On-call and operational burden

| Signal | What to check | Red flag |
|--------|--------------|----------|
| On-call rotation | Is on-call distributed fairly? | Same 2-3 people always on-call |
| Alert noise | Signal-to-noise ratio of production alerts | > 50% alerts are non-actionable |
| Incident frequency | How often does the team get paged? | > 2 incidents/week requiring human response |
| Toil | Time spent on repetitive operational work | > 20% of engineering time on toil |

#### 2f. Cognitive load and flow

| Signal | What to check | Red flag |
|--------|--------------|----------|
| Context switching | How often are engineers interrupted by meetings, Slack, or incidents? | > 3 context switches per focused work block |
| Meeting load | Percentage of the week in meetings | > 30% for individual contributors |
| Scope of ownership | How many systems does each engineer own? | Ownership so broad that nothing gets deep attention |
| Decision autonomy | Can engineers make technical decisions without escalation? | Every decision requires manager or architect approval |
