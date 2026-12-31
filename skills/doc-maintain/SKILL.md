---
name: doc-maintain
description: >-
  Find the docs and comments a code change affects and propose exact,
  in-style updates for approval. Use when you've made a code change (feature,
  refactor, bug fix, API change) and the README, API docs, comments or
  changelog need to stay in sync. Triggers: "update docs", "maintain
  comments", "documentation sync", "docs for this change".
status: stable
updated: 2026-12-24
category: Engineering
version: 1.0.0
license: MIT
distribution: public
tags: [documentation, maintenance, knowledge]
---

# /doc-maintain -- Update documentation alongside code changes [Stable]

Use this when you've made a code change and need to update related documentation and comments to stay in sync. It works alongside any code modification: feature work, refactoring, bug fixes, API changes. You walk away with a list of every doc reference to the change, marked update, remove or still accurate, and the exact current and proposed text for each one, ready to batch into the same PR. It updates what exists; it does not write new docs unless you ask.

> **Related skills:** Pairs with [`/code-review`](../code-review/SKILL.md), which checks during review whether documentation was updated alongside the change. Use `/changelog-entry` for a full changelog entry and [`/adr-generate`](../adr-generate/SKILL.md) when the change needs a new decision record.

## You provide

- `{{code_change}}`: a diff, PR link, commit hash, or a description of what changed (functions renamed, APIs modified, behavior altered, files moved).
- `{{codebase}}`: which project or repo this is in.
- `{{known_docs}}` (optional): documentation files you already know about (README, API docs, architecture docs, configuration guides). If unsure, say "I'll scan for them."

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing.

### Step 2: Identify documentation that needs updating

Scan for references to the changed code in:

| Documentation type | Where to look | What to check |
|---|---|---|
| **README files** | Project root, module directories | Setup instructions, usage examples, feature descriptions |
| **Inline code comments** | Files adjacent to the change | Function docstrings, block comments explaining behavior, TODO comments referencing changed code |
| **API documentation** | Docs directory, OpenAPI specs | Endpoint descriptions, parameter names, response formats, example requests |
| **Architecture docs** | ADRs, design docs | System diagrams, component descriptions, data flow explanations |
| **Configuration guides** | Deployment docs, env examples | Environment variables, config keys, default values |
| **Changelog** | CHANGELOG.md, release notes | Version history entries |

For each reference found, note whether it:
- **Needs updating**: references changed behavior, renamed items, or modified interfaces
- **Needs removing**: references deleted code or removed features
- **Is still accurate**: no update needed

### Step 3: Generate documentation updates

For each documentation target that needs updating, produce:

~~~markdown
### Documentation updates for: (brief description of the code change)

**File: (path/to/doc-file)**

**Current text:**
```
(exact current text that needs changing)
```

**Proposed update:**
```
(updated text reflecting the code change)
```

**Reason:** (what changed in the code that makes this update necessary)
~~~

(Repeat for each documentation target.)

If any documentation references concepts that were removed entirely, flag them:

**Removed references:**
- **(file:line)**: references `(deleted function/API/concept)`. Recommend: (remove the section / replace with new equivalent / add deprecation note).

### Step 4: Review and apply

Present all proposed updates to the user:
- Are these updates accurate?
- Any documentation files I missed?
- Should any of these changes be batched into the same PR as the code change?
- Any new documentation needed that doesn't exist yet? (Note: I'll flag this but won't create new docs unless you ask.)

Apply updates only after user approval. If the change touches a changelog or an architecture decision, `/changelog-entry` and [`/adr-generate`](../adr-generate/SKILL.md) take it from there.

## Output contract

Present the proposed documentation updates as formatted text in the conversation. The user applies the changes to their codebase.

- [ ] Every documentation type in the Step 2 table was checked, or the reason it doesn't apply is stated.
- [ ] Every reference found is marked needs updating, needs removing, or is still accurate.
- [ ] Every proposed update has the file path, the exact current text, the proposed text and a reason.
- [ ] Removed concepts are listed by file and line, each with a recommendation (remove, replace, or add a deprecation note).
- [ ] Proposed text matches the existing style around it, and nothing outside the change is rewritten.
- [ ] Any reference whose correct update is unclear is flagged for the user, not guessed.
- [ ] Missing docs are noted as gaps, not written.
- [ ] Batching the updates into the same PR as the code change is suggested.
- [ ] Nothing is applied before the user approves.

## Writing guidelines

- **Match existing style.** Don't rewrite surrounding text. If the README uses terse bullet points, use terse bullet points. If inline comments use `//` style, use `//` style. Blend in.
- **Update only what changed.** Don't expand scope. A renamed function needs its references updated, not a rewrite of the entire section.
- **Comments explain *why*, not *what*.** `// Calculate tax rate` is redundant on a function called `calculateTaxRate()`. `// Tax rate varies by jurisdiction; defaults to home state rate when location unknown` adds value.
- **Don't create new docs unprompted.** If a changed area doesn't have documentation, note the gap but don't create a new doc file unless the user asks. Creating docs is a separate decision.
- **Flag stale references, don't guess.** If you find a reference to changed code but aren't sure what the correct update should be, flag it for the user rather than writing something that might be wrong.
- **Batch with the code change.** Documentation updates are most useful when they ship in the same PR as the code change. Suggest this to the user.

## Ruled out

- Never rewrite surrounding text or expand scope beyond what changed.
- Never create a new doc file unless the user asks.
- Never guess at an update you aren't sure of; flag it.
- Never write comments that restate what the code says.
- Never apply updates before the user approves.

## Not covered

- Checking during review whether docs were updated: use [`/code-review`](../code-review/SKILL.md).
- Writing a full changelog entry: use `/changelog-entry`.
- Recording a new architecture decision: use [`/adr-generate`](../adr-generate/SKILL.md).
- Setting up a docs-as-code workflow for a whole project: use `/docs-as-code`.

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
