# Bounded context detail

From Step 7 of [`/event-storm`](../SKILL.md). Fill one block per bounded context.

```
### Bounded Context: {{Context Name}}

**Core domain events:** {{list of events in this context}}
**Aggregate roots:** {{the key entities that own state in this context}}
**Ubiquitous language:** {{terms specific to this context -- same word may mean different things in different contexts}}
**Context relationships:**

| Related context | Relationship type | Integration pattern |
|----------------|-------------------|-------------------|
| {{context}} | Upstream / Downstream / Conformist / Anti-corruption layer / Shared kernel | Sync API / Async event / Shared DB / File transfer |

**Ownership recommendation:** {{which team should own this context and why}}
```
