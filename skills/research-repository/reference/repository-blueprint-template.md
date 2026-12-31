# Research repository blueprint template

## Taxonomy (Step 2)

```
## Research Repository Blueprint -- (Team/product, date)

### Taxonomy

| Facet | Purpose | Example values |
|---|---|---|
| Theme | What topic area does this insight belong to? | Onboarding, Checkout, Navigation, Trust, Pricing, Collaboration |
| Product area | Which part of the product does this relate to? | (Product-specific: Dashboard, Mobile app, API, Admin panel) |
| User segment | Which users does this apply to? | (Persona names or segments: New users, Power users, Enterprise admins) |
| Research method | How was this insight gathered? | Interview, Usability test, Survey, Analytics, Support tickets, Competitive analysis, Observational study / contextual inquiry |
| Confidence | How strong is the evidence? | Strong (3+ sources), Moderate (1-2 sources), Emerging (single signal) |
```

## Nugget format and quality criteria (Step 3)

```
### Nugget format

Each nugget follows this structure (matching the /interview-synthesis Research Nuggets format):

| Field | Description | Example |
|---|---|---|
| Nugget ID | Unique identifier | NUG-2026-047 |
| Insight | One-sentence finding, stated as a fact | "New users don't understand what the product does until they complete their first project." |
| Quote | Verbatim participant quote that grounds the insight | "I signed up but I still didn't get it until I actually made something." |
| Interpretation | What this means for the product or business | This suggests onboarding should be task-oriented, not feature-touring. First-project completion is the activation metric. |
| Source | Study name, date, participant ID | Onboarding interviews, 2026-03, P04 |
| Tags | Taxonomy values | Theme: Onboarding; Segment: New users; Method: Interview; Confidence: Strong |
| Linked decisions | What product decisions this informed | Redesigned onboarding flow (Q2 2026), Activation metric change |
| Status | Current relevance | Active / Superseded / Archived |

### Nugget quality criteria
- **Insight must be falsifiable.** "Users want a better experience" is not a nugget. "Users abandon setup when asked for billing before seeing value" is.
- **Quote is mandatory.** No quote means no evidence. Use "[paraphrased]" only if verbatim wasn't captured.
- **One insight per nugget.** If a finding contains two distinct ideas, split into two nuggets.
- **Interpretation must include "so what."** Why should anyone care about this insight? What should change?
```

## Connection rules (Step 4)

```
### Connection rules

**Nugget-to-nugget connections:**
- **Supports:** Another nugget provides corroborating evidence from a different source or method
- **Contradicts:** Another nugget provides conflicting evidence (flag for further research)
- **Extends:** Another nugget adds nuance or context to this finding

**Nugget-to-artifact connections:**
- **Informed:** Links to product decisions, designs, or features this insight influenced
- **Sourced from:** Links to the full study report, synthesis doc, or readout
- **Referenced in:** Links to presentations, PRDs, or strategy docs that cited this insight

**Connection triggers:**
- When adding a new nugget, search existing nuggets for the same theme + segment combination. Flag potential supports/contradicts.
- When a product decision is made, link it to the nuggets that informed it.
- When a nugget is cited in a document, add a "Referenced in" connection.

**Contradiction protocol:**
When two nuggets contradict each other:
1. Note both with a "Contradicts" connection
2. Compare confidence levels and recency
3. If unresolved, flag as a research question for `/research-prioritize`
```

## Governance (Step 5)

```
### Governance

**Contribution rules:**
| Who | Contributes what | When |
|---|---|---|
| Researcher / PM | New nuggets from studies | Within 1 week of study completion |
| Anyone | Nuggets from ad-hoc signals (support tickets, sales calls, analytics) | As encountered |
| Repository owner | Taxonomy updates, deduplication, archival | Monthly review |

**Quality review:**
- New nuggets reviewed by (role) within (timeframe) before marked Active
- Review checks: Is the insight falsifiable? Is the quote real? Are tags accurate? Is confidence rated honestly?

**Freshness rules** (rule-of-thumb bands; tune to how fast your product changes):
| Age | Action |
|---|---|
| < 6 months | Active -- cite freely |
| 6-12 months | Review -- still valid? Check against recent data |
| 12+ months | Archive candidate -- mark Archived unless revalidated |
| Superseded | Mark Superseded with link to newer nugget |

**Repository owner:** (Name/role -- one person accountable for repository health)
**Review cadence:** Monthly 30-min review to deduplicate, archive stale nuggets, update taxonomy
**Onboarding:** New team members get a 15-min walkthrough of the repository during onboarding
```
