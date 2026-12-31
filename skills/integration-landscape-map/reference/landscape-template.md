# Integration landscape map templates

Used by Steps 2-6 of [`/integration-landscape-map`](../SKILL.md). Fill one block per step, in order.

## Step 2: System inventory

```
## Integration Landscape -- {{product/ecosystem}}, {{date}}

### System inventory

| System | Category | Role in ecosystem | Data owned | Integration method | Owner | Criticality |
|--------|----------|-------------------|-----------|-------------------|-------|-------------|
| {{system_1}} | (CRM/Analytics/Support/Billing/Warehouse/Custom) | (Source of truth for X / Consumer of Y / Processor of Z) | (What data lives here?) | (API/Webhook/ETL/Manual/File sync) | (Team/Person) | (Critical/Important/Nice-to-have) |
| {{system_2}} | | | | | | |
| {{system_3}} | | | | | | |
```

## Step 3: Data flows

For each integration, document how data moves:

```
### Data flow map

| Source | Destination | Data transferred | Direction | Frequency | Latency | Trigger |
|--------|-------------|-----------------|-----------|-----------|---------|---------|
| {{system_a}} | {{system_b}} | (What fields/records move?) | (One-way / Bidirectional) | (Real-time / Hourly / Daily / On-demand) | (Seconds / Minutes / Hours) | (Event / Schedule / Manual) |

### Flow patterns

**Push flows** (source sends data when events occur):
- (list)

**Pull flows** (destination requests data on schedule):
- (list)

**Bidirectional sync** (both systems read and write):
- (list -- flag conflict resolution approach)

**Manual flows** (human copies data between systems):
- (list -- these are automation candidates)
```

## Step 4: Dependency analysis

```
### Dependency analysis

#### Source-of-truth map
| Data entity | Source of truth | Consumers | Conflict risk |
|------------|----------------|-----------|---------------|
| {{entity}} | (Which system is authoritative?) | (Which systems read this data?) | (What happens if consumers have stale data?) |

#### Single points of failure
| Integration | What breaks if it fails | Detection method | Recovery time |
|-------------|----------------------|-----------------|---------------|
| {{integration}} | (Impact on user workflow) | (Alert? Manual check? User complaint?) | (Minutes / Hours / Days / Unknown) |

#### Data transformation points
| Step | Source format | Target format | Transformation | Risk |
|------|-------------|---------------|---------------|------|
| {{step}} | (Schema/format in source) | (Schema/format in target) | (Mapping, conversion, enrichment) | (Data loss, type mismatch, encoding issues) |
```

## Step 5: Gap assessment

```
### Gap assessment

#### Missing integrations
| Gap | User impact | Current workaround | Priority | Effort to close |
|-----|------------|-------------------|----------|----------------|
| (Systems that should be connected but aren't) | (How does this affect the user's workflow?) | (Spreadsheet? Manual copy? Duplicate entry?) | P0/P1/P2 | S/M/L |

#### Weak integrations
| Integration | Issue | User impact | Fix |
|-------------|-------|------------|-----|
| (Existing connections that don't work well) | (Stale data? Missing fields? No error handling?) | (How does this affect the user?) | (Specific improvement) |

#### Over-engineered integrations
| Integration | Issue | Recommendation |
|-------------|-------|---------------|
| (Connections that are more complex than needed) | (Why is this over-built?) | (Simplify by...) |
```

## Step 6: Integration roadmap

```
### Integration roadmap

| Priority | Action | Systems affected | User impact | Effort | Dependencies |
|----------|--------|-----------------|------------|--------|--------------|
| P0 | (Fix broken critical flow) | (list) | (What user workflow unblocks?) | S/M/L | (What needs to happen first?) |
| P1 | (Close highest-impact gap) | (list) | (What user workflow improves?) | S/M/L | |
| P2 | (Improve weak integration) | (list) | (What gets faster/more reliable?) | S/M/L | |

### Quick wins
- (Small changes with visible user impact)

### Strategic investments
- (Larger changes that fundamentally improve the ecosystem)
```
