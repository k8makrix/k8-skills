# Entity inventory fields and scan locations

For each entity, capture:

| Field | Source |
|---|---|
| File path | File system scan |
| Entity type | Directory location + file content |
| Title/name | H1 heading or frontmatter |
| Status | Badge if present (Stable/Experimental/Draft/Gap) |
| Outbound references | All links to other files in the system |
| Inbound references | All files that link to this one |
| Framework associations | Which named frameworks this entity implements or references |

**Scan locations by entity type:**

| Entity type | Where to look | What to extract |
|---|---|---|
| Skills | `.claude/skills/*/SKILL.md`, `.codex/skills/*/SKILL.md` | Title, related skills block, cross-references in body |
| Practices | `practices/*.md`, `practices/*/` | Title, skill references, framework references |
| Workflows | `workflows/*.md` | Title, skill chain, prerequisites |
| Recipes | `docs/recipes/*.md` | Title, skill list, ordering |
| Skillsets | `docs/skillsets/*.md` | Title, skill table, progression |
| Guides | `docs/*.md`, `roles/*.md` | Skill references, practice references |
| Indexes | `docs/skill-index.json`, `docs/skill-index.md`, `README.md` | Skill count, skill list, category list |
| Planning | `planning/compiled/*.md` | Skill references, status marks |
