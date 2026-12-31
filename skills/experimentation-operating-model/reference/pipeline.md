# Experiment pipeline template

```
## Experiment Pipeline

### Stage 1: Hypothesis generation
**Input:** Product insight, user research finding, metric anomaly, or strategic bet
**Output:** Structured hypothesis (if/by/will/because)
**Owner:** {{role -- typically PM or product team}}
**Quality gate:** Hypothesis has a named assumption, measurable outcome, and defined mechanism

### Stage 2: Prioritization
**Method:** {{ICE/PIE scoring, strategic alignment, or portfolio approach}}
**Cadence:** {{weekly / biweekly / quarterly}}
**Owner:** {{role -- PM, experiment lead, or cross-team review}}
**Quality gate:** Experiment is worth the traffic and time investment

### Stage 3: Design
**Output:** Experiment plan with variants, sample size, duration, success criteria, guardrails
**Owner:** {{role -- PM + data scientist or experiment lead}}
**Review:** {{peer review / CoE review / none}}
**Quality gate:** Statistical plan is sound. Guardrails defined. No interference with running experiments.

### Stage 4: Implementation
**Output:** Feature flags configured. Variants built. Instrumentation verified.
**Owner:** {{role -- engineering}}
**Quality gate:** A/A validation or burn-in period confirms instrumentation works

### Stage 5: Running
**Duration:** {{determined by sample size calculation}}
**Monitoring:** {{who watches guardrails and data quality during the test}}
**Rules:** No peeking. No early stopping unless guardrail violation. No changing the experiment mid-flight.

### Stage 6: Analysis
**Output:** Results document with effect sizes, confidence intervals, guardrail checks, segment analysis
**Owner:** {{role -- data scientist, analyst, or experiment lead}}
**Quality gate:** Results reviewed before decision. No p-hacking. Segments checked for Simpson's paradox.

### Stage 7: Decision
**Framework:** Ship / Iterate / Kill (per /ab-test-planner decision framework)
**Authority:** {{who makes the call}}
**Documentation:** Decision, rationale, and learnings captured in experiment repository

### Stage 8: Learning capture
**Output:** What did we learn? What changes about our beliefs? What's the next experiment?
**Repository:** {{where experiment learnings live -- Notion, Confluence, internal wiki}}
**Sharing:** {{how learnings reach other teams -- experiment review, digest, knowledge base}}
```
