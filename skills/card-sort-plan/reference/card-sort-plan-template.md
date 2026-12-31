# Card sort plan template

## Sort type selection (Step 2)

```
## Card Sort Plan -- (Domain/product, date)

### Sort type selection

| Type | When to use | Tradeoffs |
|---|---|---|
| **Open sort** | No existing IA, or starting from scratch. Want to discover how users naturally group content. | Richer insights, harder to analyze, more time per participant. |
| **Closed sort** | Existing categories. Want to validate whether users can place content into your proposed structure. | Faster, easier analysis, but won't reveal alternative mental models. |
| **Hybrid sort** | Have proposed categories but want to see if users would add, merge, or rename them. | Best of both, moderate analysis effort. |

**Selected type:** (Open / Closed / Hybrid)
**Rationale:** (Why this type fits the research question)
```

## Card list (Step 3)

```
### Card list

**Total cards:** (Target 30-50, per NN/g. Over 50 causes fatigue and a large Miscellaneous pile. Under 20 is too few for meaningful patterns, a rule of thumb.)

| # | Card label | Description (shown to participant) | Source |
|---|---|---|---|
| 1 | (Item name -- use language users would use, not internal jargon) | (Optional clarifying text if the label is ambiguous) | (Feature, page, help article, etc.) |
| 2 | | | |
| 3 | | | |
```

## Proposed categories, closed or hybrid only (Step 3)

```
### Proposed categories (closed/hybrid only)

| # | Category name | Description |
|---|---|---|
| 1 | (Category label) | (What belongs here) |
| 2 | | |

**Rules:**
- (Can participants create new categories? -- hybrid only)
- (Can participants rename categories? -- hybrid only)
- (Can a card go into multiple categories? Typically no.)
```

## Facilitation approach and moderated session guide (Step 4)

```
### Facilitation approach

| Parameter | Detail |
|---|---|
| Format | Moderated / Unmoderated |
| Setting | Remote / In-person |
| Tool | (Optimal Workshop, UserZoom, Miro, Figma, physical index cards) |
| Participants | (At least 15 for qualitative open sorts, per Nielsen. At least 30 for closed sorts or any sort reported as percentages, per NN/g.) |
| Session length | (Moderated: 30-45 min. Unmoderated: 15-25 min.) |
| Incentive | (Appropriate for session length) |

### Moderated session guide (if applicable)

**Introduction (3 min):**
- "We're trying to understand how you think about [domain]. There are no right or wrong answers."
- "I'm going to show you [N] cards. Each card has a [feature/page/topic] on it."
- (Open sort) "Group the cards in whatever way makes sense to you, then name each group."
- (Closed sort) "Place each card into the category where you'd expect to find it."
- (Hybrid) "Place cards into the categories provided. If a card doesn't fit, you can create a new category."

**During the sort (20-30 min):**
- Let the participant work silently for the first few minutes
- If they pause: "Tell me what you're thinking right now."
- If they struggle with a card: "Where would you go looking for this?"
- Note cards that take a long time to place -- these signal IA friction
- Note cards placed confidently -- these signal strong mental models

**After the sort (5-10 min):**
- "Walk me through your groups. Why did you put these together?"
- "Were any cards hard to place? Which ones?"
- "Are there any groups you'd want to split or merge?"
- (Closed sort) "Were any categories confusing? Would you rename them?"
- "If you were looking for [specific card], where would you go first?"
```

## Analysis plan and confidence assessment (Step 5)

```
### Analysis plan

**For open sorts:**

1. **Standardize group labels** -- Participants will name groups differently. Cluster similar group names. (e.g., "Account stuff," "My settings," and "Profile" might all mean the same thing.)
2. **Build a similarity matrix** -- For each pair of cards, calculate how often they were grouped together. Higher similarity = stronger association.
3. **Generate a dendrogram** -- Hierarchical cluster analysis showing which cards naturally cluster. Cut the dendrogram at different levels to explore possible category structures.
4. **Identify outlier cards** -- Cards with low similarity to everything indicate items that don't fit the current mental model or need their own home.

**For closed sorts:**

1. **Calculate placement rates** -- For each card, what percentage of participants placed it in each category? As a rule of thumb, not a published cut-off: 70%+ agreement = strong signal. Under 50% = the card or category needs work.
2. **Identify mismatches** -- Cards where the "correct" category isn't the most popular choice.
3. **Find confused pairs** -- Categories that participants frequently mix up suggest overlap or poor labeling.

**For hybrid sorts:**

1. **Analyze both dimensions** -- Closed placement rates for existing categories + open analysis for new categories participants created.
2. **Evaluate new categories** -- Did multiple participants create similar new categories? This signals a gap in the proposed IA.
3. **Category rename patterns** -- Did participants rename existing categories? What language did they use?

### Confidence assessment

(The 50% and 70% bands are rules of thumb, not published cut-offs.)

| Signal | Interpretation |
|---|---|
| 70%+ participants group two cards together | Strong association -- keep them together in IA |
| 50-70% agreement | Moderate association -- consider grouping, but test further |
| Under 50% agreement | Weak or no association -- separate placement likely fine |
| Card placed in 3+ categories evenly | Card label is ambiguous, or the item belongs in multiple contexts |
| Category consistently underused | Category may be unnecessary or poorly named |
```

## From sort results to IA recommendations (Step 6)

```
### From sort results to IA recommendations

After analysis, produce:

1. **Proposed category structure** -- Based on cluster analysis (open) or validated placement (closed)
2. **Labeling recommendations** -- Use participant language, not internal jargon. Note where participant labels differ from current labels.
3. **Problem areas** -- Items with low agreement, categories with overlap, content that participants couldn't place
4. **Next steps:**
   - Tree test the proposed IA to validate findability (before building)
   - A/B test navigation labels if two strong candidates emerged
   - Use `/usability-test-plan` to test the full IA with realistic tasks
```
