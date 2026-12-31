# Product map: k8-skills

Generated on 2026-12-31 from the private `k8makrix/k8`. Nothing here is edited by hand.

| Path | What it holds |
|---|---|
| `skills/<name>/SKILL.md` | One skill per folder, 106 in all, some with `reference/` or `examples/` files |
| `catalog.json` | Every skill with its triggers, group, status, last change and evidence level |
| `llms.txt` | The same list in the llms.txt format, with links to the raw files |
| `install.sh` | Installer for people without Node |
| `skulto.json` | Manifest for the Skulto installer |

**What the export does:** ships skills marked public, removes private notes, checks every file for client names, personal data, secrets and private paths, and repairs links. A link to a skill that is not here goes to its page on k8mak.com, or becomes plain text when it has none.
