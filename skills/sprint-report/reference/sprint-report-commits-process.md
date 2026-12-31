# From commits mode: the full process

The steps and report template behind the "from commits" mode of [`/sprint-report`](../SKILL.md).

## Process

### Step 1: Gather inputs

Ask the user to provide:
1. **Date range** -- iteration start and end dates (e.g., "Feb 24 – Feb 28")
2. **Repository** -- which repo(s) to pull from (name or URL)
3. **Iteration goal** -- what the team set out to accomplish this week
4. **Planned stories** -- the stories or tickets that were committed to (list with IDs if available)
5. **Any non-code context** -- retro highlights, demo feedback, learnings, risks (commits won't capture these)

If the user has GitHub MCP connected, pull the data directly. Otherwise, ask them to paste the output of:
```
git log --oneline --since="(start date)" --until="(end date)" --merges
```
or a list of merged PRs from the GitHub UI.

### Step 2: Analyze commits and PRs

For each merged PR or significant commit:
1. **Summarize what it delivered** -- in user-facing terms, not technical jargon
2. **Note referenced tickets** -- extract ticket/story IDs from PR titles, branch names, or commit messages
3. **Group related changes** -- multiple commits or PRs that serve the same feature should be one "Delivered" item

### Step 3: Cross-reference against the plan

Compare the commit activity against the iteration plan:

- **Delivered** -- planned stories with matching commits/PRs (confirmed shipped)
- **Carried over** -- planned stories with no matching commits (not started or still in progress)
- **Unplanned work** -- commits that don't match any planned story (bugs, tech debt, ad-hoc requests)

Flag open PRs separately -- work in review is not the same as work that shipped.

### Step 4: Generate the report

Use the same format as [`/sprint-report`](../SKILL.md):

---

## Iteration Report -- (Date range)

**Source:** Generated from GitHub commits and merged PRs

### Summary
(2-3 sentences: what we accomplished and the key takeaway. This is the part the user should write or heavily edit -- commits tell you *what*, not *why*.)

### Delivered
- (Item 1 -- described in user-facing terms. Reference: PR #X, Story #Y)
- (Item 2)
- (Item 3)

### Carried Over
- (Story 1 -- no matching commits found. Why: (ask the user -- was this deprioritized, blocked, or still in progress?))
- (None -- if everything planned was shipped)

### Unplanned Work
- (Item 1 -- commits that don't match planned stories. Describe what it was and why it happened if known.)
- (None -- if all work was planned)

### Key Learnings
(The user fills this in -- commits don't capture learnings. Prompt them for: research findings, technical discoveries, process insights.)

### Next Iteration Preview
(Current plan -- what the team intends to work on next week.)

### Risks & Needs
(Specific, actionable -- what could slow the team down and what's needed from stakeholders.)

---

### Step 5: Review and enrich

Ask the user:
- Are the delivered items accurate? (Is everything listed actually deployed, not just merged?)
- For carried-over items: what happened? (Deprioritized? Blocked? Underestimated?)
- Any unplanned work that's missing? (Not all work shows up in commits -- meetings, research, design reviews.)
- What were the key learnings this iteration? (The most valuable part of the report, and the part commits can't provide.)
- Does the summary narrative reflect what actually mattered this week?

Adjust based on feedback.

## Writing guidelines

- **Commits tell you *what* shipped, not *why* it matters** -- the user adds the narrative, the strategic framing, and the "so what." Don't try to infer intent from commit messages.
- **Terse commits need enrichment** -- if commit messages are one-liners like "fix bug" or "update styles," cross-reference with PR descriptions or ticket data for context.
- **Don't claim credit for open PRs** -- work in review is not delivered. List it separately if relevant, but don't include it in the "Delivered" section.
- **Group related commits** -- 15 commits that all touch the same feature should be one delivered item, not 15 bullet points.
- **User-facing language** -- "Users can now export reports as PDF" is better than "Merged PR #412: add pdf-export endpoint."
- **Unplanned work isn't bad** -- don't frame it judgmentally. Sometimes unplanned work (bug fixes, production issues) is the most important thing the team did.

## Related skills

- [`/sprint-report`](../SKILL.md) -- the manual version, for when commits aren't the right data source

## Output location

Present the report as formatted text in the conversation for the user to share via email, Slack, or their preferred channel.
