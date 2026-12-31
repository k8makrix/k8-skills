# Code review output template

## Code Review: (PR title or description)

### Summary
(One sentence: Approve / Approve with suggestions / Request changes)

### Must-fix issues
(Issues that should be resolved before merging)
1. **[file:line]** (issue) -- (why it matters) -- (suggested fix)

### Suggestions
(Improvements that would make the code better but aren't blockers)
1. **[file:line]** (suggestion) -- (rationale)

### Acceptance criteria coverage
| Criterion | Covered? | Notes |
|---|---|---|
| (AC from story) | Yes/No/Partial | (details) |

### Test coverage assessment
- (What's well tested)
- (What's missing)

### Test quality
| Gherkin scenario | Test exists? | Test type | Quality |
|---|---|---|---|
| (AC scenario) | Yes/No | Unit/Integration/E2E | Adequate / Needs improvement / Missing |

### Architecture impact
- (Assessment of coupling, data flow, observability additions)
- (Any concerns about system-level implications of this change)

### What's good
- (Specific things done well -- call out clean patterns, good naming, thorough error handling)
