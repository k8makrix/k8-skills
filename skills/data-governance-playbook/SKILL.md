---
name: data-governance-playbook
description: >-
  Build a practical data governance playbook (ownership, naming, lifecycle,
  quality, access and a rollout plan) for a team without data engineers to
  enforce it. Use when data is scattered across tools and nobody knows who owns
  what. Triggers: "data governance", "who owns this data", "naming conventions
  for our data", "data ownership model", "retention rules".
status: stable
updated: 2026-12-24
category: Product Management
version: 1.0.0
license: MIT
distribution: public
tags: [data, governance, compliance]
---

# /data-governance-playbook -- Practical governance framework for non-technical teams [Stable]

Use this when a team or organization needs structure around data ownership, naming conventions, lifecycle management, quality standards and access control, without a dedicated data engineering team to enforce it. Also use it when data is scattered across multiple tools and nobody knows who owns what. You walk away with a governance playbook: an ownership model, naming conventions, lifecycle rules, quality standards, an access control framework and an implementation plan.

> **Related skills:** Pair with [`/data-quality-assessment`](https://k8mak.com/skills/data-quality-assessment/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) to score current data quality. Use [`/integration-landscape-map`](../integration-landscape-map/SKILL.md) to understand where data lives. Feeds `/content-governance` for the content-specific governance layer.

## You provide

- `{{scope}}`: what data is being governed: product, customer, analytics, operational, or all.
- `{{systems}}`: where the data lives (CRM, product database, spreadsheets, support tool, warehouse).
- `{{current_ownership}}`: who creates, updates and maintains the data today, and whether that ownership is clear or ambiguous.
- `{{current_problems}}`: what is breaking: duplicate records, stale data, inconsistent naming, nobody knows where to find X.
- `{{team_context}}`: whether there is a data team, who would own governance, and the team's technical comfort level.
- `{{regulatory_context}}`: any PII, PHI, GDPR or industry-specific data handling requirements.
- `{{org/team}}`: the name the playbook is written for.

## Process

### Step 1: Assess the current state

Ask for anything in **You provide** that is missing: scope, systems, current ownership, current problems, team context and regulatory context.

### Step 2: Define the ownership model

Fill the ownership section of [`reference/playbook-template.md`](reference/playbook-template.md): the RACI for data governance (define what to collect, set naming conventions, monitor quality, approve schema changes, handle access requests, investigate issues, retire or archive data), the four role definitions (data owner, data steward, data consumer, engineering) and an owner assignment table with a data owner and data steward per data domain.

### Step 3: Establish naming conventions

Fill the naming conventions section of `reference/playbook-template.md`: entity naming (singular nouns, business domain terms, no abbreviations unless universally understood), field naming (snake_case, booleans as questions, `_at` or `_on` date suffixes, no generic names), value naming for enums, statuses and tags (consistent casing, business-readable terms, the full list defined before launch) and the four-step naming change process.

### Step 4: Define lifecycle rules

Fill the lifecycle section of `reference/playbook-template.md`: record lifecycle states (Draft, Active, Archived, Deleted) with who can transition and the rules, retention rules per data category, stale data rules (definition, detection, action, escalation) and the PII/PHI handling checklist, including the right-to-delete process for GDPR and CCPA.

### Step 5: Set quality standards

Fill the quality section of `reference/playbook-template.md`: the weekly data steward checks (completeness, naming compliance, duplicate detection, orphan check, freshness) with the action on each failure, and the quality metrics table with targets: required field completeness > 95%, naming convention compliance > 90%, duplicate rate < 2%, orphan rate < 10%, stale record rate < 15%.

### Step 6: Create the access control framework

Fill the access control section of `reference/playbook-template.md`: the five permission levels (Viewer, Contributor, Editor, Steward, Owner) and sensitive data access by classification (Public, Internal, Confidential, Restricted PII/PHI) with who can access and what approval is required.

### Step 7: Build the implementation plan

Fill the implementation plan in `reference/playbook-template.md`: Week 1 foundation (assign owners and stewards, publish naming conventions even if imperfect, a 30-min governance kickoff), Weeks 2-3 cleanup (audit against conventions, flag rather than fix everything at once, merge duplicates in the highest-traffic domains, start the weekly quality cadence), Week 4 automation (validation, stale data report, a "data request" process for schema changes), and the ongoing monthly, quarterly and annual reviews.

### Step 8: Review

Present the playbook and ask:
- Is the ownership model realistic? Can the named stewards actually do this work?
- Are the naming conventions something your team would adopt, or do they conflict with existing habits?
- Which lifecycle rule will be hardest to enforce? That's where you need automation first.
- Is the access control framework practical for your tooling? (Not all tools support granular permissions.)
- What's the single biggest governance win you could get in the first two weeks?

## Output contract

Present the governance playbook as formatted text in the conversation. The naming conventions and implementation plan can be exported as standalone team documents.

- [ ] The playbook has all six sections from [`reference/playbook-template.md`](reference/playbook-template.md): ownership model, naming conventions, lifecycle rules, quality standards, access control and implementation plan.
- [ ] Every data domain in `{{scope}}` has a named data owner and data steward (name or role).
- [ ] Every steward has time allocated for governance work, or the gap is named.
- [ ] Every quality check has an action on failure, and every quality metric has a target.
- [ ] Each lifecycle rule that is hard to enforce has an automated check in the implementation plan.
- [ ] PII and PHI handling is covered whenever `{{regulatory_context}}` names either.
- [ ] A non-technical admin could follow every rule without writing SQL.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Writing guidelines

- **Governance must be practical, not theoretical.** If a non-technical admin can't follow the playbook, simplify it.
- **Start with naming conventions.** They're the lowest-effort, highest-visibility governance improvement.
- **Ownership without time allocation is fiction.** If a data steward doesn't have hours allocated for governance, it won't happen.
- **Automate enforcement, don't rely on discipline.** Manual governance decays within weeks.

## Ruled out

- Never write governance a non-technical admin can't follow; simplify it instead.
- Never assign a data steward without hours allocated for the work.
- Never rely on discipline alone for enforcement. Manual governance decays within weeks.
- Never fix everything at once in the cleanup phase: flag, then merge the highest-traffic domains first.
- Never leave a field's valid values open-ended ("we'll add values as we need them"); define the full list before launch.

## Not covered

- Scoring current data quality: use [`/data-quality-assessment`](https://k8mak.com/skills/data-quality-assessment/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Mapping where data lives and how it flows between systems: use [`/integration-landscape-map`](../integration-landscape-map/SKILL.md).
- Governance for content rather than data: use `/content-governance`.
- Designing the schema itself: use [`/data-model-design`](../data-model-design/SKILL.md).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
