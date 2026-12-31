# AI Workflow Redesign: Reviewing skills before public release

**Organization:** a one-person skill library (owner not named here)
**Date:** 2026-12-25

**About this run.** A real run of [`/ai-workflow-redesign`](../SKILL.md), done by one AI agent with no human reviewer yet. Every fact comes from the library's own written record of its December 2026 release review. Where that record does not give an input, this document says "not known" instead of guessing. Inferences are marked `[REVIEW: ...]`.

## Inputs

| Input | Value |
|---|---|
| Workflow | Checking a set of AI skills (markdown instruction files) before they ship to the public as one plugin |
| Current pain | One read of the source files is the only check. Nothing reads the files that actually ship. Flagged items pile up on one person: 16 of 32 skills came back "needs a decision". Figures with no source get flagged but not resolved. |
| AI tools | An export script that builds the public copy; a fresh agent (an AI agent started with no memory of the library); a research agent that opens web pages. The record does not name the model behind the agents: not known. |
| Participants | The owner, who makes every publishing decision. No second human. |
| Volume | Not known. The record covers one release: 34 skills, 49 files, about 640 KiB. |
| Quality requirements | Nothing drawn from client work may ship. No internal file paths, ticket ids or commit ids. Every figure has a source or is removed. An error here is public and hard to take back. |
| Constraints | The owner decides what counts as client material, which licence applies and which skills go in. Nothing is submitted until the owner approves it. |

## Current Workflow

| Step | Actor | Action | Time | Pain level | Notes |
|------|-------|--------|------|------------|-------|
| 1 | Owner | Choose which skills go in the bundle | Not known | Med | High judgment. Page views are low (most counts under 20), so the order is soft. |
| 2 | Script | Keyword scan of the candidate files for client names | Not known | Low | No judgment. Finds only the names it is given. |
| 3 | One reader | Read every candidate file once (40 files, 293 KiB) and label it Clean, Minor or Decide | Not known | High | High cognitive load, one pass, no second reader. In the recorded pass the reader was a fresh agent. Result: 3 clean, 13 minor, 16 need a decision. |
| 4 | Owner | Decide each flagged item | Not known | High | Work piles up here: 16 skills wait on one person. |
| 5 | Owner | Fix the source files and release | Not known | High | Nothing checks the built output. A fix made after the read is never read. Error rate: not known. |

## AI Opportunity Classification

| Step | Classification | Rationale | Risk if AI handles it |
|------|---------------|-----------|----------------------|
| Choose the bundle | Assist | A publishing decision with a relationship side (what the owner wants their name on). An agent can rank pages by sessions and propose a pick. | The agent optimises for views and proposes skills that are not ready to be public. |
| Keyword scan | Automate | High volume, no judgment. | Material with no name in it passes. In the record, one example was "still recognisable without the name". |
| Read every source file | Augment | Reading 40 files for leaks is heavy, repeatable work, but a missed leak is costly and public, so a human reviews the findings. | The reader marks an item "unsure" and nobody follows up. |
| Decide what is client material, the licence, fix or strip | Avoid | Contractual and relationship judgment. Irreversible once public. | An agent clears something the owner had no right to publish. |
| Remove owner-only text from the public copy | Automate | Mechanical once the text is marked. The script removes marked blocks and fails the build if a listed skill does not ship. | A marker in the wrong place ships private text, or leaves a sentence dangling. |
| Find sources for figures | Augment | Opening pages and matching a sentence to a claim is slow for a person. The owner still decides what to do when no source turns up. | A link that does not say what the skill claims. The record has one: a credit that "links a page that does not say it". |
| Read the built plugin | Augment | The only step that sees what a stranger will see. A fresh agent has no memory to fill gaps with. | "Clean" means the read found nothing, not that the skill works. |
| Approve the release | Avoid | Final approval of a public, hard-to-reverse act. | Not applicable: stays with the owner. |

## Redesigned Workflow

