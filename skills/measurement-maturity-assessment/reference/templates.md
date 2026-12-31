# /measurement-maturity-assessment templates

## Step 2: Dimension scores and scoring rubric

```
## Measurement Maturity Assessment -- {{team/org}}, {{date}}

### Dimension scores

| Dimension | Score (1-5) | Evidence | Key gap |
|-----------|-------------|----------|---------|
| Data literacy | (n) | (How well does the team interpret data? Can they distinguish correlation from causation? Do they ask "what does this metric actually measure?") | (Specific gap) |
| Tooling & infrastructure | (n) | (What analytics tools exist? Are they configured correctly? Can the team self-serve queries, or do they depend on engineering?) | (Specific gap) |
| Practice & habit | (n) | (Do metrics appear in standups, retros, planning? Are decisions documented with data rationale? Is there a review cadence?) | (Specific gap) |
| Culture & trust | (n) | (Does the team trust the numbers? Do leaders ask for data before deciding? Is "I don't know, let's measure it" a normal response?) | (Specific gap) |

### Overall maturity level: {{level}}
```

**Scoring rubric:**

| Score | Data literacy | Tooling | Practice | Culture |
|-------|-------------|---------|----------|---------|
| **1 -- Ad hoc** | Team can't name their key metrics | No analytics tool, or tool exists but unused | Decisions are gut-based; no metrics in ceremonies | Data is viewed as engineering's problem |
| **2 -- Aware** | Team knows metrics exist but can't interpret trends | Basic tool in place (GA, Mixpanel) but dashboards are stale or broken | Metrics reviewed occasionally, usually after something breaks | Some leaders ask for data, but it's optional |
| **3 -- Practicing** | Team can read dashboards and spot anomalies; may over-index on vanity metrics | Dashboards exist for key flows; some self-service capability | Metrics in weekly reviews; some decisions cite data | Team trusts the data when it agrees with intuition |
| **4 -- Proficient** | Team distinguishes leading/lagging indicators; understands statistical significance | Self-serve analytics; automated alerts; clear metric definitions | Every major decision has a data section; experiment culture emerging | "What does the data say?" is a default question |
| **5 -- Optimizing** | Team designs experiments; understands causal inference; coaches others | Real-time dashboards; anomaly detection; data quality monitoring | Metrics drive priorities; team runs experiments before shipping; retros include measurement review | Data challenges are welcomed; "we were wrong" is celebrated |

## Step 3: Binding constraint analysis

```
### Binding constraint analysis

**Lowest dimension:** {{dimension}} (score: {{n}})

**Is this the real blocker?**
- If tooling is low but culture is high: the team wants data but can't access it. Fix tooling first.
- If culture is low but tooling is high: the tools exist but nobody uses them. Fix habits and leadership modeling first.
- If literacy is low but practice is high: the team goes through the motions but misinterprets results. Fix education first.
- If practice is low but literacy is high: the team knows how to use data but hasn't built it into their workflow. Fix ceremonies and templates.

**Actual binding constraint:** {{dimension}}
**Why:** (Explanation of what's really blocking measurement maturity)
```

## Step 4: Improvement roadmap

```
## Improvement roadmap

### Crawl (0-30 days) -- Build the foundation
**Focus dimension:** {{lowest scoring}}
**Goal:** {{team}} can answer "what happened last week?" with data.

| Action | Owner | Effort | Expected impact |
|--------|-------|--------|----------------|
| (e.g., Define 3-5 key metrics with precise measurement definitions) | (role) | S | Team has a shared language for what matters |
| (e.g., Set up a single dashboard with those 3-5 metrics) | (role) | M | Team can self-check without asking engineering |
| (e.g., Add a "metrics check" section to weekly team meeting) | (role) | S | Builds the habit of looking at data |
| (e.g., Run a 30-min data literacy session: "How to read our dashboard") | (role) | S | Reduces misinterpretation; builds confidence |

**Crawl exit criteria:** Team reviews the dashboard weekly without prompting. At least one decision in 30 days cites a specific metric.

### Walk (30-90 days) -- Build the muscle
**Focus dimension:** {{second priority}}
**Goal:** {{team}} can answer "why did that happen?" with data.

| Action | Owner | Effort | Expected impact |
|--------|-------|--------|----------------|
| (e.g., Add funnel and cohort views to existing dashboard) | (role) | M | Team can diagnose trends, not just observe them |
| (e.g., Define metric ownership -- who's responsible for each number?) | (role) | S | Prevents "someone else's problem" drift |
| (e.g., Introduce data rationale in PRDs and decision briefs) | (role) | S | Normalizes data-backed decisions in planning |
| (e.g., Run first structured experiment with hypothesis and measurement plan) | (role) | L | Team learns the experiment loop |

**Walk exit criteria:** Team can diagnose a metric change without external help. First experiment completed with documented learnings.

### Run (90-180 days) -- Build the culture
**Focus dimension:** {{remaining dimensions}}
**Goal:** {{team}} can answer "what should we do next?" with data.

| Action | Owner | Effort | Expected impact |
|--------|-------|--------|----------------|
| (e.g., Add data quality monitoring and freshness SLOs) | (role) | M | Trust in data becomes evidence-based |
| (e.g., Create a metric review cadence: weekly operational, monthly strategic) | (role) | S | Different stakeholders get the right depth |
| (e.g., Train team on causal inference basics -- correlation != causation) | (role) | M | Prevents the most common measurement mistakes |
| (e.g., Publish a "measurement playbook" for the team to self-serve) | (role) | L | Scales measurement capability beyond one champion |

**Run exit criteria:** Team runs experiments before shipping features. Data quality is monitored. New team members can self-serve analytics within their first week.
```

## Step 5: Measurement traps

```
### Measurement traps to watch for

- [ ] **Vanity metric addiction:** Team optimizes for impressive-looking numbers that don't drive business outcomes. Fix: link every metric to a decision it informs.
- [ ] **Dashboard graveyard:** Dashboards are built but never revisited. Fix: embed dashboard review into existing ceremonies, don't create new meetings.
- [ ] **Analysis paralysis:** Team collects data but can't decide. Fix: pre-define decision criteria before looking at data.
- [ ] **Metric gaming:** Team optimizes the metric at the expense of the actual goal. Fix: pair every target metric with a guardrail metric.
- [ ] **Tool hoarding:** Team adopts multiple analytics tools without mastering one. Fix: standardize on one tool per use case.
- [ ] **Single-champion dependency:** One person owns all measurement; when they leave, capability evaporates. Fix: pair-programming on analytics; documented definitions.
```
