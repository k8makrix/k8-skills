# Data governance playbook template

## Step 2: Ownership model

```
## Data Governance Playbook -- {{org/team}}, {{date}}

### Ownership model

#### RACI for data governance

| Activity | Data owner | Data steward | Data consumer | Engineering |
|----------|-----------|-------------|--------------|-------------|
| Define what data to collect | A/R | C | I | C |
| Set naming conventions | A | R | I | C |
| Monitor data quality | I | A/R | I | C |
| Approve schema changes | A/R | C | I | R |
| Handle access requests | I | A/R | I | C |
| Investigate data issues | I | R | I | A |
| Retire/archive old data | A | R | I | R |

#### Role definitions

| Role | Who fills it | Responsibilities |
|------|-------------|-----------------|
| **Data owner** | (Product manager, business lead) | Decides what data exists and why. Approves changes. Accountable for data serving its business purpose. |
| **Data steward** | (Ops lead, senior analyst, PM) | Day-to-day data quality. Enforces naming conventions. First responder for data issues. Does not need to write SQL. |
| **Data consumer** | (Anyone who uses the data) | Reports data quality issues. Follows naming conventions when creating records. Does not modify schema. |
| **Engineering** | (Data engineer, backend engineer) | Implements schema changes. Builds automation for quality checks. Maintains integrations. |

### Owner assignment

| Data domain | Data owner | Data steward | Notes |
|-------------|-----------|-------------|-------|
| {{domain_1}} | (name/role) | (name/role) | |
| {{domain_2}} | (name/role) | (name/role) | |
| {{domain_3}} | (name/role) | (name/role) | |
```

## Step 3: Naming conventions

```
### Naming conventions

#### Entity/object naming
| Rule | Example | Anti-pattern |
|------|---------|-------------|
| Use singular nouns for entity names | `Customer`, `Order`, `Warranty` | `Customers`, `order_data`, `WarrantyInfo` |
| Use the business domain term, not the technical term | `Membership` not `subscription_record` | Technical jargon that admins won't recognize |
| Avoid abbreviations unless universally understood | `Organization` not `Org` (unless "Org" is the company's standard term) | Inconsistent abbreviation across entities |

#### Field naming
| Rule | Example | Anti-pattern |
|------|---------|-------------|
| Use snake_case | `first_name`, `created_at` | `firstName`, `FirstName`, `first-name` |
| Boolean fields as questions | `is_active`, `has_warranty` | `active`, `warranty_flag`, `status` |
| Date fields with `_at` or `_on` suffix | `created_at`, `expires_on` | `date`, `timestamp`, `creation` |
| Avoid generic names | `shipping_address` not `address_1` | `field_1`, `custom_field`, `misc` |

#### Value naming (for enums, statuses, tags)
| Rule | Example | Anti-pattern |
|------|---------|-------------|
| Use consistent casing across all values | `Active`, `Inactive`, `Pending` | `active`, `INACTIVE`, `pending_review` |
| Use business-readable terms | `Awaiting Approval` not `pending_mgr_review` | Codes or abbreviations |
| Define the full list before launch | Document all valid values per field | "We'll add values as we need them" (leads to duplicates) |

#### Naming change process
1. Propose the change with rationale
2. Data steward reviews for consistency with existing conventions
3. If approved, update the naming convention doc and all affected records
4. Communicate the change to data consumers
```

## Step 4: Lifecycle rules