| Step | Actor | Action | AI role | Time (new) | Change from current |
|------|-------|--------|---------|------------|-------------------|
| 1 | Both | Choose the bundle | An agent ranks skill pages by 90-day sessions, reads each candidate once and proposes a pick with its limits stated. The owner decides. | Not known | The proposal and the decision are now separate. The owner chose 34 skills, two more than the proposal's first half. |
| 2 | AI | Keyword scan for client names | The script scans. | Not known | Unchanged. |
| 3 | AI | First read of every source file | A fresh agent labels each file Clean, Minor or Decide and says what it found. | Not known | Same step, now explicitly a first pass, not the release gate. |
| 4 | Human | Make the calls | None. The owner decides the bundle, the licence, what counts as client material, and whether to fix in the source or strip at export. | Not known | Decisions are batched: four answers covered the 16 "Decide" skills. |
| 5 | Both | Fix the source skills and mark owner-only text | An agent edits; text only the owner's copy needs goes between private markers. | Not known | Private material stays in the owner's copy and is marked, not deleted. |
| 6 | AI | Source the unsourced figures | A research agent opens each candidate page and keeps a figure only with a source. No source: the figure is removed. | Not known | New step. In the record: eight items sourced or corrected, two removed. |
| 7 | AI | Build the public copy | The export script strips private blocks and internal notes and fails if any listed skill does not ship. | Not known | New gate. Last recorded build: 34 of 34 skills, 49 files. |
| 8 | AI | Read the built plugin | A fresh agent reads all 49 built files and reports blockers. | Not known | New quality gate. It replaces trust in the source read. It found five blockers, all fixed the same day. |
| 9 | Human | Review the blocker list and the smaller findings; approve or send back | None. | Not known | The owner reads a findings list, not 49 files. |
| 10 | Both | Install in an empty setup and run skills | The skills run in a clean agent; the owner judges the output. | Not known | New gate. In the record: four skills run, two fixes made. |
| 11 | Human | Approve the listing | None. | Not known | Unchanged: nothing is public until the owner approves. |

**What if the AI step goes wrong**

| AI step | Failure | Who catches it, and how |
|---|---|---|
| 2 Keyword scan | Misses material that names nobody | Steps 3 and 8 read for it; step 4 decides. |
| 3 First read | Misses a leak, or leaves an "unsure" | Step 8 reads the built files; the owner clears every "unsure" in step 4. |
| 6 Research | Cites a page that does not support the claim | The owner opens a sample of the links before approving. In the record the sourced pages were "not re-opened by hand", so this check is still owed. |
| 7 Build | A private block ships, or stripping breaks a sentence | Step 8 reads every built file; the build fails on a missing skill. |
| 8 Build read | Reports clean when it is not | Step 10 runs the skills; the owner samples built files in step 9. |

## Human-AI Operating Model

#### Role changes

| Role | Current responsibilities | New responsibilities | What they stop doing | What they start doing |
|------|----------------------|---------------------|--------------------|--------------------|
| Owner | Picks the set, weighs every flagged item, fixes, releases | Makes the calls, reviews findings, approves | Being the only check on what ships | Answering batched decisions; sampling agent output; clearing every "unsure" |
| First reader (fresh agent) | One pass over the source files | The same pass, as a first filter | Standing in as the release gate | Handing its "Decide" list to the owner as questions |
| Research agent | None | Finds a source for each figure or reports none | Not applicable | Logging which pages it opened and when |
| Build reader (fresh agent) | None | Reads every built file and reports blockers | Not applicable | Reporting what it did not check |

#### Quality assurance

| AI-handled step | Review method | Review frequency | Escalation trigger |
|----------------|--------------|-----------------|-------------------|
| First read of source files | Owner reads the findings table | Every release | Any file marked "Decide" or "unsure" |
| Sourcing figures | Owner opens a sample of the cited pages | Every release | A cited page that does not contain the claim |
| Build | The script fails if a listed skill does not ship | Every build | Any failed build |
| Read of the built plugin | Owner reads the blocker list and samples built files | Every release | Any blocker; any client-derived text |
| Clean-install run | Owner reads the output of each skill run | Every release, at least one skill | A skill that asks for a file or tool a stranger would not have |

