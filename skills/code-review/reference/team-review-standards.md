# Team code review standards template

The 1-business-day turnaround follows [Google's code review guide](https://google.github.io/eng-practices/review/reviewer/speed.html). The 4-hour targets and the line-count bands are rules of thumb: adjust them to your team. Google's [small CLs guide](https://google.github.io/eng-practices/review/developer/small-cls.html) treats 100 lines as usually reasonable and 1,000 as usually too large.

```
## Code Review Standards -- {{team name}}

### Review SLOs
| Change type | Target turnaround | Escalation if missed |
|------------|------------------|---------------------|
| Bug fix (< 50 lines) | 4 business hours | Author pings reviewer directly |
| Feature (50-300 lines) | 1 business day | Raise in standup |
| Large change (300+ lines) | 2 business days | Split the PR or schedule synchronous review |
| Security-sensitive | 4 business hours | Ping security champion + lead |

### Review depth by change type
| Change type | Expected depth | Focus areas |
|------------|---------------|-------------|
| Bug fix | Targeted -- verify the fix, check for regression risk | Root cause addressed (not just symptom), test coverage for the bug |
| New feature | Thorough -- full review of all dimensions | AC alignment, test coverage, error handling, security |
| Refactor | Structure-focused -- verify behavior preservation | Tests still pass, no behavior changes, improved readability |
| Dependency update | Risk-focused -- check for breaking changes | Changelog review, breaking API changes, security advisories |
| Config/infra change | Impact-focused -- blast radius assessment | What environments affected, rollback path, monitoring |

### Reviewer assignment
- **Round-robin** for general changes -- spread knowledge, avoid bottlenecks
- **Domain expert** for security, performance, or architecture changes
- **Two reviewers** for changes touching shared libraries, APIs, or data models
- **Pair review** (synchronous) for changes > 500 lines or cross-cutting concerns

### Review health metrics
Track quarterly:
- **Review cycle time:** Median time from PR opened to approved (target: < 1 business day)
- **Review thoroughness:** % of PRs with at least one substantive comment (not just "LGTM")
- **Knowledge distribution:** Number of unique reviewers per codebase area (avoid single-reviewer silos)
- **PR size distribution:** Track % of PRs > 300 lines (goal: shrink over time)
```
