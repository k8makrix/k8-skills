---
name: vibe-coding-stack
description: >-
  Recommend a vibe coding tool stack for a build: one primary AI-first coding or
  app-building tool, supporting tools, first steps and a graduation path. Use
  when a client, founder or teammate asks what to build with. Triggers: "what
  should I use to build this", "vibe coding stack", "Lovable or Cursor", "which
  AI app builder".
status: experimental
updated: 2026-12-24
category: Engineering
version: 1.0.0
license: MIT
distribution: public
tags: [engineering, tooling, ai]
---

# /vibe-coding-stack -- Recommend a vibe coding tool stack for a build [Experimental]

Use this when a client, founder or team member asks "what should I use to build this?" and the answer involves AI-first coding or app-building tools. It matches the tools to who is building, what they are building, and whether they need to keep the code long-term. You walk away with one primary tool, the supporting tools that fill its gaps, three concrete first steps, what to watch for, and when to graduate off a prototype tool.

> **Related skills:** Uses `/tool-recommend` for individual tool details. Feeds [`/ai-prototype-guide`](https://k8mak.com/skills/ai-prototype-guide/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills), the build methodology after choosing tools. Use [`/ai-maturity-assess`](https://k8mak.com/skills/ai-maturity-assess/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) instead to evaluate broader organizational AI readiness.

## You provide

- `{{builder}}`: who is building: role and technical depth (non-technical founder, designer, PM who codes a little, junior dev, senior engineer).
- `{{what_they_are_building}}`: the product or feature (e.g., "a scheduling tool for therapists," "an internal dashboard," "a mobile app for field workers").
- `{{platform}}`: web app, mobile app, both, or internal tool.
- `{{timeline}}`: weekend hack, 2-week sprint, multi-month product build.
- `{{ownership}}`: throwaway prototype to test an idea, MVP that might become real, or production system from day one.
- `{{existing_code}}`: starting from scratch or working in an existing codebase.
- `{{constraints}}` (optional): budget, team size, compliance requirements, specific tech stack preferences.

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing. Understand who is building before recommending what to use.

### Step 2: Match to a stack archetype

Based on the inputs, identify the best-fit archetype:

| Archetype | Profile | Primary tool | Supporting tools |
|-----------|---------|-------------|-----------------|
| **Validate fast** | Non-technical or low-code comfort. Needs a working thing in days, not weeks. Throwaway is fine. | Lovable or bolt.new | Replit for backend logic, v0 for UI components |
| **Build to keep** | Technical enough to own code. Wants production-grade output from the start. | Cursor or Kiro | Claude Code for complex logic, opencode as model-flexible terminal alternative |
| **Frontend-first** | Needs polished UI/UX fast. Backend is simple or already exists. | v0 by Vercel | Cursor for wiring to backend, Windsurf as alternative IDE |
| **Mobile-first** | Building a mobile app, wants to skip native dev learning curve. | Dreamflow (Flutter, 4.9 on PH) | Replit for backend, Lovable for companion web app |

Tool ratings come from the Product Hunt Vibe Coding category (1,572 reviews, 69 products) and AI Code Editors category (1,347 reviews, 49 products), March 2026, as recorded in `/tool-recommend`. They are a March 2026 snapshot; say so when quoting them.

### Step 3: Recommend the stack

Make one call. Use this output format:

```markdown
## Vibe Coding Stack: {{what_they_are_building}}

### Your profile
- **Builder:** (role + technical depth)
- **Timeline:** (timeline)
- **Ownership:** (throwaway / MVP / production)

### Recommended stack

**Primary tool:** (tool name)
**Why:** (1-2 sentences on why this fits their profile and build)

**Supporting tool(s):** (tool name(s))
**Why:** (1 sentence each on what gap these fill)

### How to start
1. (First concrete step -- e.g., "Open Lovable, paste this prompt: ...")
2. (Second step -- e.g., "Get the core flow working before adding auth")
3. (Third step -- e.g., "Use v0 to generate the dashboard component, paste into your project")

### What to watch for
- (Limitation of the primary tool relevant to their build)
- (Common mistake for their archetype)
```

### Step 4: Flag the graduation path

If `{{ownership}}` is MVP or production, explain when and how to graduate from the prototype tool:

- **Signals it's time to graduate:** (e.g., "You're fighting the tool more than building," "You need custom auth, background jobs, or complex state")
- **Graduate to:** (e.g., "Export from Lovable, continue in Cursor")
- **Cost of waiting:** (what breaks if they stay too long on a prototype tool -- e.g., "Lovable gets brittle and expensive at scale")

### Step 5: Review

Ask the user:
- Does this match your comfort level and timeline?
- Want me to compare two specific tools head-to-head?
- Ready to start building? Run [`/ai-prototype-guide`](https://k8mak.com/skills/ai-prototype-guide/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for the step-by-step methodology.

## Output contract

Present the stack recommendation as formatted text in the conversation.

- [ ] The profile (builder, timeline, ownership) is stated before any tool.
- [ ] Exactly one primary tool, with a 1-2 sentence why tied to the profile.
- [ ] Each supporting tool names the gap it fills.
- [ ] "How to start" has three concrete steps.
- [ ] "What to watch for" names a limitation of the primary tool and a common mistake for the archetype.
- [ ] For MVP or production ownership, the graduation path gives signals, a target and the cost of waiting.
- [ ] Any rating or review count is dated (March 2026) and flagged as possibly stale.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Ruled out

- Never recommend a tool before understanding who is building. Profile first, not tool first.
- Never list five options. Make a call: one primary tool.
- Never hide the graduation cliff. Vibe coding tools are great until they're not; name the moment.
- Never recommend for loyalty or trendiness. Recommend what fits.
- Never present the tool landscape as current without noting that it shifts fast and the information may be stale.

## Not covered

- Details on a single tool, or tools outside vibe coding: use `/tool-recommend`.
- The build methodology once the tools are chosen: use [`/ai-prototype-guide`](https://k8mak.com/skills/ai-prototype-guide/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Auditing a no-code stack a team already runs: use `/no-code-stack-audit`.
- Organizational AI readiness: use [`/ai-maturity-assess`](https://k8mak.com/skills/ai-maturity-assess/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
