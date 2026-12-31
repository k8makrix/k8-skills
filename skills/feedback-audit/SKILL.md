---
name: feedback-audit
description: >-
  Mine accumulated feedback, corrections and validated approaches to surface
  patterns worth embedding into your practice. Use when the same mistakes keep
  recurring across engagements and sessions and you want working rules from
  them. Triggers: "feedback audit", "feedback patterns", "lessons learned",
  "corrections", "practice improvement", "mistakes file".
status: stable
updated: 2026-12-24
category: Assessment & Diagnostics
version: 1.0.0
license: MIT
distribution: public
tags: [product-management, feedback, assessment]
---

# /feedback-audit -- Surface patterns from accumulated mistakes and working preferences [Stable]

Use this when you want to mine your accumulated feedback (mistakes made, corrections received, validated approaches) and turn it into actionable patterns. This is the "mistakes file" concept: instead of repeating the same errors, systematically review what you've learned about how to work and surface the patterns worth embedding into your practice. You walk away with an audit of top patterns, each with a working rule, plus the validated approaches to keep, and a short list of actions you choose to take. It works across engagements and sessions, not on one engagement.

> **Related skills:** Draws from entries logged via `/engagement-journal`, specifically `lesson-learned` entries. Complements `/engagement-retro`, which captures lessons per engagement. Feeds [`/pattern-harvester`](https://k8mak.com/skills/pattern-harvester/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for broader cross-engagement pattern mining.

## You provide

- `{{recent_feedback}}` (optional): any recent mistakes, corrections, or "I wish I'd done it differently" moments you want to add to what the files hold.

Everything else is read from files in Step 1: memory `feedback_*.md` files, `journals/` entries, `language-*.md` ledgers and retro outputs. If a source yields no files, the audit notes the gap and proceeds with what's available.

## Process

### Step 1: Gather feedback sources

Collect feedback from all available sources. If any source yields no files, note the gap and proceed with what's available.

1. **Memory feedback files:** read any `feedback_*.md` files in the memory directory. These capture real-time corrections and validated approaches.
2. **Engagement journals:** scan `journals/` for all entry types. Explicit feedback surfaces in `lesson-learned`, `reframe-moment` and `decision-made` entries, but also extract implicit feedback from `pattern-observed`, `outcome-achieved` and `insight-captured` entries. These often contain lessons embedded in narrative rather than labeled as corrections.
3. **Language ledgers:** scan `journals/` for any `language-*.md` files. Client language preferences, framing shifts and power phrases reveal working-style feedback that's easy to miss.
4. **Retro outputs:** check `journals/` and skill output directories for engagement retro files that captured "What Was Hard" or "What I'd Do Differently" sections.
5. **User input:** ask for `{{recent_feedback}}`: "Any recent mistakes, corrections, or 'I wish I'd done it differently' moments you want to add?"

### Step 2: Extract and categorize

For each feedback item, extract:

- **What happened:** the mistake, correction or validated approach, in one sentence.
- **Category:** `process` | `communication` | `technical` | `scoping` | `client-management` | `tool-usage` | `estimation` | `stakeholder-dynamics`
- **Direction:** `avoid` (don't do this) | `repeat` (keep doing this) | `adjust` (do this but differently)
- **Frequency:** how many times has this come up? (once, recurring, chronic)
- **Context:** when does this apply? (specific engagement type, tool, situation)

Most journal entries won't be labeled as "feedback". Look for feedback embedded in outcomes ("this worked because..."), patterns ("this keeps happening..."), decisions ("we chose X over Y because..."), and especially in blockers and risks. A stalled handoff or an access issue recurring across engagements is feedback about process, even if nobody called it that.

### Step 3: Find patterns

Group the items and look for:

- **Recurring mistakes:** the same error appearing 3+ times is a systemic issue, not a one-off.
- **Contradictions:** feedback that conflicts (e.g. "be more detailed" vs "keep it brief"). These usually indicate context-dependent rules, not actual contradictions. Name the context.
- **Validated approaches:** things that worked well and were confirmed. These are easy to lose because success is quieter than failure.
- **Clusters:** multiple items pointing to the same root cause.

### Step 4: Produce the audit

Write the audit using [`reference/audit-template.md`](reference/audit-template.md): sources reviewed (with counts per source), top patterns (each with what keeps happening, root cause, rule and when it applies), validated approaches, one-off lessons, contradictions to resolve and recommended actions.

### Step 5: Act on findings

For each top pattern, offer to:
1. **Save it as a feedback memory** so it gets loaded into future sessions.
2. **Update a skill or a shared reference file** if the pattern affects a specific skill's process.
3. **Add it to CLAUDE.md** if it's a repo-wide convention worth documenting.

Ask the user which actions to take. Let them choose what's worth embedding.

## Output contract

- [ ] The audit follows [`reference/audit-template.md`](reference/audit-template.md), with every section present.
- [ ] Sources reviewed gives a count for each source, and every source that yielded no files is named as a gap.
- [ ] Every item has a category, a direction, a frequency and a context from the Step 2 lists.
- [ ] A pattern is called recurring only when it appears 3+ times; anything seen once is under One-Off Lessons.
- [ ] Every top pattern has a root cause, a rule and an "applies when".
- [ ] Every contradiction names the context that resolves it, or is listed to discuss with the user.
- [ ] Validated approaches are listed, with the context that confirmed them and why they work.
- [ ] Nothing is saved, updated or added to CLAUDE.md until the user has chosen it.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Ruled out

- Never batch-save everything. Let the user choose what's worth embedding.
- Never treat a mistake seen 3+ times as a one-off; it is a systemic issue.
- Never stop because a source is empty. Note the gap and proceed with what's available.
- Never read only the entries labeled as feedback; the implicit lessons in outcomes, patterns, decisions, blockers and risks count too.

## Not covered

- Capturing lessons for one engagement: use `/engagement-retro`.
- Logging a lesson as it happens: use `/engagement-journal`.
- Broader pattern mining across engagements, beyond working feedback: use [`/pattern-harvester`](https://k8mak.com/skills/pattern-harvester/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
