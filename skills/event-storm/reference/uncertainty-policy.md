# Uncertainty policy

Applied throughout [`/event-storm`](../SKILL.md).

| Topic | Tolerance | Action |
|-------|-----------|--------|
| Business process being modeled | Low | STOP and ask -- wrong process means wrong events |
| Event sequencing and causality | Low | STOP and ask -- incorrect event order breaks the model |
| Domain terminology | Medium | Assume + flag [ASSUMED] -- capture in ubiquitous language, team resolves |
| Bounded context groupings | Medium | Assume + flag [ASSUMED] -- hypotheses refined in Boris modeling, the follow-on workshop that maps services and their interactions |
| Hot spot severity | Medium | Assume + flag [ASSUMED] -- team triages during review |
| Actor/persona assignments | High | Best guess -- team validates during walkthrough |

**Default:** STOP and ask when a topic is not listed above.
