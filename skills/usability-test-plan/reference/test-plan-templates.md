# Usability test plan templates

## Step 2: Objectives and success metrics

```
## Usability Test Plan -- (Product/feature, date)

### Objectives
1. (Primary objective -- the most important thing to learn)
2. (Secondary objective)
3. (Tertiary objective -- nice-to-have)

### Success metrics

| Metric | Target | How measured |
|---|---|---|
| Task completion rate | (e.g., 80%+ complete without help) | Binary: completed / failed / completed with help |
| Time on task | (e.g., under 3 minutes for core flow) | Stopwatch from task start to completion |
| Error rate | (e.g., fewer than 2 wrong paths per task) | Count of incorrect actions before recovery |
| Satisfaction | (e.g., 4+ on 5-point post-task rating) | Post-task questionnaire |
| Critical issues found | (e.g., 0 blockers in core flow) | Issues that prevent task completion |
```

## Step 3: Task scenarios

```
### Task Scenarios

**Task 1: (Task name)**
- **Scenario:** "(Context and goal written as the participant would experience it -- e.g., 'You just signed up for the product and want to set up your first project. Start from the dashboard.')"
- **Success criteria:** (What counts as successful completion)
- **Metrics to capture:** (Completion, time, errors, satisfaction)
- **Watch for:** (Specific behaviors or decision points to observe)

**Task 2: (Task name)**
(Same format)
```

## Step 4: Moderator guide

```
### Moderator Guide

**Before the session (5 min)**
- Welcome and thank participant
- Explain the session: "We're testing the product, not you. There are no wrong answers."
- Get consent for recording
- Ask participant to think aloud: "Tell me what you're thinking as you go through each task."
- Confirm their background matches the screener (1-2 quick questions)

**Warm-up (3-5 min)**
- (1-2 questions about their current workflow related to the product area)
- (Goal: establish comfort and get baseline context)

**Task execution (25-40 min)**
- Read each task scenario aloud, then provide it in writing (paste in chat or hand a card)
- After each task:
  - "On a scale of 1-5, how easy was that?" (post-task rating)
  - "What were you expecting to happen when you clicked X?" (if they hesitated)
  - "Was there anything confusing about that?" (open-ended)
- Between tasks: brief pause. Note any spontaneous comments.

**Debrief (5-10 min)**
- "Which task was the hardest? Why?"
- "What would you change about this product?"
- "Is there anything you expected to find that wasn't there?"
- "Any final thoughts?"

**Moderator rules:**
- Do not help unless the participant is completely stuck for 60+ seconds
- If stuck, offer one neutral prompt: "What would you try next?" before giving a hint
- Never explain the interface. If they ask "What does this button do?" respond: "What do you think it does?"
- Note timestamps for key moments (confusion, delight, errors)
- Record non-verbal cues: hesitation, sighing, re-reading, backtracking
```

## Step 5: Observer briefing

```
### Observer Briefing

**Your role:** Watch silently. Take notes. Do not interact with the participant.

**What to capture:**
- Task completion: did they finish? How long? What path did they take?
- Errors: wrong clicks, backtracking, confusion
- Quotes: verbatim things they say while thinking aloud
- Body language: hesitation, frustration, surprise, delight
- Workarounds: unexpected paths they invent

**Note-taking template (one per task per participant):**

| Field | Notes |
|---|---|
| Task # | |
| Completed? | Yes / No / With help |
| Time | |
| Path taken | (sequence of actions) |
| Errors | |
| Key quote | |
| Observations | |
| Severity of issues | Critical / Major / Minor |
```

## Step 6: Test logistics

```
### Test logistics

| Item | Detail |
|---|---|
| Format | Moderated / Unmoderated |
| Setting | Remote / In-person |
| Tool | (Zoom, Maze, UserTesting, Lookback, etc.) |
| Participants | (Number -- typically 5-6 per round) |
| Session length | (45-60 min typical) |
| Schedule | (Date range, sessions per day -- max 3-4 to avoid moderator fatigue) |
| Recording | (Video, audio, screen -- confirm consent process) |
| Recruitment | (Use /screener-design for participant screening) |
```

## Step 7: Analysis plan

```
### Analysis plan

| Step | How | Owner |
|---|---|---|
| Transcription | Auto-transcribe in-tool (Dovetail) or upload recordings | Tool |
| First clustering pass | AI auto-tags themes and groups repeated patterns | Tool |
| Human verification | Researcher reviews every cluster against raw clips | You |
| Severity calls | Human assigns Critical / Major / Minor (AI does not) | You |
| Decision mapping | Tie each verified finding back to the decision it informs | You |
```
