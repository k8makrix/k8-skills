# Slack integration plan template

---

## Slack Integration Plan: (outcome summary)

### Recommended approach: (approach name)

**Why this approach:** (1-2 sentences)

**What you'll need:**
- (Prerequisite 1 -- e.g., "A Slack workspace where you can install apps")
- (Prerequisite 2 -- e.g., "Node.js 18+ for Bolt")
- (Prerequisite 3 -- e.g., "Bot token with `chat:write` scope")

### Required scopes

| Scope | Why |
|---|---|
| (scope) | (what it enables) |

### Implementation steps

1. (Step 1 -- e.g., "Create a Slack app at api.slack.com/apps")
2. (Step 2 -- e.g., "Enable Socket Mode and generate an app-level token")
3. (Step 3 -- e.g., "Install @slack/bolt and scaffold the app")
4. (Step 4 -- e.g., "Register your slash command in the app manifest")
5. (Step 5 -- e.g., "Deploy to Railway/Render/your existing infra")

### Starter code

```(language)
(Minimal working example -- 10-30 lines that demonstrate the core pattern)
```

### What to watch out for

- (Pitfall 1 -- e.g., "Slash commands must be acknowledged within 3 seconds")
- (Pitfall 2 -- e.g., "Socket Mode requires an app-level token, not a bot token")

### If you outgrow this approach

(Brief note on what to upgrade to and when -- e.g., "If you need OAuth for multi-workspace distribution, switch from Socket Mode to HTTP mode.")
