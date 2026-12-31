# Schema design templates

## Step 2: Entity catalog

```
## Entity catalog -- {{product/domain}}, {{date}}

### Entity: {{entity_name}}

| Attribute | Value |
|-----------|-------|
| Description | (What this entity represents in the business domain) |
| Ownership | (Who creates/manages instances of this entity?) |
| Lifecycle | (Created when? Updated how? Archived or deleted?) |
| Cardinality | (Expected number of instances -- tens, hundreds, thousands, millions?) |
| System vs. custom | (Is this a fixed system entity or user-defined?) |

#### Fields

| Field name | Type | Required? | Default | Constraints | Notes |
|------------|------|-----------|---------|-------------|-------|
| {{field}} | (text/number/date/boolean/enum/relation/file) | Y/N | (value or none) | (max length, range, unique, format) | (business rule or display note) |
```

## Step 3: Relationship map

```
### Relationship map

| Parent | Child | Type | Cardinality | Cascade behavior | Notes |
|--------|-------|------|-------------|-----------------|-------|
| {{entity_a}} | {{entity_b}} | (belongs-to / has-many / many-to-many / lookup) | (1:1 / 1:N / N:M) | (cascade delete / nullify / restrict) | (business rule) |

### Relationship patterns observed

- **Hub entity:** (Which entity is the center of gravity? Most relationships radiate from it.)
- **Orphan risk:** (Which entities could exist without a parent? Is that valid or a data quality issue?)
- **Circular references:** (Any entity that references itself or creates loops? How handled?)
```

## Step 4: Admin configuration design

```
### Admin configuration design

#### What admins can do
| Action | Complexity | Guard rails needed |
|--------|-----------|-------------------|
| Create new object types | (Simple/Medium/Complex) | (Template gallery? Naming rules? Field limits?) |
| Add fields to objects | (Simple/Medium/Complex) | (Type picker? Validation preview? Required field warnings?) |
| Define relationships | (Simple/Medium/Complex) | (Visual connector? Relationship type explainer? Cardinality limits?) |
| Set field validation | (Simple/Medium/Complex) | (Regex builder? Range picker? Preview of error messages?) |

#### Progressive disclosure
- **Level 1 (getting started):** Pre-built templates for common use cases. Admin picks a template, customizes field names.
- **Level 2 (intermediate):** Admin creates objects from scratch, adds fields, sets basic validation.
- **Level 3 (advanced):** Admin defines relationships, computed fields, conditional logic, API access.

#### Terminology decisions
| Technical term | Admin-friendly alternative | Rationale |
|---------------|--------------------------|-----------|
| (e.g., "Entity") | (e.g., "Object" or "Record type") | (Users recognize "object" from Salesforce/Zendesk) |
| (e.g., "Foreign key") | (e.g., "Related record" or "Linked to") | (Removes database jargon) |
| (e.g., "Cardinality") | (e.g., "How many can be linked?") | (Question format is more intuitive) |
```

## Step 5: Scenario validation

```
### Scenario validation

| Scenario | Entities involved | Relationships used | Works? | Gap |
|----------|------------------|-------------------|--------|-----|
| {{scenario_1}} | (list) | (list) | Y/N | (What's missing?) |
| {{scenario_2}} | (list) | (list) | Y/N | (What's missing?) |
| {{scenario_3}} | (list) | (list) | Y/N | (What's missing?) |

### Edge cases checked
- [ ] Can the model handle the simplest possible use case without over-engineering?
- [ ] Can it scale to the most complex expected use case without breaking?
- [ ] What happens when an entity is deleted that has dependents?
- [ ] How does the model handle versioning or schema changes after data exists?
- [ ] Can the model support multi-tenancy if needed?
```

## Step 6: Schema design document

```
# Schema Design: {{product/domain}}
Date: {{date}}
Author: {{author}}

## Summary
(2-3 sentences: what this model does, who it serves, key design decisions)

## Entity catalog
(From Step 2)

## Relationship map
(From Step 3 -- include a visual diagram if possible)

## Admin configuration
(From Step 4 -- only if applicable)

## Validation scenarios
(From Step 5)

## Migration notes
(If replacing an existing model: what changes, what's backward-compatible, what breaks)

## Open questions
- (Unresolved design decisions for the team to discuss)
```
