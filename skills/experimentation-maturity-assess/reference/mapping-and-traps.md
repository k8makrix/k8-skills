# Maturity mapping, binding constraint and traps

## Crawl/Walk/Run/Fly levels (Step 3)

Sources: Fabijan and others, [The Evolution of Continuous Experimentation in Software Product Development](https://doi.org/10.1109/ICSE.2017.76) (2017) for the four levels, and [It Takes a Flywheel to Fly](https://doi.org/10.1109/SEAA53835.2021.00023) (2021) for the flywheel.

Use the dimension scores to place the team on the maturity curve:

| Level | Average score range | Technical focus | Organizational posture | What success looks like |
|-------|-------------------|-----------------|----------------------|------------------------|
| **Crawl** | 1.0-2.0 | Data collection. Get event tracking right. Run a first experiment. | Management support. One champion with dedicated time. | First experiment completed with documented learnings. Team can articulate what they learned. |
| **Walk** | 2.0-3.0 | Standardization. Experiment platform in place. Hypothesis templates adopted. | Few features with experiment integration. Defined experiment review cadence. | Experiment pipeline runs predictably. Results influence roadmap decisions. |
| **Run** | 3.0-4.0 | Comprehensiveness. Multiple experiment types. Automated analysis. Self-serve experimentation. | Most features go through experiments. Embedded experiment capability in product teams. | Experiment velocity is high. Cost per experiment is low. Experiment learnings accumulate. |
| **Fly** | 4.0-5.0 | Consolidation. Platform optimization. Interference management. Long-term measurement. | Every change is an experiment by default. Organization publishes experimentation learnings. | Experimentation flywheel is self-sustaining. Organization is a recognized experimentation leader. |

```
### Maturity mapping

**Current level:** {{Crawl / Walk / Run / Fly}}
**Binding constraint:** {{lowest-scoring dimension}} (score: {{n}})
**Flywheel status:** {{stalled / starting / spinning / self-sustaining}}

The experimentation flywheel works like this:
1. Measure the value of experiments to decision-making quality
2. Increased appreciation leads to investment in experimentation
3. Investment in infrastructure lowers the cost per experiment
4. Lower cost increases experiment volume
5. Higher volume improves decision quality → back to step 1

**Current flywheel state:** {{Where is the flywheel stuck? Which step is broken?}}
```

## Binding constraint analysis (Step 4)

```
### Binding constraint analysis

**Lowest dimension:** {{dimension}} (score: {{n}})

**Is this the real blocker?**
- If infrastructure is low but buy-in is high: the org wants to experiment but can't. Fix tooling first.
- If buy-in is low but infrastructure exists: tools are in place but nobody uses them. Fix leadership modeling and incentives.
- If hypothesis discipline is low but velocity is high: the team runs lots of tests but learns nothing. Fix rigor before scaling.
- If metric maturity is low but discipline is high: good hypotheses but no way to measure outcomes. Fix measurement.
- If team structure is undefined but everything else is moderate: nobody owns the capability. Fix ownership.
- If velocity is low but everything else is moderate: the flywheel hasn't started spinning. Lower the cost of the first experiment.

**Actual binding constraint:** {{dimension}}
**Why:** (Explanation of what's really blocking experimentation maturity)
```

## Experimentation traps (Step 6)

```
### Experimentation traps to watch for

- [ ] **Peeking addiction:** Team checks results daily and stops tests early when they "look good." Fix: pre-commit to sample size. Use sequential testing if you truly can't wait.
- [ ] **HiPPO override:** Leadership overrules experiment results because "I know the customer." Fix: agree upfront that experiment results are binding within defined guardrails.
- [ ] **Tweak testing:** Team only tests safe, incremental changes (button color, copy tweaks). Fix: reserve 20% of experiment capacity for bold hypotheses.
- [ ] **Ship bias:** Team ships the variant even when results are inconclusive ("we already built it"). Fix: define kill criteria upfront. Sunk cost is not a shipping reason.
- [ ] **Metric gaming:** Team optimizes the primary metric at the expense of guardrails. Fix: guardrail violations are automatic kills, no exceptions.
- [ ] **Infrastructure gold-plating:** Team spends months building the perfect experiment platform before running a single test. Fix: run the first experiment manually. Invest in tooling based on proven need.
- [ ] **Single-champion risk:** One person owns all experimentation knowledge. When they leave, the capability evaporates. Fix: pair on experiment design. Rotate experiment ownership.
```