#### Feedback loop

| Signal | Source | Frequency | Action |
|--------|--------|-----------|--------|
| AI output quality | Blockers the build read finds that the first read missed | Every release | Add the pattern to the first read's instructions or to the script |
| Process efficiency | Count of items waiting on the owner | Every release | Batch them into fewer, clearer decisions |
| User/customer impact | Problems reported after release | Not known: no release has happened yet | Any client material found in public triggers the rollback below |

## Impact Estimate

The record holds no timings and no costs, so this estimate counts checks, not hours. No time saving is claimed.

| Metric | Current | Projected | Improvement | Confidence |
|--------|---------|-----------|-------------|------------|
| End-to-end time | Not known | Not known | Not known | Low |
| Human hours per cycle | Not known | Not known | Not known | Low |
| Built files read before release | 0 of 49 | 49 of 49 | 49 - 0 = 49 more files read | High |
| Blockers caught after the first read | 0 | 5 | 5 - 0 = 5 more caught `[REVIEW: assumes none of the five would have been caught without the build read]` | Med |
| Unsourced figures resolved | 0 | 10 (8 sourced or corrected + 2 removed) | 10 - 0 = 10 | Med |
| Cost per cycle | Not known | Not known | Not known | Low |
| Capacity (cycles per period) | Not known | Not known | Not known | Low |

**Assumptions behind these estimates:**
- "Current" is the scan plus one read of the source files, with no read of the built output. `[REVIEW: assumption]`
- The counts come from one release. One run is not a rate.
- Unsourced rules of thumb were still open in nine skills after the recorded pass, so "resolved" is not "all resolved".
- The sourced pages were opened by an agent and not re-opened by hand.

## Team AI Design Readiness

| Capability | Current state | Gap | Recommendation |
|------------|--------------|-----|----------------|
| AI interaction design | Not known | The record does not say how findings are presented to the owner. | Give every agent report the same shape: blockers first, then smaller findings, then what was not checked. |
| Evaluation discipline | Basic `[REVIEW: needs testing]` | One build check and one independent read exist. Only four of 34 skills have been run in a clean install. | Run [`/ai-eval-design`](https://k8mak.com/skills/ai-eval-design/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) to define what "ready to ship" means before the next release. |
| Trust calibration | Basic `[REVIEW: needs testing]` | The record already labels agent work as "not re-opened by hand". Nothing yet measures how often the agents are wrong. | Track misses per release (first signal in the feedback loop). |
| Failure mode design | Basic `[REVIEW: needs testing]` | The build fails on a missing skill. There is no written answer for a leak found after release. | Write the rollback steps before the first public release. |

## Transition Plan

The redesigned steps have already run once, without a parallel human read. So shadow mode has not happened yet.

**Phase 1: Shadow mode (the next release)**
- The fresh agent reads every built file. The owner also reads a sample of built files without seeing the agent's report first. `[REVIEW: sample size is the owner's call]`
- The two lists are compared; the agent's report is not yet the gate.
- Purpose: learn what the build read misses.

**Phase 2: Augmented mode (the release after that)**
- The agent's blocker list is the first draft of the release review. The owner edits it.
- Measure how much the owner adds or strikes.
- Purpose: calibrate how much of the built plugin the owner still needs to read.

**Phase 3: Operational mode (ongoing)**
- Script, first read, research and build read run on every release. The owner makes the calls, samples, and approves.
- Purpose: the new normal.

**Rollback trigger:** client-derived material, an internal path or an unsourced figure found in a released plugin that the build read reported clean. On that, the owner goes back to reading every built file until the miss is explained.
