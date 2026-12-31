# Migration plan templates

## Step 2: Select the migration pattern

```
### Migration pattern evaluation -- {{system}}, {{date}}

| Pattern | Description | Best when | Risk level | Duration |
|---------|-----------|-----------|-----------|----------|
| **Strangler Fig** | Incrementally replace old with new, routing traffic gradually | Large systems, many consumers, low downtime tolerance | Low | Weeks to months |
| **Parallel Run** | Run old and new simultaneously, compare outputs, switch when confident | Data integrity is critical, complex business logic | Low-Medium | Weeks to months |
| **Blue-Green** | Stand up complete new environment, switch all traffic at once | Infrastructure migrations, stateless services | Medium | Days to weeks |
| **Big Bang** | Replace everything at once during a maintenance window | Small scope, acceptable downtime, simple dependencies | High | Hours to days |
| **Trickle Migration** | Move data/traffic incrementally by segment (by customer, region, entity type) | Large data sets, heterogeneous consumers | Low | Weeks to months |

**Selected pattern:** {{pattern}}
**Rationale:** (why this pattern fits the constraints and risk tolerance)
**Rejected alternatives:** (which patterns were considered and why they don't fit)
```

## Step 3: Map dependencies and blast radius

```
### Dependency map

| Dependent | Type | Coupling | Impact if migration breaks | Notification needed |
|-----------|------|---------|--------------------------|-------------------|
| (service/team/integration) | Direct consumer / Indirect / Data reader | Tight / Loose | (what happens?) | (who needs to know, when?) |

### Blast radius assessment
- **Direct impact:** (systems that will stop working if migration fails)
- **Indirect impact:** (systems that may degrade or produce incorrect results)
- **Data impact:** (risk of data loss, corruption, or inconsistency)
- **Customer impact:** (who sees what during migration and during failure)
```

## Step 4: Design the data migration (if applicable)

```
### Data migration plan

**Volume:** (rows, GB, number of records)
**Migration approach:** (bulk export/import, streaming replication, dual-write, CDC)

**Validation strategy:**
| Check | Method | Tolerance | Action if failed |
|-------|--------|-----------|-----------------|
| Row count match | COUNT(*) comparison | 0% tolerance | STOP -- investigate |
| Data integrity | Checksum or sample comparison | (acceptable error rate) | (action) |
| Referential integrity | FK validation on target | 0% tolerance | STOP -- investigate |
| Business logic validation | Run known-output queries on both | Exact match | STOP -- investigate |

**Handling the gap:**
- How do you handle writes to the old system during migration?
- (Dual-write / queue and replay / maintenance window / CDC stream)
```

## Step 5: Define the rollback strategy

```
### Rollback plan

**Rollback trigger:** (what conditions trigger a rollback?)
- (e.g., "Error rate > 1% on migrated traffic")
- (e.g., "Data validation fails on > 0.1% of records")
- (e.g., "Customer-reported issues within first 30 minutes")

**Rollback procedure:**
1. (Step-by-step: what to do, in what order, who does it)
2. (Include estimated time for each step)
3. (Include verification after rollback)

**Rollback window:** (how long after cutover can we still roll back?)
**What makes rollback impossible:** (at what point is rollback no longer viable? Why?)

**Rollback testing:** (when and how will the rollback procedure be tested before the real migration?)
```

## Step 6: Build the cutover plan

```
### Cutover checklist

**Pre-cutover (T minus 1 week):**
- [ ] All data migration validation passing
- [ ] Rollback procedure tested
- [ ] Communication sent to affected teams/customers
- [ ] Monitoring dashboards configured for migration-specific metrics
- [ ] On-call schedule confirmed for cutover window
- [ ] Runbook reviewed and updated

**Cutover (T zero):**
- [ ] (Step 1: specific action -- who, what, expected duration)
- [ ] (Step 2: verification check -- what to look for)
- [ ] (Step 3: traffic shift -- how much, how fast)
- [ ] (Step 4: monitoring checkpoint -- what metrics to watch, for how long)
- [ ] (Step 5: go/no-go decision point -- criteria for proceeding vs. rolling back)

**Post-cutover (T plus 1 hour / 1 day / 1 week):**
- [ ] Error rates within normal bounds
- [ ] Performance metrics stable
- [ ] Data consistency checks passing
- [ ] Old system decommission scheduled (don't rush this)
- [ ] Retrospective scheduled
```

## Step 7: Communication plan

```
### Communication plan

| Audience | Message | When | Channel | Owner |
|----------|---------|------|---------|-------|
| Engineering teams | Migration plan + timeline + what they need to do | T minus 2 weeks | (Slack/email/meeting) | (who) |
| Customer-facing teams | What customers might see, FAQ for support | T minus 1 week | (channel) | (who) |
| Customers (if needed) | Maintenance window, expected impact, what to do if issues | T minus 3 days | (email/status page) | (who) |
| Leadership | Status update, risk summary, go/no-go | T minus 1 day | (channel) | (who) |
| All | Cutover started / completed / issues | T zero | (status page/Slack) | (who) |
```

## Step 8: Define success criteria

```
### Success criteria

**Migration is successful when:**
- [ ] All data validated and reconciled (from Step 4 checks)
- [ ] Error rate at or below pre-migration baseline for 48 hours
- [ ] Performance metrics at or below pre-migration latency for 48 hours
- [ ] No customer-reported issues related to migration for 1 week
- [ ] Old system safely decommissioned (or decommission scheduled)

**Monitoring during migration:**
| Metric | Pre-migration baseline | Alert threshold | Dashboard |
|--------|----------------------|-----------------|-----------|
| (error rate) | (current value) | (threshold) | (link) |
| (latency p99) | (current value) | (threshold) | (link) |
| (data consistency) | 100% | < 99.9% | (link) |
```
