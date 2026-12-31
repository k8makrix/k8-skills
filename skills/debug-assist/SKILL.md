---
name: debug-assist
description: 'Work a bug from symptom to verified fix: ranked hypotheses, the cheapest test for each, the root cause, a fix with a test, and a call on whether it signals something larger. Use when you are stuck on a bug, a failing test or an AI agent that returns wrong output without an error. Triggers: "help me debug this", "why is this failing", "works on my machine", "find the root cause".'
status: stable
updated: 2026-12-25
category: Engineering
version: 1.0.0
license: MIT
distribution: public
tags: [debugging, engineering]
---

# /debug-assist -- Structured debugging assistant [Stable]

Use this when you're stuck on a bug and want a systematic approach instead of random guessing. It works for runtime errors, unexpected behavior, test failures, "it works on my machine" problems, and silent failures in AI agents and LLM pipelines. You walk away with ranked hypotheses, the investigation that found the root cause, a verified fix with a test, and a call on whether the bug signals something larger.

> **Related skills:** Hands off to [`/incident-postmortem`](../incident-postmortem/SKILL.md) when the bug is an incident. Recommends [`/llm-observability-plan`](https://k8mak.com/skills/llm-observability-plan/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) when an agent has no span tracing. Escalates patterns to [`/tech-debt-assessment`](../tech-debt-assessment/SKILL.md) or [`/dx-assessment`](../dx-assessment/SKILL.md).

## You provide

- `{{expected}}`: what you expected to happen.
- `{{actual}}`: what actually happened: error message, wrong output, crash, hang. Be specific.
- `{{started}}`: when it started: after a deploy, a dependency update, a code change, or "it's always been like this".
- `{{reproducibility}}`: always, sometimes, only in production, only on Tuesdays.
- `{{already_tried}}`: what you have already tried.
- `{{trace}}` (optional): for agent or LLM failures, the per-span trajectory trace of the run.

## Process

### Step 1: Capture the problem

Ask the engineer for anything in **You provide** that is missing. Read the whole error message and stack trace if there is one.

### Step 2: Narrow the problem space

Based on the answers, classify the bug:

| Category | Signals | First moves |
|----------|---------|-------------|
| **Crash / exception** | Stack trace, error message | Read the stack trace bottom-up. Identify the throwing line. Check inputs to that function. |
| **Wrong output** | Code runs but produces incorrect results | Identify the last point where data is correct. Trace forward to where it diverges. |
| **Performance** | Slow, hanging, timeouts | Check for N+1 queries, unbounded loops, missing indexes, blocking I/O. |
| **Intermittent** | Flaky, race condition, timing-dependent | Look for shared mutable state, missing locks, order-dependent operations, time-sensitive logic. |
| **Environment** | Works locally, fails in CI/staging/prod | Compare env vars, dependency versions, OS differences, network access, file paths. |
| **Agent / LLM silent failure** | Pipeline completes, no exception, but output is wrong: bad retrieval chunk, wrong tool pick, dropped summary, low eval score | Nothing throws, so a stack trace won't help. Switch to Step 5: trajectory-level RCA across the agent's steps. |

### Step 3: Form hypotheses

Generate 2-4 hypotheses ranked by likelihood. For each:
- **Hypothesis**: One sentence -- what might be causing this.
- **Evidence for**: What supports this theory.
- **Evidence against**: What doesn't fit.
- **Test**: The fastest way to confirm or eliminate this hypothesis (a log statement, a test case, a config change -- not a rewrite).

Present hypotheses and ask the engineer which to investigate first, or recommend the fastest-to-test option.

### Step 4: Investigate

For the chosen hypothesis:
1. Read the relevant code.
2. Suggest the minimal investigation step (add a log, write a failing test, check a config value, inspect state at a breakpoint).
3. If the hypothesis is confirmed -- propose the fix.
4. If eliminated -- move to the next hypothesis.
5. If investigation reveals new information -- update hypotheses and re-rank.

Repeat until the root cause is identified.

### Step 5: Agentic RCA mode (for silent agent or LLM failures)

Use this when the bug is a non-throwing failure in an AI agent, RAG pipeline, or multi-step LLM chain. These need their own debugging approach, separate from APM and single-call LLM logging, because the failure is silent: the pipeline runs to completion and produces wrong output that only surfaces as a low evaluator score days later. A bottom-up stack trace has nothing to read. The work is localizing which step in the trajectory broke.

1. **Get the trajectory trace, not just the final output.** Pull per-span tracing for the whole run (LangSmith, Langfuse, Galileo, Arize Phoenix, or whatever the team already emits). One row per step: the retrieval call, each tool selection, every model turn, the final synthesis. If the agent isn't instrumented for span-level tracing yet, that gap is the first finding, and recommend [`/llm-observability-plan`](https://k8mak.com/skills/llm-observability-plan/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) to fix it before chasing the bug further.
2. **Score each step, don't eyeball it.** Run per-step evaluators so "which step broke" becomes a query instead of a read-through. Three checks cover most pipelines: is the answer grounded in the retrieved context (did the chunk actually support the claim), did the agent pick the right tool at each step, and did the final answer finish the task. Evaluator names differ by tool; Microsoft Foundry, for one, ships built-in [Groundedness, Tool Selection and Task Completion evaluators](https://learn.microsoft.com/en-us/azure/foundry/concepts/evaluation-evaluators/agent-evaluators). The lowest-scoring step is your prime suspect.
3. **Localize, then form hypotheses as usual.** Once a step is implicated (bad chunk retrieved, wrong tool called, context dropped between turns), return to Step 3 and treat that step as the bug surface. The hypothesis-and-cheapest-test discipline still applies; you've just narrowed a 5-step pipeline down to the one span that matters.
4. **Verify the fix with an eval, not a single re-run.** Agent failures are often probabilistic. Confirm the fix against a small held-out set of inputs and a continuous in-production eval, not one lucky green run. This is the executable-guardrail idea from Step 6, moved into the agent's trajectory.

### Step 6: Fix and verify

Once the root cause is found:
1. Write a failing test that reproduces the bug (if one doesn't exist).
2. Propose the fix.
3. Run the test -- confirm it passes.
4. Run the full test suite -- confirm nothing else broke.
5. Briefly explain the root cause so the team can learn from it.

### Step 7: Escalation assessment

Before closing the debugging session, evaluate whether this bug signals something larger.

**Incident indicators** -- escalate if any are true:
- User-facing impact affecting more than one user or session
- Data integrity compromise (wrong data written, data loss, corruption)
- Security implications (unauthorized access, data exposure)
- SLA breach or error budget burn
- The fix requires coordination across multiple teams or services
- The same root cause could affect other features or services

If escalation is warranted, recommend who to notify, what communication is needed (status page, Slack, stakeholder update), and whether to trigger a formal postmortem using [`/incident-postmortem`](../incident-postmortem/SKILL.md).

**Pattern recognition** -- check for systemic signals:
- Has this category of bug occurred before? (Check incident history, bug tracker.)
- Is the root cause in a shared component, library, or infrastructure layer?
- Would this bug have been caught by existing tests if they existed?
- Does the fix address the symptom or the underlying cause?

If a pattern emerges, recommend whether this warrants a [`/tech-debt-assessment`](../tech-debt-assessment/SKILL.md) for the affected area or a [`/dx-assessment`](../dx-assessment/SKILL.md) if the pattern points to tooling or workflow friction.

## Output contract

Present hypotheses, investigation results and the fix in the conversation. Apply code changes directly to the codebase only when approved.

- [ ] The bug is classified into one of the six categories, with its first moves.
- [ ] 2-4 hypotheses, ranked, each with evidence for, evidence against and the fastest test (not a rewrite).
- [ ] Every investigation step is the minimal one: a log, a failing test, a config check or a breakpoint.
- [ ] For agent or LLM failures: the trajectory trace was read, each step scored, and the fix verified with an eval on a held-out set, not one re-run. A missing trace is named as the first finding.
- [ ] A failing test reproduces the bug, passes after the fix, and the full suite still passes.
- [ ] The root cause is explained briefly so the team can learn from it.
- [ ] The escalation assessment is answered: incident indicators, and pattern signals with any recommended follow-up skill.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Writing guidelines

- **Don't jump to solutions.** Understand the problem before proposing fixes. The most common debugging mistake is fixing the wrong thing.
- **Hypotheses, not hunches.** Every theory should have a testable prediction. If you can't test it, it's not a useful hypothesis.
- **Minimal investigation steps.** Suggest the cheapest way to confirm or eliminate each hypothesis -- a log line beats a rewrite.
- **Read the error message.** Seriously. Read the whole thing. Stack traces contain the answer more often than not.
- **Ask "what changed?"** Most bugs are caused by a recent change. Git log is your friend.
- **Resist the urge to refactor while debugging.** Fix the bug first. Clean up later.
- **For agent failures, trust the trace over the output.** When nothing throws but the answer is wrong, the final output tells you something broke, not where. The span trace and per-step eval scores tell you where. Localize first, then debug the implicated step.

## Ruled out

- Never jump to solutions before understanding the problem. The most common debugging mistake is fixing the wrong thing.
- Never offer a hypothesis you can't test.
- Never propose a rewrite as an investigation step; a log line beats a rewrite.
- Never refactor while debugging. Fix the bug first, clean up later.
- Never debug a silent agent failure from the final output alone; localize with the span trace and per-step evals first.
- Never call an agent fix verified on one lucky green run.
- Never apply code changes to the codebase without approval.

## Not covered

- Running the postmortem for an incident: use [`/incident-postmortem`](../incident-postmortem/SKILL.md).
- Instrumenting an agent for span-level tracing: use [`/llm-observability-plan`](https://k8mak.com/skills/llm-observability-plan/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Assessing tech debt in the affected area: use [`/tech-debt-assessment`](../tech-debt-assessment/SKILL.md).
- Tooling or workflow friction behind a pattern: use [`/dx-assessment`](../dx-assessment/SKILL.md).
- Logging and prioritizing a bug for later: use `/bug-triage`.
- Mapping how an AI system fails across many outputs: use `/error-analysis`.

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