```
### Data lifecycle management

#### Record lifecycle states

| State | Definition | Who can transition | Transition rules |
|-------|-----------|-------------------|-----------------|
| **Draft** | Record created but not yet validated | Creator | Auto-created on first save |
| **Active** | Record in use, considered current | Data steward or creator | Must pass validation rules |
| **Archived** | No longer current but preserved for history | Data steward | Cannot be done if record has active dependents |
| **Deleted** | Permanently removed | Data owner only | Requires confirmation; irreversible |

#### Retention rules

| Data category | Retention period | Archive method | Deletion trigger |
|---------------|-----------------|---------------|-----------------|
| Customer records | (e.g., Active + 7 years after last activity) | (Move to archive table / Export to cold storage) | (Regulatory requirement or customer request) |
| Transaction data | (e.g., 7 years per financial regulations) | | |
| Analytics events | (e.g., 2 years rolling) | | |
| Support tickets | (e.g., 3 years after resolution) | | |

#### Stale data rules
- **Definition of stale:** Record not updated in {{n}} days/months
- **Detection:** Automated query runs weekly, flags stale records to data steward
- **Action:** Data steward reviews and either updates, archives, or confirms as current
- **Escalation:** If stale records exceed {{n}}% of total, flag to data owner for systemic review

#### PII/PHI handling
- [ ] PII fields identified and tagged in schema
- [ ] Access to PII restricted by role
- [ ] PII included in retention/deletion rules
- [ ] Right-to-delete process documented (for GDPR, CCPA compliance)
- [ ] PHI stored in compliant infrastructure with BAA (if applicable)
```

## Step 5: Quality standards

```
### Quality standards

#### Quality checks by data steward (weekly)

| Check | What to look for | Action on failure |
|-------|-----------------|------------------|
| Completeness | Required fields populated > {{n}}% | Flag to creator for remediation |
| Naming compliance | All new records follow naming conventions | Rename and notify creator |
| Duplicate detection | Exact or fuzzy matches on key fields | Merge or flag for review |
| Orphan check | Records with no parent relationship (if applicable) | Investigate; add relationship or archive |
| Freshness | Records updated within expected window | Flag stale records per lifecycle rules |

#### Quality metrics

| Metric | Target | Current | Trend |
|--------|--------|---------|-------|
| Required field completeness | > 95% | (measure) | |
| Naming convention compliance | > 90% | (measure) | |
| Duplicate rate | < 2% | (measure) | |
| Orphan rate | < 10% | (measure) | |
| Stale record rate | < 15% | (measure) | |
```

## Step 6: Access control

```
### Access control

#### Permission levels

| Level | Can view | Can create | Can edit | Can delete | Can modify schema |
|-------|---------|-----------|---------|-----------|------------------|
| Viewer | All non-restricted | No | No | No | No |
| Contributor | All non-restricted | Yes (own records) | Yes (own records) | No | No |
| Editor | All non-restricted | Yes | Yes (all records) | No | No |
| Steward | All | Yes | Yes | Archive only | Propose changes |
| Owner | All | Yes | Yes | Yes | Yes |

#### Sensitive data access
| Data classification | Who can access | Approval required |
|-------------------|---------------|------------------|
| Public | All team members | No |
| Internal | Team members + named stakeholders | No |
| Confidential | Named individuals only | Data owner approval |
| Restricted (PII/PHI) | Minimum necessary | Data owner + compliance approval |
```

## Step 7: Implementation plan

```
### Implementation plan

#### Week 1: Foundation
- [ ] Assign data owners and stewards for each domain
- [ ] Publish naming conventions (even if imperfect -- iterate later)
- [ ] Run a 30-min governance kickoff: "Here's why we're doing this and what changes"

#### Week 2-3: Cleanup
- [ ] Audit existing data against naming conventions (flag, don't fix everything at once)
- [ ] Identify and merge duplicate records in highest-traffic domains
- [ ] Set up the weekly quality check cadence for data stewards

#### Week 4: Automation
- [ ] Implement automated validation for required fields and naming rules
- [ ] Set up stale data detection report
- [ ] Create a "data request" process for schema changes

#### Ongoing
- [ ] Monthly governance review (data owner + steward): what's working, what's not
- [ ] Quarterly naming convention audit: are conventions still serving the team?
- [ ] Annual retention review: is data being archived/deleted per policy?
```
