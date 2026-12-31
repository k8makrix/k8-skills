# Failure modes catalog

| Hypothesis | What to look for |
|---|---|
| **Scope creep** | Stories growing during iteration, acceptance criteria expanding mid-build, "just one more thing" pattern |
| **Story readiness** | Stories entering iteration without clear acceptance criteria, designs, or unresolved questions |
| **Estimation accuracy** | Consistently under-estimating story size, no estimation happening at all |
| **External blockers** | Waiting on client decisions, environment access, third-party APIs |
| **Team misalignment** | PM, design, and engineering working toward different goals |
| **Stakeholder absence** | No feedback loop, decisions delayed, surprise rejections in demo |
| **Technical debt** | Increasing time spent on bugs, slow CI/CD, fragile infrastructure |
| **CI/CD friction** | Build times > 15 min, flaky tests blocking merges, manual deploy steps, no rollback automation, environment drift between staging and prod |
| **Architecture bottleneck** | One service in every critical path, database is the scaling constraint, monolith coupling prevents independent deploys, shared libraries force coordinated releases |
| **Knowledge concentration** | One person owns a critical system (bus factor = 1), PRs wait for specific reviewers, on-call rotation is unbalanced, new team members ramp slowly |
| **Pairing issues** | Knowledge silos, unbalanced pairs, no pair rotation |
| **Meeting overload** | More time in meetings than building, ceremony fatigue |
| **AI output quality** | AI-generated work shipping without review, quality regressions |
