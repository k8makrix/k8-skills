---
name: tdd-refactor
description: >-
  Plan and apply a safe refactor of passing code in small steps, running the
  tests after every one. Use when tests are green and you want to remove
  duplication, rename, simplify or extract without changing behavior. Triggers:
  "safe refactor", "improve code safely", "cleanup plan", "refactor step".
status: stable
updated: 2026-12-24
category: Engineering
version: 1.0.0
license: MIT
distribution: public
tags: [tdd, refactoring, engineering]
---

# /tdd-refactor -- Refactor passing code with a test safety net [Stable]

Use this when you have passing tests and want to improve code quality -- remove duplication, improve naming, simplify structure, extract abstractions -- without changing behavior. This is the "Refactor" step of the Red-Green-Refactor cycle. You walk away with approved refactoring moves applied one at a time, each followed by a green test run, and a summary of what changed and what did not. It is not the time to fix bugs or add features.

> **Related skills:** Follows [`/tdd-implement`](../tdd-implement/SKILL.md), which gets the code to green. Use [`/pinning-tests`](../pinning-tests/SKILL.md) first when the code has no tests to refactor against.

## You provide

- `{{target}}`: the code to refactor, as a file path, function, class or module.
- `{{tests}}`: the tests that cover this code, as a test file path or test suite name.
- `{{concern}}`: what's bugging you about the current code: duplication, naming, complexity, long methods, unclear structure, or "just clean it up".

## Process

### Step 1: Gather context

Ask the engineer for anything in **You provide** that is missing: the code to refactor, the tests that cover it, and what's bugging them about it.

### Step 2: Verify the safety net

Before proposing any changes:
1. Read the code to refactor and the covering tests.
2. Run the tests and confirm all pass. If any test fails, stop -- fix the failing test first. Refactoring starts from green.
3. Assess test coverage of the target code. Flag areas with weak or missing coverage -- refactoring there is risky without additional tests ([`/pinning-tests`](../pinning-tests/SKILL.md) adds them).

### Step 3: Propose refactoring steps

Analyze the code and propose a sequence of small, independent refactoring steps. Each step should be one of these moves:

- **Rename** -- variable, function, class, or file for clarity
- **Extract** -- pull a block into a named function or method
- **Inline** -- replace a trivial abstraction with its contents
- **Move** -- relocate code to a more logical home
- **Simplify** -- reduce conditional complexity, flatten nesting
- **Remove duplication** -- consolidate repeated patterns
- **Improve types** -- tighten type signatures, remove `any`

Present the steps as a numbered list with:
- What changes
- Why it improves the code
- Risk level (safe / low / medium)

Ask the engineer to approve, modify, or skip steps before proceeding.

### Step 4: Apply one step at a time

For each approved step:
1. Make the change in the codebase.
2. Run the tests.
3. If all tests pass -- move to the next step.
4. If any test fails -- revert the change immediately. Diagnose whether the test was too tightly coupled to implementation or whether the refactoring changed behavior. Report findings before proceeding.

Never combine multiple refactoring steps into a single change. One step, one test run.

### Step 5: Summary

After all steps are applied (or the engineer says "that's enough"), present in the conversation:
- What changed (list of refactoring moves applied)
- What didn't change (behavior, public API, test outcomes)
- Any remaining opportunities flagged for later

## Output contract

Apply changes directly to the codebase. Present the summary in the conversation.

- [ ] The tests were run and green before the first change; if not, no change was made.
- [ ] Areas with weak or missing coverage are flagged before any step is proposed.
- [ ] Every proposed step is one named move (rename, extract, inline, move, simplify, remove duplication, improve types) with what changes, why, and a risk level of safe, low or medium.
- [ ] Only steps the engineer approved were applied.
- [ ] Every applied step was followed by its own test run, and every failing step was reverted and reported.
- [ ] Code and tests were not changed in the same step.
- [ ] The summary lists what changed, what didn't change (behavior, public API, test outcomes) and remaining opportunities.

## Writing guidelines

- **Never change behavior.** If a refactoring step changes what the code does (not just how it's organized), stop and flag it.
- **One step at a time.** Small, reversible moves. Run tests between every step.
- **Test failures are signals, not obstacles.** A failing test after refactoring means either (a) you changed behavior (revert) or (b) the test was testing implementation details (flag it -- the test may need updating, but that's a separate decision).
- **Don't refactor tests and code simultaneously.** Refactor the code first. If tests need updating afterward, that's a separate step with its own justification.
- **Resist scope creep.** Refactoring is not the time to add features, fix bugs, or change APIs. Stay in the refactoring lane.
- **Prefer smaller abstractions.** Extract when there's genuine duplication or when naming improves clarity. Don't extract for the sake of extracting.

## Ruled out

- Never change behavior. If a step changes what the code does, stop and flag it.
- Never start refactoring from red.
- Never combine multiple refactoring steps into a single change.
- Never keep a change that turned a test red; revert it immediately.
- Never refactor tests and code simultaneously.
- Never add features, fix bugs or change APIs during a refactor.
- Never extract for the sake of extracting.

## Not covered

- Getting the code to green first: use [`/tdd-implement`](../tdd-implement/SKILL.md).
- Writing the tests from acceptance criteria: use [`/tdd-tests`](../tdd-tests/SKILL.md).
- Locking untested legacy behavior before you touch it: use [`/pinning-tests`](../pinning-tests/SKILL.md).
- Deciding which debt is worth paying down: use [`/tech-debt-assessment`](../tech-debt-assessment/SKILL.md).
- Learning the TDD cycle from scratch: use `/tdd-101`.

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
