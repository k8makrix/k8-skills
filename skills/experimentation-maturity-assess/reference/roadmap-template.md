# Improvement roadmap template

```
## Improvement Roadmap

### Crawl (0-30 days) -- Run the first real experiment

**Focus dimension:** {{lowest scoring}}
**Goal:** {{team}} completes one experiment with a structured hypothesis, defined success criteria, and documented learnings.

| Action | Owner | Effort | Expected impact |
|--------|-------|--------|----------------|
| (e.g., Pick one upcoming feature and write an if/by/will/because hypothesis) | (role) | S | Team experiences the hypothesis discipline for the first time |
| (e.g., Set up a basic feature flag tool if none exists -- LaunchDarkly free tier or similar) | (role) | M | Removes the "we can't run experiments" excuse |
| (e.g., Define the OEC for the first experiment and 1-2 guardrail metrics) | (role) | S | Forces upfront thinking about what success means |
| (e.g., Run the experiment, wait for significance, document the result -- ship, iterate, or kill) | (role) | M | Team learns the full experiment loop end-to-end |

**Crawl exit criteria:** First experiment completed. Team can answer: "What did we learn? What would we do differently next time?"

### Walk (30-90 days) -- Build the muscle

**Focus dimension:** {{second priority}}
**Goal:** {{team}} has a repeatable experiment pipeline. Results influence the roadmap.

| Action | Owner | Effort | Expected impact |
|--------|-------|--------|----------------|
| (e.g., Establish an experiment review cadence -- biweekly experiment results review) | (role) | S | Experiments become visible to leadership |
| (e.g., Create a hypothesis backlog and prioritize with ICE/PIE scoring) | (role) | M | Experiments compete on merit, not gut |
| (e.g., Train the team on statistical significance, sample size, and the peeking problem) | (role) | M | Prevents the most common experiment mistakes |
| (e.g., Define experiment ownership -- who designs, who runs, who analyzes?) | (role) | S | Removes ambiguity about roles |

**Walk exit criteria:** 3+ experiments completed. At least one roadmap decision changed based on experiment results.

### Run (90-180 days) -- Scale the capability

**Focus dimension:** {{remaining dimensions}}
**Goal:** {{team}} experiments by default. The flywheel is spinning.

| Action | Owner | Effort | Expected impact |
|--------|-------|--------|----------------|
| (e.g., Invest in self-serve experimentation -- PMs can launch tests without engineering support) | (role) | L | Dramatically lowers cost per experiment |
| (e.g., Introduce advanced experiment types -- holdouts, switchbacks, multi-armed bandits) | (role) | M | Right method for each question |
| (e.g., Implement automated guardrail monitoring and alerting) | (role) | M | Safety net enables more experimentation |
| (e.g., Publish quarterly "experiment learnings" digest to the broader org) | (role) | S | Builds organizational buy-in and knowledge sharing |

**Run exit criteria:** 8+ experiments per quarter. Marginal cost per experiment is low. Experiment learnings influence quarterly planning.
```
