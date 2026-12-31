---
name: data-model-design
description: >-
  Design entities, fields, relationships and admin configuration for a schema
  non-technical users can understand and extend. Use when defining a core data
  model before building UI, or a configurable platform where admins create
  custom objects. Triggers: "data model", "schema design", "entity
  relationships", "custom objects", "admin-friendly schema".
status: stable
updated: 2026-12-24
category: Engineering
version: 1.0.0
license: MIT
distribution: public
tags: [data, architecture, engineering]
---

# /data-model-design -- Design entity relationships and admin-friendly schema for non-technical users [Stable]

Use this when building a configurable platform feature, designing a CRM or support tool data structure, or helping admins create custom objects and relationships. Also use it when a product team needs to define its core data model before building UI. You walk away with a schema design document: entity catalog, relationship map, field definitions, relationship types, naming conventions and admin configuration guidance.

> **Related skills:** Follows `/data-product-strategy`, which defines the product strategy before modeling. Use [`/data-quality-assessment`](https://k8mak.com/skills/data-quality-assessment/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) to validate an existing schema.

## You provide

- `{{domain}}`: the business problem the model serves (customer support ticketing, clinical biomarker tracking, airspace management).
- `{{primary_users}}`: who creates, configures and consumes the data: technical engineers, non-technical admins, end users, or a mix.
- `{{existing_systems}}`: systems the model must integrate with, and what data already exists.
- `{{scale}}`: how many entities, records and relationships are expected (dozens of object types or thousands).
- `{{flexibility}}`: whether the schema must be user-extensible (custom fields, custom objects) or fixed.
- `{{regulatory_constraints}}`: any PII, PHI or compliance requirements that affect what can be stored and where.
- `{{scenario_1}}`, `{{scenario_2}}`, `{{scenario_3}}`: real-world scenarios to test the model against.

## Process

### Step 1: Gather domain context

Ask for anything in **You provide** that is missing: domain and use case, primary users, existing systems, scale expectations, flexibility requirements and regulatory constraints.

### Step 2: Identify core entities

Map the domain into entities. For each, fill the entity catalog in [`reference/schema-templates.md`](reference/schema-templates.md): description, ownership, lifecycle, cardinality, system vs. custom, and a fields table (name, type, required, default, constraints, notes).

**Naming conventions:**
- Use snake_case for field names, PascalCase for entity names
- Avoid abbreviations unless universally understood in the domain
- Prefix system-managed fields (e.g., `sys_created_at`)
- Name boolean fields as questions (`is_active`, `has_warranty`)

### Step 3: Map relationships

Define how entities connect in the relationship map in `reference/schema-templates.md`: parent, child, type (belongs-to, has-many, many-to-many, lookup), cardinality (1:1, 1:N, N:M) and cascade behavior (cascade delete, nullify, restrict). Then name the patterns observed: the hub entity, orphan risk and circular references.

**Common anti-patterns to flag:**
- Orphaned records with no parent relationship
- God entities with 50+ fields (split into related entities)
- Polymorphic relationships without clear type discrimination
- Missing soft-delete patterns (hard deletes break audit trails)

### Step 4: Design for admin configuration

If non-technical users will create or modify the schema, fill the admin configuration design in `reference/schema-templates.md`: what admins can do (create object types, add fields, define relationships, set validation) with complexity and guard rails, three levels of progressive disclosure (templates, from-scratch objects, advanced relationships and logic) and terminology decisions that replace technical terms with admin-friendly ones.

### Step 5: Validate with scenarios

Test the model against `{{scenario_1}}` to `{{scenario_3}}` in the scenario validation table: entities and relationships used, whether it works, and the gap. Then run the edge-case checklist: the simplest use case without over-engineering, the most complex expected use case, deleting an entity with dependents, schema changes after data exists, and multi-tenancy if needed.

### Step 6: Produce the schema design document

Compile Steps 2-5 into the schema design document in `reference/schema-templates.md`: summary (2-3 sentences), entity catalog, relationship map (with a visual diagram if possible), admin configuration (only if applicable), validation scenarios, migration notes and open questions.

### Step 7: Review

Present the document and ask:
- Does the entity catalog match how your users think about the domain?
- Are the naming conventions something your admins would recognize?
- Which relationships feel over-engineered? Which feel under-specified?
- Is there an existing data model this needs to coexist with?

## Output contract

Present the schema design as formatted text in the conversation. Export the entity catalog and relationship map as standalone artifacts for engineering handoff.

- [ ] Every entity has description, ownership, lifecycle, cardinality and system-vs-custom filled, plus a fields table.
- [ ] Field and entity names follow the Step 2 naming conventions.
- [ ] Every relationship has a type, a cardinality and a cascade behavior.
- [ ] Orphan risk is flagged explicitly for every entity that could exist without a parent.
- [ ] Every Step 3 anti-pattern found is named with its fix.
- [ ] Every validation scenario has a Works? verdict, and every "N" names the gap.
- [ ] The edge-case checklist is answered.
- [ ] The document includes a visual relationship diagram where the model is complex, or says why not.
- [ ] Entity names use the user's language ("Warranty", not "post_purchase_service_agreement").
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Writing guidelines

- **Design for the admin, not the engineer.** If a non-technical person can't understand the entity names and relationships, simplify.
- **Flag orphan risk explicitly.** Entities without relationships are the #1 data quality problem in configurable platforms.
- **Show the relationship map visually** whenever possible: a diagram communicates faster than a table for complex models.
- **Name things in the user's language.** "Warranty" not "post_purchase_service_agreement."

## Ruled out

- Never name entities or fields in database jargon an admin would not recognize; simplify instead.
- Never leave orphan risk implicit.
- Never ship a god entity with 50+ fields; split it into related entities.
- Never hard delete where an audit trail matters; use a soft-delete pattern.
- Never allow polymorphic relationships without clear type discrimination.

## Not covered

- The product strategy the model serves: use `/data-product-strategy`.
- Validating the quality of an existing schema's data: use [`/data-quality-assessment`](https://k8mak.com/skills/data-quality-assessment/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Ownership, naming rules and lifecycle policy across a team's data: use [`/data-governance-playbook`](../data-governance-playbook/SKILL.md).
- Discovering the domain with stakeholders first: use `/domain-model-discovery`.

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
