# MoSCoW templates

## Categorization (Step 3)

```
## MoSCoW Prioritization -- (Release/Phase/Sprint Name)

**Date:** (Date)
**Scope boundary:** (What this covers)
**Success criteria:** (What "done" looks like for this release)

---

### Category Definitions (for this scope)

- **Must Have** -- Without this, the release fails or is not viable. Non-negotiable.
- **Should Have** -- Important and expected, but the release can ship without it. Plan to include; cut only under pressure.
- **Could Have** -- Desirable if capacity allows. Improves the release but doesn't define it.
- **Won't Have (this time)** -- Explicitly out of scope for this release. Acknowledged and deferred -- not forgotten.

---

### Must Have

| # | Item | Rationale | Persona(s) Served |
|---|---|---|---|
| 1 | (Item) | (Why this is non-negotiable -- what breaks without it) | (Persona names) |
| 2 | (Item) | (Rationale) | (Persona names) |

**Estimated effort for all Must Haves:** (Rough total -- this should be ≤60% of available capacity, DSDM's limit, to leave room for surprises)

### Should Have

| # | Item | Rationale | What we lose if cut |
|---|---|---|---|
| 1 | (Item) | (Why this is important but not essential) | (Impact of deferral) |
| 2 | (Item) | (Rationale) | (Impact) |

**Estimated effort for all Should Haves:** (Rough total)

### Could Have

| # | Item | Rationale | Trigger to include |
|---|---|---|---|
| 1 | (Item) | (Why this is desirable) | (What would make us pull this in -- e.g., "if Must Haves complete early") |
| 2 | (Item) | (Rationale) | (Trigger) |

### Won't Have (this time)

| # | Item | Rationale | When to revisit |
|---|---|---|---|
| 1 | (Item) | (Why this is deferred -- not "unimportant", but "not now") | (Suggested revisit point) |
| 2 | (Item) | (Rationale) | (Revisit point) |
```

## Balance check (Step 4)

```
### Balance Check

- **Must Haves should be ≤60% of capacity** (DSDM's rule: https://www.agilebusiness.org/dsdm-project-framework/moscow-prioritisation.html). If Must Haves consume all capacity, there's no room for reality. Current: (X)% of estimated capacity.
- **Must Haves should map to success criteria.** Every Must Have should connect to a stated success criterion. Any that don't may be misclassified.
- **Won't Haves should be explicit, not hidden.** If stakeholders expect something that's a Won't Have, flag the misalignment now.
- **Should Haves are the negotiation zone.** In a scope crunch, these are what you discuss cutting -- make sure the team agrees on the "What we lose if cut" column.

### Potential Misclassifications

- (Item) -- Currently (category), but (reason it might belong elsewhere). Recommend: (action to resolve).
```

## Scope summary (Step 5)

```
### Scope Summary

**In scope (Must + Should):** (Count) items, ~(effort estimate)
**Stretch (Could):** (Count) items, ~(effort estimate)
**Deferred (Won't):** (Count) items -- revisit (when)

**Key tradeoff:** (The most important thing stakeholders should understand about what's in vs. out.)

**Risk if Must Haves expand:** (What happens if Must Haves grow during delivery -- which Should Haves get cut first?)
```
