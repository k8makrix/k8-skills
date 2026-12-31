# /miro-review templates

## Step 3: Frame change list

```
## Frame: {{frame_name}}
Status change: Mock -> Confirmed (or stays Mock)

### Updates
- [ ] UPDATE: {{item}} -- {{old value}} -> {{new value}} (source: {{file}})
- [ ] ADD: {{new item}} -- {{reason}} (source: {{file}})
- [ ] REMOVE: {{item}} -- {{reason}}
- [ ] RECLASSIFY: {{item}} -- mock -> confirmed (source: {{file}})

### Source attribution update
Old: {{current source text}}
New: {{updated source text}}
```

## Output: review summary

```
## Miro Board Review: {{board_name}}
Trigger: {{trigger}}
Date: {{date}}

### Changes applied
| Frame | Action | Item | Detail |
|---|---|---|---|
| {{frame}} | UPDATE | {{item}} | {{old}} -> {{new}} |
| {{frame}} | ADD | {{item}} | {{description}} |
| {{frame}} | RECLASSIFY | {{item}} | mock -> confirmed |

### Still mock (needs validation)
- {{item}} -- {{what needs to happen to confirm}}

### Source files referenced
- {{file}} -- {{what it provided}}

### Next review trigger
{{what event should trigger the next run of this skill}}
```

## Common triggers and what to check

| Trigger | Frames to prioritize | What changes |
|---|---|---|
| Contract signed | Engagement Overview | Team, dates, scope constraints become confirmed |
| Kickoff meeting | All frames | Team names, working agreement, schedule adjustments |
| First client working session | Event Storm, Story Map | Domain model validation, user identity confirmation |
| Discovery session | Why We're Here, Event Storm | Problem validation, persona updates, new events |
| Architecture spike | Story Map, Scope/Risks | Technical feasibility, build order, new risks |
| End of week 1 | All frames | Compliance decision, data access status, stakeholder map |
| Milestone complete | Story Map | Release boundary shifts, scope changes |
