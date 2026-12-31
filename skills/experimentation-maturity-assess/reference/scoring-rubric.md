# Dimension scoring: template and rubric

```
## Experimentation Maturity Assessment -- {{team/org}}, {{date}}

### Dimension scores

| Dimension | Score (1-5) | Evidence | Key gap |
|-----------|-------------|----------|---------|
| Hypothesis discipline | (n) | (Does the team write hypotheses before testing? Are they structured -- if/by/will/because? Do they define success criteria upfront?) | (Specific gap) |
| Technical infrastructure | (n) | (Feature flags, experiment platform, event tracking, statistical analysis tools. Can the team run an experiment without engineering heroics?) | (Specific gap) |
| Team structure & roles | (n) | (Who owns experimentation? Is there a centralized platform team, embedded experiment leads, or a center of excellence? Or does nobody own it?) | (Specific gap) |
| Metric maturity | (n) | (Does the team have an OEC? Guardrail metrics? Do they understand statistical significance, or do they peek at results and call it?) | (Specific gap) |
| Experiment velocity & reach | (n) | (How many experiments run per quarter? What % of features go through experimentation? Is the flywheel spinning or stalled?) | (Specific gap) |
| Organizational buy-in | (n) | (Do leaders ask "what did the experiment show?" Do teams feel safe killing features based on data? Is experimentation funded and resourced?) | (Specific gap) |

### Overall maturity level: {{Crawl / Walk / Run / Fly}}
```

**Scoring rubric:**

| Score | Hypothesis discipline | Technical infrastructure | Team structure | Metric maturity | Velocity & reach | Organizational buy-in |
|-------|----------------------|------------------------|----------------|-----------------|------------------|----------------------|
| **1 -- Ad hoc** | No hypotheses. "Let's try it and see." | No experiment tooling. Feature flags are deploy toggles, not experiment tools. | Nobody owns experimentation. Individual PMs occasionally try something. | No OEC. Success is defined after looking at results. | 0-1 experiments per quarter, if any. | Leadership doesn't ask about experiments. Shipping = success. |
| **2 -- Emerging** | Some teams write hypotheses, but they're vague ("users will like it"). No upfront success criteria. | Basic feature flags exist. Analytics in place but not configured for experiment analysis. | One champion runs experiments on the side. No dedicated time or role. | Team tracks metrics but doesn't connect them to experiments. Significance is a foreign concept. | 1-3 experiments per quarter. Mostly manual, high-effort. | Some leaders are curious. Experimentation is tolerated but not expected. |
| **3 -- Established** | Structured hypotheses (if/then/because) for most experiments. Success criteria defined before launch. | Experiment platform in place (Optimizely, LaunchDarkly, Statsig, or equivalent). Basic statistical analysis possible. | Experiment responsibilities are assigned. PMs or a small team own the experiment pipeline. | OEC defined for key products. Guardrail metrics exist. Team waits for significance before deciding. | 3-8 experiments per quarter. Experiment pipeline has a cadence. | Leadership reviews experiment results. "What did we learn?" is a regular question. |
| **4 -- Advanced** | Hypotheses include causal mechanism (if/by/will/because). Multiple experiment types used (A/B, holdout, switchback). Pre-registration of hypotheses. | Self-serve experimentation. Automated sample size calculation, significance testing, and alerting. Data quality monitoring in place. | Center of excellence or embedded experiment leads. Experiment review cadence exists. Knowledge sharing across teams. | Metric lifecycle managed (OEC, guardrail, diagnostic, data quality). Effect sizes and confidence intervals reported, not just p-values. | 8-20+ experiments per quarter. Most features go through experimentation. Low marginal cost per experiment. | Experimentation is a funded capability. Features are killed when data says so. Experiment velocity is a leadership metric. |
| **5 -- Leading** | Organization innovates on experiment methodology. Publishes or teaches experimentation practices. Bayesian and sequential methods in regular use. | Platform team maintains custom experimentation infrastructure. Automated guardrail monitoring, interference detection, and long-term holdouts. | Decentralized experimentation with centralized platform and standards. Every product team runs experiments independently. | Organization has evolved metrics through full lifecycle. Periodic OEC review. Experiment results feed strategic planning. | 20+ experiments per quarter. Experimentation flywheel is self-sustaining -- lower cost drives higher volume drives better decisions. | Experimentation is part of the organization's identity. External recognition. Experimentation informs strategy, not just tactics. |
