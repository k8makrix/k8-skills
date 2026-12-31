---
name: code-review
description: 'Review a code change and return a verdict, must-fix issues and suggestions tied to file and line, plus acceptance criteria and test coverage. Use when you have a PR, diff or changed files and want a structured review before merging. Triggers: "review this PR", "code review", "review my diff", "is this ready to merge", "review standards for my team".'
status: stable
updated: 2026-12-25
category: Engineering
version: 1.0.0
license: MIT
distribution: public
tags: [code-review, engineering, quality]
---

# /code-review -- Review code changes against team standards [Stable]

Use this when you have code changes (a PR, a diff, or modified files) and want a structured review covering test coverage, naming, error handling, security, and alignment with the story's acceptance criteria. You walk away with a verdict, must-fix issues and suggestions tied to file and line, an acceptance criteria and test coverage read, and what was done well. Engineering leads can also get a team review standard (SLOs, depth by change type, reviewer assignment, health metrics).

> **Related skills:** Hands off to [`/security-review`](https://k8mak.com/skills/security-review/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for the full trust-boundary pass on LLM and agent code.

## You provide

- `{{code_changes}}`: a diff, a PR link, if a GitHub connector is available, file paths, or pasted code. Include both new and modified files.
- `{{acceptance_criteria}}` (optional, strongly recommended): the user story this code implements, used to check the code delivers what was specified.
- `{{test_files}}` (optional): the tests covering these changes, if separate from the diff.
- `{{team_conventions}}` (optional): coding standards, linting rules or conventions to check against. Without them, the review uses general best practices.
- `{{team_name}}` (optional): only for Step 6, the team whose review standards you are writing.

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing.

### Step 2: Run and arbitrate the AI reviewers

The first pass is usually automated now. Several vendors describe a reviewer that reads beyond the diff, runs static analysis and can open its own fix. These are each vendor's description of its own product, not independent tests:

- **GitHub Copilot code review.** GitHub says it [runs on an agentic tool-calling architecture](https://github.blog/changelog/2026-03-05-copilot-code-review-now-runs-on-an-agentic-architecture/) that gathers wider repository context, can [include CodeQL, ESLint and PMD findings](https://github.blog/changelog/2025-11-20-linter-integration-with-copilot-code-review-now-in-public-preview/), and can [pass its suggestions to Copilot cloud agent](https://docs.github.com/en/copilot/concepts/agents/code-review), which opens a pull request with the fixes applied (in public preview).
- **Macroscope.** Its docs say ["Fix It For Me"](https://docs.macroscope.com/fix-it-for-me) creates a branch, commits a fix, opens a pull request, and uses your GitHub Actions results to check the fix and try to address failures.
- **Greptile.** Its docs say it [builds a complete graph of your codebase](https://www.greptile.com/docs/how-greptile-works/graph-based-codebase-context) to see how a change affects other parts of the system.
- **CodeRabbit.** Its docs say reviews [use context from across your repository](https://docs.coderabbit.ai/overview/pull-request-review) and that it [integrates with 50+ third-party linters and security analysis tools](https://docs.coderabbit.ai/tools/), run in sandboxes.

Your job is not to re-run the linter by hand. It is to orchestrate the bots, tune their signal-to-noise, and own the judgment they cannot.

1. **Run the bots first.** Let the automated reviewer post its pass before you read a line. Note which class of issue each tool is good at (Greptile says it builds a graph of the whole codebase, for example; measure each tool's false positives on your own PRs, since published comparisons are vendor-run).
2. **Arbitrate, do not rubber-stamp.** Triage every bot comment into: real and must-fix, real but low-priority, or false positive. Dismiss the noise out loud so the author sees the reasoning, not a wall of unanswered bot threads.
3. **Tune the noise.** If a tool keeps flagging the same non-issue, that is a config or rules-file gap. Note it so the team can suppress that pattern instead of training reviewers to ignore the bot.
4. **Cover the human-judgment layer.** The bots miss intent, scope, architecture fit, and whether the code actually solves the story. That is the rest of this skill. Spend your attention there.

If stacked-PR tooling is in play (Graphite; its [customers page](https://graphite.com/customers) reports Shopify saw a 33% increase in PRs shipped per developer, a vendor figure), review each stack entry as its own small change rather than one giant diff.

### Step 3: Review the changes

Evaluate the code across these dimensions:

#### Acceptance criteria alignment
- Does the code implement what the story specifies?
- Are all acceptance criteria covered, or are some missing from the implementation?
- Does the code do things the story didn't ask for (scope creep)?

#### Test coverage
- Are there tests for the changed code?
- Do tests cover happy path, error paths, and edge cases?
- Are tests testing behavior (not implementation details)?
- Are there missing test cases?
- **Gherkin traceability:** Is there a test for every Gherkin scenario in the story's AC? Any AC without a corresponding test?

#### Code quality
- **Naming**: are variables, functions, and classes named clearly? Can you understand the code without comments?
- **Structure**: is the code organized logically? Are functions doing one thing?
- **Duplication**: is there copy-pasted logic that should be extracted?
- **Complexity**: are there deeply nested conditionals, long functions, or hard-to-follow control flow?

#### Error handling
- Are errors handled, not swallowed?
- Do error messages help with debugging?
- Are edge cases handled (null inputs, empty collections, missing data)?
- Are external calls (APIs, database, file system) wrapped with appropriate error handling?

#### Architecture and system impact
- **Coupling**: does this change introduce tight coupling between modules or services? Could these components change independently?
- **Data flow**: does data flow in the expected direction? Are there new cross-service calls that should be async instead of sync?
- **Observability**: are new code paths instrumented? Are errors logged with sufficient context for debugging in production?
- **Migration safety**: if this changes a database schema or API contract, is it backward compatible? Is there a rollback path?
- **Dependency direction**: do dependencies point in the right direction? (Domain logic should not depend on infrastructure details.)

#### Security
- Input validation: is user input validated before use?
- Injection risks: SQL injection, XSS, command injection?
- Authentication/authorization: are access checks in place?
- Data exposure: are sensitive fields (passwords, tokens, PII) protected?
- Dependency concerns: any new dependencies with known vulnerabilities?
- **LLM and agent code**: if the change touches a prompt, tool-calling agent, or RAG pipeline, untrusted input can act as instructions. Check for prompt injection exposure (OWASP LLM Top 10 #1), tool-permission scoping (does the agent have more access than the task needs?), system-prompt leakage, and unvalidated retrieval chunks. Run [`/security-review`](https://k8mak.com/skills/security-review/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for the full trust-boundary pass.

#### Style and consistency
- Does the code follow the project's existing patterns?
- Are imports organized consistently?
- Is formatting consistent with the rest of the codebase?

### Step 4: Generate the review

Output a structured review using [`reference/review-template.md`](reference/review-template.md): a one-sentence summary verdict (Approve, Approve with suggestions, or Request changes); must-fix issues as `[file:line]` issue, why it matters, suggested fix; suggestions with rationale; an acceptance criteria coverage table; a test coverage assessment; a test quality table mapping each Gherkin scenario to its test; architecture impact; and what's good. Present it as formatted text in the conversation.

### Step 5: Discuss

Ask the user:
- Any issues you'd like me to explain further?
- Want me to write fixes for the must-fix issues?
- Want me to write the missing tests?

### Step 6: Team-level review standards (for engineering leads)

If the user is setting up or improving code review culture for a team, generate team review standards from [`reference/team-review-standards.md`](reference/team-review-standards.md): review SLOs by change type with escalation, review depth by change type, reviewer assignment (round-robin, domain expert, two reviewers, pair review) and quarterly review health metrics. The 1-business-day targets follow [Google's code review guide](https://google.github.io/eng-practices/review/reviewer/speed.html), which sets one business day as the most a review request should wait for a response. The 4-hour targets and the 50, 300 and 500-line size bands are rules of thumb; for scale, Google's [small CLs guide](https://google.github.io/eng-practices/review/developer/small-cls.html) calls 100 lines usually reasonable and 1,000 usually too large.

Ask the user:
- Does the team have existing review norms this should build on?
- Any pain points with current review practices (bottlenecks, rubber-stamping, nitpick wars)?
- Want me to draft a team-specific version based on your current workflow?

## Output contract

- [ ] The summary is one sentence with one verdict: Approve, Approve with suggestions, or Request changes.
- [ ] Every bot comment is triaged as must-fix, low-priority or false positive, with dismissals explained.
- [ ] Every issue names `[file:line]`, why it matters and a suggested fix; must-fix issues come first.
- [ ] Every acceptance criterion is marked Yes, No or Partial; every Gherkin scenario is mapped to a test or marked missing.
- [ ] Security checks covered LLM and agent code when the change touches a prompt, tool-calling agent or RAG pipeline.
- [ ] "What's good" names specific things done well.
- [ ] Wording reviews the code, not the person ("this could be", not "you should have").
- [ ] No em-dashes.

## Writing guidelines

- **Be specific:** "line 42 has a potential null pointer" is better than "watch out for nulls."
- **Explain why:** every issue should include why it matters, not just what's wrong.
- **Suggest fixes:** don't just flag problems, propose solutions.
- **Acknowledge good code:** the "What's good" section matters. Reviews that only criticize demoralize.
- **Prioritize:** must-fix issues come first. Don't bury a security vulnerability under 10 style nits.
- **Be kind:** review the code, not the person. Use "this could be" not "you should have."

## Ruled out

- Never re-run the linter by hand; orchestrate the bots instead.
- Never rubber-stamp bot comments or leave a wall of unanswered bot threads; dismiss the noise out loud.
- Never train reviewers to ignore a noisy bot; note the config or rules-file gap so the pattern can be suppressed.
- Never review a stacked PR as one giant diff; review each stack entry as its own small change.
- Never flag a problem without saying why it matters and proposing a fix.
- Never bury a security vulnerability under style nits.
- Never review the person instead of the code.

## Not covered

- A full trust-boundary security pass: use [`/security-review`](https://k8mak.com/skills/security-review/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Writing the missing tests from a story: use [`/tdd-tests`](../tdd-tests/SKILL.md).
- Chasing down a bug the review finds: use [`/debug-assist`](../debug-assist/SKILL.md).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
