---
name: edge-case-hunt
description: >-
  Systematically find a feature's edge cases through five lenses (user context,
  data, timing, permissions, integrations) and write them as prioritized
  Gherkin scenarios. Use when a story's happy path is clear and you want to
  stress-test it from real personas in real contexts. Triggers: "edge cases",
  "what could go wrong", "stress-test this story", "edge case scenarios",
  "unhappy paths".
status: experimental
updated: 2026-12-24
category: Engineering
version: 1.0.0
license: MIT
distribution: public
tags: [testing, quality, engineering]
---

# /edge-case-hunt -- Systematically identify edge cases for a feature [Experimental]

Use this when you have a story or feature description and want to stress-test the happy path by finding what can go wrong at the edges. It thinks like a user, not a code path: it finds the edge cases that come from real personas in real contexts, not just null checks and off-by-one errors. PMs see user flows that engineers miss because PMs think about personas and contexts. "What happens when the user is on a train with spotty connectivity?" is a PM edge case. So is "What happens when the user starts filling out a form, gets interrupted, and comes back 30 minutes later?" This skill makes that thinking systematic. You walk away with prioritized Gherkin scenarios, ready to add to the story.

> **Related skills:** Pairs with [`/test-case-design`](../test-case-design/SKILL.md) for technique-driven expansion (BVA, ECP). Feeds [`/story-write`](https://k8mak.com/skills/story-write/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) to add edge case scenarios, and [`/tdd-tests`](../tdd-tests/SKILL.md) and [`/e2e-test-gen`](../e2e-test-gen/SKILL.md) for test generation.

## You provide

- `{{feature}}`: the story, AC, or a description of the feature.
- `{{personas}}`: who uses it. Check your project for persona files first.
- `{{known_pain_points}}` (optional): anything the team is already worried about.
- `{{context_constraints}}`: mobile, offline-capable, internationalized, high-traffic.

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing. Read the matching persona files when the project has them.

### Step 2: Run the edge case lenses

Apply each lens to the feature. For each lens, generate edge cases as Gherkin scenarios.

**Lens 1: User context**
- First-time user vs. power user
- User on mobile vs. desktop
- User with slow/intermittent connection
- User in different timezone or locale
- User with accessibility needs (screen reader, keyboard-only, low vision)
- User who is interrupted mid-flow and returns later

**Lens 2: Data states**
- Empty state (no data yet)
- Single item vs. many items
- Maximum allowed items
- Data with special characters, emoji, or unicode
- Very long text or very short text
- Data created by a different user or system

**Lens 3: Timing and sequence**
- Double-click / rapid repeated action
- Action during loading state
- Concurrent actions by multiple users
- Action just before session expires
- Browser back button during multi-step flow
- Page refresh mid-operation

**Lens 4: Permissions and roles**
- User without required permission attempts action
- Permission changes while user is mid-flow
- Shared resource edited by two users simultaneously
- Admin view vs. regular user view

**Lens 5: Integration boundaries**
- Third-party service is down or slow
- API returns unexpected data format
- Webhook arrives out of order
- Rate limit hit

### Step 3: Write edge case scenarios

For each edge case worth testing, write a Gherkin scenario, prefixed with its lens label: `[Context]`, `[Data]`, `[Timing]`, `[Permissions]` or `[Integration]`.

```gherkin
Scenario: [Lens] -- [what this tests]
Given [setup that creates the edge condition]
When [user action]
Then [expected observable outcome]
```

Reference the specific persona when relevant: "Given Maria is using the app on her phone during her commute..."

### Step 4: Prioritize

Classify each edge case:

| Priority | Criteria | Action |
|---|---|---|
| **Must test** | Could cause data loss, security issue, or broken core flow | Add to story AC |
| **Should test** | Degraded experience but recoverable | Add to story AC or create follow-up story |
| **Nice to have** | Unlikely scenario, minor impact | Document for exploratory testing |

Flag edge cases that reveal scope questions: these often become follow-up stories.

### Step 5: Present findings

Present an edge case summary table, then the Gherkin scenarios grouped by priority, then by lens:

| Lens | Edge cases found | Must test | Should test | Nice to have |
|---|---|---|---|---|
| User context | 4 | 2 | 1 | 1 |
| Data states | 3 | 1 | 2 | 0 |
| ... | ... | ... | ... | ... |

(The counts above show the format only.) Then ask:
- Which scenarios should be added to the story?
- Any edge cases that surfaced new concerns or scope questions?
- Want me to merge these into the story via [`/story-write`](https://k8mak.com/skills/story-write/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills)?

## Output contract

Present in the conversation. The user decides which scenarios to add to the story.

- [ ] All five lenses were applied, and the summary table has a row for each lens that found cases.
- [ ] Every edge case is a Gherkin scenario with a lens label and an observable outcome in its Then.
- [ ] Every scenario has a priority: Must test, Should test or Nice to have.
- [ ] Summary counts match the scenarios listed.
- [ ] Scenarios are grouped by priority, then by lens.
- [ ] Edge cases that raise scope questions are flagged.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Writing guidelines

- Think like the user, not the codebase. "What would frustrate someone?" not "What null check is missing?"
- Every edge case must be a testable Gherkin scenario with observable outcomes.
- Don't generate 50 edge cases when 10 are meaningful. Prioritize ruthlessly.
- Reference the specific persona when relevant.
- Flag edge cases that reveal scope questions: these often become follow-up stories.
- No em-dashes. Use commas or en-dashes.

## Ruled out

- Never hunt only for code-path edge cases (null checks, off-by-one) at the expense of persona and context cases.
- Never list an edge case that is not a testable scenario with an observable outcome.
- Never pad the list: 10 meaningful cases beat 50.
- Never add scenarios to the story without the user choosing them.

## Not covered

- Technique-driven expansion (BVA, ECP): use [`/test-case-design`](../test-case-design/SKILL.md).
- Writing or updating the story itself: use [`/story-write`](https://k8mak.com/skills/story-write/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Generating unit tests from the scenarios: use [`/tdd-tests`](../tdd-tests/SKILL.md).
- Generating Playwright e2e tests from them: use [`/e2e-test-gen`](../e2e-test-gen/SKILL.md).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
