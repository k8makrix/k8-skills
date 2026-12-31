# Team structure options and selection guidance

```
## Experimentation Team Structure Options

### Option A: Centralized

A dedicated experimentation team runs all experiments for the organization.

| Aspect | How it works |
|--------|-------------|
| **Who runs experiments** | Central team of experiment specialists (data scientists, experiment PMs, analysts) |
| **Product teams' role** | Submit experiment requests. Provide domain context. Implement variants. |
| **Pros** | Consistent methodology. Statistical rigor. Shared learnings. Efficient use of specialized talent. |
| **Cons** | Bottleneck risk. Central team can't have deep domain knowledge of every product. Slower turnaround. |
| **Best when** | Organization is at Crawl/Walk maturity. Experimentation expertise is scarce. Methodology consistency is critical (regulated industries). |

### Option B: Decentralized

Each product team runs its own experiments independently.

| Aspect | How it works |
|--------|-------------|
| **Who runs experiments** | PMs and engineers within each product team |
| **Central team's role** | None, or minimal tooling support |
| **Pros** | Fast. Teams own their outcomes. Deep domain knowledge informs experiment design. |
| **Cons** | Inconsistent methodology. Duplicated effort. Statistical mistakes (peeking, underpowered tests). No cross-team learning. |
| **Best when** | Organization is at Run/Fly maturity. Teams have strong data literacy. Experiment velocity matters more than methodology consistency. |

### Option C: Center of Excellence (CoE)

A small central team sets standards, provides tools, and coaches -- but product teams run their own experiments.

| Aspect | How it works |
|--------|-------------|
| **Who runs experiments** | Product teams, with coaching and tooling from the CoE |
| **CoE team's role** | Maintain experiment platform. Define methodology standards. Review experiment designs. Train teams. Manage cross-team interference. |
| **Pros** | Balances rigor with speed. Scales experiment capacity. Builds distributed capability. Cross-team learning. |
| **Cons** | Requires investment in the CoE. Can devolve into bureaucracy if the CoE becomes a gate instead of a coach. |
| **Best when** | Organization is at Walk/Run maturity. Multiple product teams need to experiment independently. Investment in experimentation capability is funded. |
```

**Selection guidance:**

| If the maturity assessment shows... | Start with... | Evolve toward... |
|-------------------------------------|--------------|------------------|
| Crawl (scores 1-2) | Centralized -- one team builds the muscle for the whole org | CoE once 2-3 teams have experiment experience |
| Walk (scores 2-3) | CoE -- set standards while product teams build capability | Decentralized once teams can self-serve |
| Run (scores 3-4) | CoE or Decentralized -- depends on consistency needs | Decentralized with platform support |
| Fly (scores 4-5) | Decentralized with centralized platform | Already there -- optimize and share externally |
