---
name: docs-dependency-analyzer
description: >-
  Analyze a docs-as-product system for structural integrity: broken references,
  orphans, missing cross-links, index drift, terminology and duplication. Use
  when you maintain an interconnected doc set, such as a skill library or
  knowledge base, and need to find structural problems before users do.
  Triggers: "check docs links", "orphaned docs", "docs dependency graph",
  "skill index out of sync".
status: experimental
updated: 2026-12-24
category: Content & Communication
version: 1.0.0
license: MIT
distribution: public
tags: [documentation, analysis, dependencies]
---

# /docs-dependency-analyzer -- Analyze a documentation-as-product system for structural integrity [Experimental]

Use this when you maintain a structured documentation system (a skill library, product docs, a knowledge base, or any docs-as-product ecosystem with interconnected files) and need to verify that all references resolve, all content is discoverable, terminology is consistent, and nothing is orphaned or duplicated. It is the docs equivalent of [`/codependency-analyzer`](https://k8mak.com/skills/codependency-analyzer/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills): it maps the dependency graph between files and surfaces structural problems before users find them. You walk away with a severity-ranked dependency report and a list of recommended fixes.

> **Related skills:** Use [`/codependency-analyzer`](https://k8mak.com/skills/codependency-analyzer/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) instead for code dependencies. Use [`/doc-maintain`](../doc-maintain/SKILL.md) for documentation freshness, `/content-audit` for content coverage gaps, and `/docs-as-product` for treating docs as a product.

## You provide

- `{{root_directory}}`: where the documentation system lives, as a repo path or URL.
- `{{entity_types}}`: the kinds of files it contains. Common types: skills (reusable agent workflows with SKILL.md files), practices (methodology guides, standards, principles), workflows (step-by-step companion docs for skills), recipes (multi-skill chains), skillsets (skill groupings with learning progression), guides (role guides, onboarding docs, reference docs), index or registry files (JSON indexes, markdown tables, READMEs), and planning docs (backlogs, changelogs, roadmaps).
- `{{key_frameworks}}`: named frameworks or methodologies the system is organized around (for example PCV, CARATS, CAT, EDD). These become terminology anchors.
- `{{known_concerns}}` (optional): areas you are already worried about. Helps prioritize.

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing.

### Step 2: Build the entity inventory

Scan the documentation system and build a complete inventory of every entity: file path, entity type, title, status badge, outbound references, inbound references and framework associations. Use the field list and the scan locations by entity type in [`reference/inventory.md`](reference/inventory.md). The locations there are examples from one repo; adapt them to `{{root_directory}}`.

### Step 3: Run the dependency checks

Run each check in [`reference/checks.md`](reference/checks.md) and fill in its table. Tag every finding with a severity in Step 4.

1. **Broken references:** every outbound markdown link, file path and `/skill-name` reference resolves.
2. **Orphaned entities:** entities not referenced from any index, skillset, recipe or guide, discoverable only by browsing the file system.
3. **Missing cross-references:** entities that should reference each other by topic overlap but don't, using the heuristics in the reference file.
4. **Cascade doc consistency:** index and registry files match reality (counts, lists, skillsets, role guides, backlog state).
5. **Terminology consistency:** each named framework or key term has the same spelling, capitalization, definition and formatting everywhere.
6. **Duplicate content:** paragraph-level duplication that will drift. Short cross-references are fine.
7. **Coverage gaps:** topics with skills but no practice guide, a practice guide but no skills, a framework named in planning but undocumented, or a skillset with no recipe.
8. **Mirror consistency (if applicable):** parallel versions (for example `.claude/` and `.codex/` mirrors) have the same content, the same structure, and agent metadata where expected.

### Step 4: Score and prioritize findings

Assign severity to each finding:

| Severity | Definition | Action |
|---|---|---|
| **Critical** | Broken reference a user will hit, or skill count mismatch that undermines credibility | Fix before merge/ship |
| **Important** | Missing cross-reference that reduces discoverability, or terminology inconsistency that causes confusion | Fix this sprint |
| **Minor** | Duplicate content that hasn't drifted yet, or optional cross-reference that would be nice | Fix when convenient |
| **Info** | Observation about coverage or structure, not a defect | Consider for roadmap |

### Step 5: Generate the dependency report

Fill in [`reference/report-template.md`](reference/report-template.md): entity counts and frameworks tracked, a health summary by check and severity, critical and important findings with file, line and recommended fix, the coverage map from Check 7, a Mermaid dependency graph with broken links highlighted, and recommended actions.

### Step 6: Review and iterate

Ask the user:
- Are the severity levels right? (Some "important" findings may be "critical" in context.)
- Are there cross-references I flagged as missing that are intentionally absent?
- Should I run a deeper check on any specific area?
- Want me to generate the fixes for critical findings now?

## Output contract

Present the dependency report as formatted text in the conversation. For large systems, offer to save it to a file.

- [ ] Every finding names a specific file and line, and its severity.
- [ ] All eight checks appear in the health summary; Check 8 says "not applicable" when there are no mirrors.
- [ ] Every index count claim is checked against an actual count, with the delta shown.
- [ ] Terminology findings name a canonical form and leave the decision to the user.
- [ ] Coverage gaps are confirmed as defects with the user before they are reported as such.
- [ ] The report includes the coverage map, the Mermaid dependency graph and numbered recommended actions.
- [ ] Only actual problems are reported, with no padding.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Writing guidelines

- **Evidence over inference.** Every finding links to a specific file and line.
- **Scan comprehensively, report concisely.** Read every file in the system, but only surface actual problems. No padding.
- **Respect intentional gaps.** Not every skill needs a practice guide. Ask before flagging coverage gaps as defects.
- **Terminology is a product decision.** Flag inconsistencies, but the user decides the canonical form.
- **Cross-references should be bidirectional.** If A references B, B should reference A (unless A is an index and B is content).
- **Cascade docs are contracts.** When a README says "48 skills", that number must be verifiable by counting. Treat index docs as the system's public API.

## Ruled out

- Never say "this seems wrong" without showing where: every finding cites a file and line.
- Never flag a coverage gap as a defect without asking first.
- Never choose the canonical form of a term for the user.
- Never pad the report with non-problems.

## Not covered

- Code dependency analysis: use [`/codependency-analyzer`](https://k8mak.com/skills/codependency-analyzer/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Keeping documentation fresh as code changes: use [`/doc-maintain`](../doc-maintain/SKILL.md).
- Content coverage and quality inventory: use `/content-audit`.
- Documentation strategy, metrics and ownership: use `/docs-as-product`.

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
