---
name: exploratory-test-charter
description: >-
  Design exploratory testing sessions as structured charters with a mission,
  personas, a time-box, a notes table and debrief questions. Use when automated
  tests and Gherkin AC can't cover an area and you need human judgment aimed at
  the highest-value risks. Triggers: "exploratory testing", "test charter",
  "session-based testing", "bug bash plan".
status: experimental
updated: 2026-12-24
category: Engineering
version: 1.0.0
license: MIT
distribution: public
tags: [testing, exploration, quality]
---

# /exploratory-test-charter -- Design exploratory testing sessions with structured charters [Experimental]

Use this when automated tests and Gherkin AC can't cover everything: the areas where human judgment, creativity and curiosity find bugs that structured testing misses. You walk away with session charters that focus exploratory testing on the highest-value areas, each with a time-box and a note-taking structure so the results are actionable, plus a priority order if time is short.

> **Related skills:** Follows `/risk-based-test-plan`, which identifies the areas that need exploratory testing. Uses [`/edge-case-hunt`](../edge-case-hunt/SKILL.md) to generate scenarios for the charters. Uses [`/test-coverage-audit`](../test-coverage-audit/SKILL.md) to find where AC coverage is thin. Part of the `/release-ready` skillset.

## You provide

- `{{feature_or_area}}`: the target to explore: a new feature, an integration point, a recently refactored area.
- `{{known_risks}}`: what worries the team (performance, edge cases, data integrity, usability).
- `{{coverage_status}}`: which areas have thin Gherkin AC or automated test coverage. [`/test-coverage-audit`](../test-coverage-audit/SKILL.md) produces this if nobody knows.
- `{{testers}}`: who will test: dedicated QA, engineers, PM, or the whole team.
- `{{time_available}}`: how long the team can spend on exploratory testing.

## Process

### Step 1: Gather inputs

Ask the user for everything in **You provide** that is missing.

### Step 2: Design session charters

For each high-value area, write a charter using [`reference/charter-template.md`](reference/charter-template.md):

- **Mission:** "Explore [area] with the intent of discovering [what you're looking for]."
- **Focus areas:** a specific behavior or interaction, an edge case or unusual usage pattern, an integration point or data flow.
- **Personas to test as:** the template shows two, each with why that perspective matters.
- **Time-box:** a duration (for example 30 or 45 minutes).
- **Session notes table:** time, action, observation, bug (Y/N), severity (SEV-1 to SEV-4).
- **Debrief questions:** what surprised you, what felt fragile, what you'd test more with more time.

The template shows three charters; write as many as the high-value areas need.

### Step 3: Prioritize charters

If time is limited, rank the charters and compare the total against the time available:

```markdown
| Charter | Risk area | Priority | Time needed |
|---|---|---|---|
| {{charter}} | {{risk}} | Must-do / Should-do / Nice-to-do | {{time}} |

Total time needed: {{sum}} vs. available: {{available}}
```

### Step 4: Review

Ask:
- Do the charters focus on the right areas?
- Are the personas relevant to your user base?
- Are the time-boxes realistic for your team?
- Want to combine any charters or split a broad one?

## Output contract

Present charters in the conversation. The user prints or shares them with the testing team for execution.

- [ ] Every charter has a mission, focus areas, personas, a time-box, the session notes table and the debrief questions.
- [ ] Every mission is specific enough to focus the tester but open enough to allow discovery.
- [ ] Every charter tests as at least one named persona, with the reason.
- [ ] Charters cover the known risks and the areas with thin AC coverage.
- [ ] When time is limited, charters are ranked Must-do, Should-do or Nice-to-do, and the total time is compared with the time available.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Ruled out

- Never leave personas out of a charter. Testing as different users reveals different bugs.
- Never drop the session notes template. Exploratory testing without notes is just playing with the app.
- Never skip the debrief questions; they turn individual observations into team knowledge.
- Never run a session without a time-box. Exploratory testing without limits becomes unfocused.

## Not covered

- Deciding which areas carry the most risk: use `/risk-based-test-plan`.
- Generating edge-case scenarios: use [`/edge-case-hunt`](../edge-case-hunt/SKILL.md).
- Finding where AC and automated coverage are thin: use [`/test-coverage-audit`](../test-coverage-audit/SKILL.md).
- The full pre-release check that charters feed: use `/release-ready`.

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
