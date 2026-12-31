# 2x2 output templates

## Item scoring (Step 3)

```
## 2x2 Prioritization -- (Context/Sprint/Roadmap Name)

**Date:** (Date)
**Axis pair:** (Impact / Effort, Impact / Feasibility, Importance / Urgency, Pain / Frequency, Value / Confidence, or Custom)
**Decision context:** (What this informs)

---

### Item Scoring

| # | Item | Horizontal axis | Vertical axis | Quadrant | Persona(s) Served |
|---|---|---|---|---|---|
| 1 | (Item name) | (H/M/L + brief rationale) | (H/M/L + brief rationale) | (Quadrant name) | (Persona names) |
| 2 | (Item name) | (H/M/L + brief rationale) | (H/M/L + brief rationale) | (Quadrant name) | (Persona names) |
```

## Matrix and placement (Step 4)

```
### 2x2 Matrix

(For Impact / Effort, the default. For Impact / Feasibility, mirror it left to right: Low Feasibility on the left, High Feasibility on the right, so Quick Wins and Fill-Ins sit on the right.)

                    High Impact
                         |
      QUICK WINS         |      BIG BETS
      (Low effort,       |      (High effort,
       high impact)      |       high impact)
       → Do first        |       → Plan and invest
                         |
  Low Effort ------------------------+------------------------ High Effort
                         |
      FILL-INS           |      MONEY PIT
      (Low effort,       |      (High effort,
       low impact)       |       low impact)
       → Do if capacity  |       → Kill
                         |
                    Low Impact

### Placement

**Quick Wins** (do first):
- (Item) -- (1-line rationale for placement)
- (Item) -- (1-line rationale)

**Big Bets** (plan and invest):
- (Item) -- (1-line rationale)

**Fill-Ins** (do if capacity allows):
- (Item) -- (1-line rationale)

**Money Pit** (kill: remove from the backlog):
- (Item) -- (1-line rationale)
```

## Action sequence (Step 5)

```
### Recommended Action Sequence

1. **(Item)** -- (Quadrant). (Why this should go first -- e.g., "Quick win that unblocks 2 downstream items.")
2. **(Item)** -- (Quadrant). (Rationale.)
3. **(Item)** -- (Quadrant). (Rationale.)

### Items Killed

- **(Item)** -- KILLED, removed from the backlog. (Why.)

### Items Deferred (only with a named condition and a date)

- **(Item)** -- Deferred until (condition), revisit on (date). Killed if nothing has changed by then.

### Uncertainty Flags

- **(Item)** -- Placement depends on (unknown factor). Recommend (investigation or experiment) before committing.
```
