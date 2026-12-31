# ADR template

## ADR-{{NNN}}: {{decision-title}}

**Date:** {{date}}
**Status:** Proposed | Accepted | Deprecated | Superseded by ADR-{{NNN}}
**Deciders:** {{names-and-roles}}
**Context source:** {{links-to-prior-discussion}}

### Context

{{What is the issue that motivates this decision? What forces are at play -- technical, business, team, timeline? Be specific about the situation, not generic.}}

### Decision drivers

- {{Driver 1 -- e.g., "Must handle 10x current traffic without re-architecting"}}
- {{Driver 2 -- e.g., "Team has deep experience with PostgreSQL but not Cassandra"}}
- {{Driver 3 -- e.g., "Compliance requires data residency in EU region"}}

### Considered alternatives

**Option A: {{name}}**
- Pros: {{specific advantages}}
- Cons: {{specific disadvantages}}
- Effort: {{S/M/L/XL}}
- Risk: {{what could go wrong}}
- Reversibility: {{Easy / Hard / Irreversible}}

**Option B: {{name}}**
- Pros: {{specific advantages}}
- Cons: {{specific disadvantages}}
- Effort: {{S/M/L/XL}}
- Risk: {{what could go wrong}}
- Reversibility: {{Easy / Hard / Irreversible}}

**Option C: {{name}}** *(if applicable)*
- Pros: / Cons: / Effort: / Risk: / Reversibility:

### Decision

We will use **{{chosen option}}** because {{rationale tied directly to decision drivers and trade-off analysis}}.

### Consequences

**Positive:**
- {{what improves}}

**Negative:**
- {{what trade-offs are accepted}}

**Neutral:**
- {{what changes without clear valence}}

### Follow-up actions

| Action | Owner | Deadline |
|--------|-------|----------|
| {{specific task}} | {{person-or-role}} | {{date}} |

### Revisit triggers

- {{Condition that should trigger re-evaluation of this decision}}
- {{e.g., "If latency exceeds 200ms p99 under the new architecture"}}
