# Dependency report template

```
# Docs Dependency Analysis: (System Name)

**Date:** (date)
**Root:** (path)
**Entity count:** (N) skills, (N) practices, (N) workflows, (N) recipes, (N) skillsets, (N) guides
**Frameworks tracked:** (list)

## Health Summary

| Check | Critical | Important | Minor | Info |
|---|---|---|---|---|
| Broken references | (N) | | | |
| Orphaned entities | | (N) | | |
| Missing cross-references | (N) | (N) | | |
| Cascade doc consistency | (N) | | | |
| Terminology consistency | | (N) | (N) | |
| Duplicate content | | (N) | (N) | |
| Coverage gaps | | | | (N) |
| Mirror consistency | (N) | | | |
| **Total** | **(N)** | **(N)** | **(N)** | **(N)** |

## Critical Findings

(Table from Step 3 checks, filtered to Critical severity. Include file, line, finding, and recommended fix.)

## Important Findings

(Same format, Important severity.)

## Coverage Map

(Table from Check 7 -- shows which topics have full coverage vs gaps.)

## Dependency Graph

(Mermaid diagram showing entity relationships -- which files reference which, with broken links highlighted.)

## Recommended Actions

1. (Action 1 -- fix N critical findings in these files)
2. (Action 2 -- add cross-references between these entities)
3. (Action 3 -- create missing practice guide for this topic)
4. (Action 4 -- consolidate duplicate content in these files)
```
