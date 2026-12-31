# /beta-to-ga-plan templates

## Step 2: Evaluate beta success metrics

```
## Beta Assessment -- {{feature}}, {{date}}

### Success criteria evaluation

| Criterion | Target | Actual | Met? | Notes |
|-----------|--------|--------|------|-------|
| Adoption | (e.g., 30% of eligible accounts activated) | (actual %) | Y/N | |
| Usage depth | (e.g., median {{n}} objects per account) | (actual) | Y/N | |
| Value signal | (e.g., % of objects with relationships > 0) | (actual %) | Y/N | (Orphaned objects = low value signal) |
| Retention | (e.g., % of beta users still active after 30/60/90 days) | (actual %) | Y/N | |
| Satisfaction | (e.g., NPS, CSAT, or qualitative feedback sentiment) | (actual) | Y/N | |
| Integration | (e.g., % connecting to at least one other system) | (actual %) | Y/N | |
| Support load | (e.g., tickets per active beta user trending down) | (actual) | Y/N | |

### Beta readiness verdict

- [ ] **Ready for GA** -- all criteria met, architecture is GA-ready
- [ ] **Ready with conditions** -- most criteria met, specific issues to resolve before GA
- [ ] **Needs another beta cycle** -- significant gaps in adoption, value, or architecture
- [ ] **Pivot required** -- beta feedback suggests the feature concept needs rethinking
```

## Step 3: Plan the migration path

```
### Migration strategy

#### Architecture assessment
| Question | Answer |
|----------|--------|
| Is the beta built on the GA architecture? | Y/N |
| If no, what changes between beta and GA? | (Schema changes, API changes, data model changes) |
| Can beta data be migrated automatically? | Y/N/Partial |
| Is there a backward-compatible upgrade path? | Y/N |
| What breaks for beta users during migration? | (List breaking changes) |

#### Migration approach: {{chosen approach}}

| Approach | When to use | Risk level |
|----------|------------|-----------|
| **In-place upgrade** | Beta and GA share the same architecture; changes are additive | Low |
| **Parallel migration** | GA is a new system; beta users migrate their data to GA | Medium |
| **Hard cutover** | Beta is deprecated on a date; all users move to GA | High |
| **Gradual rollout** | GA rolls out to new users first; beta users migrate in waves | Low-Medium |

#### Migration plan

| Phase | Action | Timeline | Affected users | Rollback plan |
|-------|--------|----------|---------------|---------------|
| 1 | (Prepare GA environment) | (date range) | None | N/A |
| 2 | (Migrate early adopter wave) | (date range) | (n users) | (How to revert if migration fails) |
| 3 | (Migrate remaining beta users) | (date range) | (n users) | (How to revert) |
| 4 | (Deprecate beta environment) | (date) | All | (Grace period before full removal) |
```

## Step 4: Define the deprecation strategy

```
### Deprecation plan

| Decision | Answer |
|----------|--------|
| Will the beta version coexist with GA? | For how long? |
| What's the deprecation timeline? | (Date or milestone) |
| What happens to beta-only features not in GA? | (Migrated / Dropped / Backlogged) |
| How will beta users be notified? | (In-app / Email / Account manager / All) |
| Is there a grace period for migration? | (Duration) |
| What support is available during transition? | (Dedicated migration support? Documentation? Self-serve tools?) |

### Communication timeline

| Timing | Audience | Message | Channel |
|--------|----------|---------|---------|
| GA - 60 days | Beta users | "GA is coming. Here's what changes and how to prepare." | Email + in-app |
| GA - 30 days | Beta users | "Migration guide available. Here's your timeline." | Email + account manager |
| GA - 7 days | Beta users | "Final reminder. Migration support available." | Email + in-app banner |
| GA day | All users | "Feature X is now generally available." | Blog + email + in-app + docs |
| GA + 30 days | Remaining beta users | "Beta environment will be deprecated on {{date}}." | Email + account manager |
| Beta end | Beta users | "Beta is now closed. All users on GA." | In-app redirect |
```

## Step 5: Build the launch readiness checklist

```
### GA launch readiness

#### Product readiness
- [ ] All P0 beta bugs resolved
- [ ] GA feature set documented and approved by product leadership
- [ ] Performance testing complete (GA load, not beta load)
- [ ] Security review complete (especially if data model or access patterns changed)
- [ ] Accessibility review complete

#### Data readiness
- [ ] Migration scripts tested on representative beta data
- [ ] Data validation rules in place for GA schema
- [ ] Rollback procedure tested (can we revert a migration?)
- [ ] Data quality baseline established for post-launch comparison

#### Documentation readiness
- [ ] User-facing docs updated for GA (not beta docs with edits)
- [ ] Admin configuration guide written (step-by-step, with screenshots)
- [ ] API documentation updated with GA endpoints and deprecation notices
- [ ] Migration guide published for beta users

#### Support readiness
- [ ] Support team trained on GA differences from beta
- [ ] Known issue list published internally
- [ ] Escalation path defined for migration failures
- [ ] FAQ prepared for common beta-to-GA questions

#### Go-to-market readiness
- [ ] Pricing confirmed (if beta was free and GA is paid)
- [ ] Sales team briefed on GA capabilities and positioning
- [ ] Customer success prepared for beta user outreach
- [ ] Launch blog post / announcement drafted
```
