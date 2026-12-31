# Service blueprint templates

## Step 2: The five layers

```
## Service Blueprint: {{Service Name}}
**Scope:** {{start point}} to {{end point}}
**Customer segment:** {{segment}}
**Date:** {{today}}

### Layer 1: Physical evidence
(What the customer sees, touches, or receives at each step -- screens, emails, documents, physical spaces)

| Step 1 | Step 2 | Step 3 | Step 4 | Step 5 |
|--------|--------|--------|--------|--------|
| {{evidence}} | {{evidence}} | {{evidence}} | {{evidence}} | {{evidence}} |

---LINE OF INTERACTION---

### Layer 2: Customer actions
(What the customer does at each step)

| Step 1 | Step 2 | Step 3 | Step 4 | Step 5 |
|--------|--------|--------|--------|--------|
| {{action}} | {{action}} | {{action}} | {{action}} | {{action}} |

---LINE OF VISIBILITY---

### Layer 3: Front-stage actions
(What employees do that the customer can see -- calls, emails, in-person interactions)

| Step 1 | Step 2 | Step 3 | Step 4 | Step 5 |
|--------|--------|--------|--------|--------|
| {{action}} | {{action}} | {{action}} | {{action}} | {{action}} |

---LINE OF INTERNAL INTERACTION---

### Layer 4: Backstage actions
(What employees do that the customer cannot see -- data entry, approvals, handoffs between teams)

| Step 1 | Step 2 | Step 3 | Step 4 | Step 5 |
|--------|--------|--------|--------|--------|
| {{action}} | {{action}} | {{action}} | {{action}} | {{action}} |

### Layer 5: Support processes
(Systems, tools, policies, and third-party services that enable the backstage)

| Step 1 | Step 2 | Step 3 | Step 4 | Step 5 |
|--------|--------|--------|--------|--------|
| {{system}} | {{system}} | {{system}} | {{system}} | {{system}} |
```

**The three lines matter:**
- **Line of interaction** separates what the customer experiences from what the organization does
- **Line of visibility** separates what the customer can see from what's hidden
- **Line of internal interaction** separates front-line employees from back-office processes

## Step 3: Failure points

```
### Failure Points

| Step | Layer | Failure mode | Frequency | Impact | Root cause |
|------|-------|-------------|-----------|--------|------------|
| {{step}} | {{layer}} | {{what goes wrong}} | High/Med/Low | High/Med/Low | {{why it happens}} |
```

## Step 4: Service metrics

```
### Service Metrics

| Metric | Current | Target | Gap |
|--------|---------|--------|-----|
| End-to-end time (customer perspective) | {{time}} | {{target}} | {{gap}} |
| Number of handoffs | {{count}} | | |
| Wait states (customer-facing) | {{count, total duration}} | | |
| Touch points requiring human intervention | {{count}} | | |
| Failure rate (service doesn't complete successfully) | {{%}} | | |
| Customer effort score (if available) | {{score}} | | |
```

## Step 5: Improvement opportunities

```
### Improvement Opportunities

**Opportunity 1: {{name}}**
- **Current state:** {{what happens today}}
- **Failure it addresses:** {{which failure point}}
- **Proposed change:** {{specific change to the blueprint}}
- **Layer affected:** {{which layer(s) change}}
- **Effort:** Low / Medium / High
- **Impact:** Low / Medium / High
- **Automation candidate?** {{Yes/No -- could AI or automation replace this step?}}

**Opportunity 2: {{name}}**
(same structure)
```

## Output format

```
# Service Blueprint: {{Service Name}}
**Scope:** {{start}} to {{end}}
**Customer:** {{segment}}
**Date:** {{today}}

## Blueprint
(Five-layer diagram from Step 2)

## Failure Points
(Table from Step 3)

## Service Metrics
(Table from Step 4)

## Improvement Opportunities
(Prioritized list from Step 5)

## Next Steps
- [ ] Validate blueprint with front-line employees
- [ ] Validate failure points with customer data
- [ ] Prioritize improvements with stakeholders
- [ ] Redesign target-state blueprint
```
