# The eight dependency checks

**Check 1: Broken references**
Scan every outbound reference (markdown links, file paths, skill command references like `/skill-name`) and verify the target exists.

| Finding | File | Line | Reference | Target | Status |
|---|---|---|---|---|---|
| Broken link | (file) | (line) | (link text) | (target path) | Missing |
| Dead skill ref | (file) | (line) | `/skill-name` | (expected path) | Not found |

**Check 2: Orphaned entities**
Find entities that exist but are not referenced from any index, skillset, recipe, or guide. An orphaned skill is discoverable only by browsing the file system.

| Entity | Type | Path | Referenced from | Status |
|---|---|---|---|---|
| (name) | Skill | (path) | (none) | Orphaned |

**Check 3: Missing cross-references**
Identify entities that SHOULD reference each other based on topic overlap but don't. Use these heuristics:
- Skills in the same skillset should cross-reference each other
- Practice guides should reference the skills that implement them
- Skills that mention a framework should link to the framework's practice guide
- Engagement-lifecycle skills (kickoff, health, retro) should reference domain-specific skills when applicable (e.g., eval skills for AI engagements)
- Onboarding and learning-path skills should reference all skill categories

| Source entity | Should reference | Why | Current state |
|---|---|---|---|
| (file) | (target) | (reason) | Not referenced |

**Check 4: Cascade doc consistency**
Verify that index/registry files match reality:
- Skill count in README matches actual skill count
- Every skill in the file system appears in skill-index.json and skill-index.md
- Every skill in an index actually exists
- Skillset docs list the correct skills
- Role guide skill tables are complete
- Backlog items match shipped state

| Doc | Claim | Reality | Gap |
|---|---|---|---|
| README.md | "48 skills" | (actual count) | (match/mismatch) |
| skill-index.json | (N entries) | (N skills on disk) | (delta) |

**Check 5: Terminology consistency**
For each named framework or key term, check that it's used consistently across all files:
- Same spelling and capitalization
- Same definition (not contradictory descriptions)
- Consistent formatting (e.g., "hard floor rules" vs "hard rules" vs "hard-floor rules")

| Term | Canonical form | Variant found | File | Line |
|---|---|---|---|---|
| (term) | (standard) | (variant) | (file) | (line) |

**Check 6: Duplicate content**
Identify substantial content that appears in multiple files and will drift over time. Short cross-references are fine; paragraph-level duplication is a maintenance risk.

| Content | Appears in | Appears in | Risk |
|---|---|---|---|
| (description) | (file 1) | (file 2) | Will drift -- consolidate or cross-reference |

**Check 7: Coverage gaps**
Identify topics that have partial coverage:
- Skills exist but no practice guide explains the methodology
- Practice guide exists but no skills implement it
- Framework is named in planning docs but not yet documented
- Skillset exists but has no recipe connecting it to a workflow

| Topic | Has skills? | Has practice? | Has workflow? | Has recipe? | Gap |
|---|---|---|---|---|---|
| (topic) | Y/N | Y/N | Y/N | Y/N | (what's missing) |

**Check 8: Mirror consistency (if applicable)**
If the system maintains parallel versions (e.g., `.claude/` and `.codex/` mirrors), verify they match:
- Same file content
- Same directory structure
- Agent metadata files exist where expected
