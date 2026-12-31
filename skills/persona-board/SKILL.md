---
name: persona-board
description: >-
  Simulate a panel discussion with a loaded set of persona files, in panel,
  deep-dive or consensus mode. Use when you want to pressure-test a product
  decision, site design, messaging, pricing or channel strategy against your
  personas. Triggers: "ask the board", "persona panel", "what would the
  personas think", "where do the personas agree".
status: experimental
updated: 2026-12-27
category: UX Research
version: 1.0.0
license: MIT
distribution: public
tags: [design, personas, visualization]
---

# /persona-board -- Simulate a panel discussion with loaded personas [Experimental]

Use this when you have a set of persona files and want to pressure-test a product decision, site design, messaging, pricing or channel strategy by running it through the panel. It works with any persona set: load from a directory and ask. You walk away with in-character responses from each persona and a synthesis that shows where they agree and where they split. Divergence is signal, so the panel never flattens it.

> **Related skills:** Uses personas created with [`/persona-create`](https://k8mak.com/skills/persona-create/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills). Pairs well with [`/jtbd-analysis`](https://k8mak.com/skills/jtbd-analysis/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for validating job clusters.

## Personalization

The default persona directory and any voice notes live in `config.md`, in this skill's folder. If it is missing on first run, ask:

1. **Persona folder:** which directory holds your persona `.md` files?
2. **Voice notes (optional):** for each persona, what words or topics do they keep coming back to?

Write the answers to `config.md`. On later runs, read it and do not re-ask. The user can edit it directly.

## You provide

- `{{PERSONA_DIRECTORY}}`: a directory of persona `.md` files. Default: the directory in `config.md` (see Personalization). If it has no `.md` files or doesn't exist, the skill stops and asks for a valid path.
- `{{QUESTION}}`: the decision, design, message, price or channel to put to the board.
- `{{MODE}}` (optional): panel (default), deep-dive or consensus. Detected from the question when not given.

## Modes

| Mode | Trigger | What it does |
|---|---|---|
| **Panel** (default) | "Ask the board..." or any question without specifying a persona | Every persona responds. Synthesis highlights agreement and divergence. |
| **Deep-dive** | "Ask [persona name] about..." | One persona responds at length, in character, with follow-up questions they'd ask. |
| **Consensus** | "Where do the personas agree/disagree on..." | Every persona responds, then a structured agreement/disagreement matrix. |

## Process

### Step 1: Load personas

Read all `.md` files in `{{PERSONA_DIRECTORY}}` (default: the directory in `config.md`). Confirm the panel roster with the user:

> **Panel loaded (N personas):** [Name] (archetype), [Name] (archetype)...
> Ready for questions. Specify a mode or just ask: panel mode is the default.

If the directory has no `.md` files or doesn't exist, stop and ask for a valid path.

### Step 2: Determine mode

Detect from the user's request in `{{QUESTION}}`, using the Modes table above, and record it in the output header:
- names a specific persona: **deep-dive**;
- asks about agreement, disagreement or consensus: **consensus**;
- everything else: **panel**.

### Step 3: Generate responses

For each responding persona, produce an in-character response drawn from the attributes in their persona file (`{{PERSONA_DIRECTORY}}/<persona>.md`):

- **Goals:** what they're trying to achieve.
- **Pain points:** what frustrates them.
- **Decision factors:** how they evaluate (ranked).
- **AI baseline:** their current tool sophistication.
- **Behaviors:** what they actually do (not what they say they do).
- **"In their own words":** use their voice and vocabulary.

Writing rules:
- Stay in character. If a persona wouldn't care about something, say that, for example: "[Persona] doesn't care about this. They're focused on [their goal], not [the topic]."
- Use persona-specific language from the persona file and any voice notes in `config.md`.
- If the persona file doesn't address the topic, mark it: "[Extrapolated: persona file doesn't address this directly]".
- Keep each response to 3-5 sentences. Tight, opinionated, in character.

### Step 4: Synthesize

Write the synthesis into the last section of the output shape in the Output contract.

**Panel mode:** end with a "Board summary" section listing where 3+ personas agree, where personas split (and the split lines), and surprises or unexpected reactions.

**Consensus mode:** produce a matrix, then a "Strategic implication" paragraph for each split:

```
| Topic | Agree | Disagree | Split |
|---|---|---|---|
| ... | Personas who align | Personas who oppose | Personas who partially agree with caveats |
```

**Deep-dive mode:** end with 2-3 follow-up questions the persona would ask, based on their decision factors and pain points.

### Step 5: Continue or close

Ask the user:
- "Want to probe deeper on any persona's reaction?"
- "Want to switch modes or ask a different question?"
- "Ready to capture findings and move on?"

To validate job clusters with what the board said, hand off to [`/jtbd-analysis`](https://k8mak.com/skills/jtbd-analysis/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

## Output contract

Use this shape:

```
## Persona Board: {{QUESTION_SUMMARY}}

**Mode:** Panel / Deep-dive / Consensus
**Personas loaded:** N from {{PERSONA_DIRECTORY}}

---

### [Persona Name] -- [Archetype]
[3-5 sentence in-character response]

### [Persona Name] -- [Archetype]
[3-5 sentence in-character response]

...

---

### Board Summary / Consensus Matrix / Follow-up Questions
[Mode-specific synthesis]
```

- [ ] The header names the mode and how many personas were loaded from which directory.
- [ ] Every responding persona has a 3-5 sentence response that takes a position: an opinion, not a summary.
- [ ] Anything the persona file doesn't cover is marked "[Extrapolated: persona file doesn't address this directly]".
- [ ] Panel mode ends with a board summary (agreement, splits, surprises); consensus mode with the matrix and a strategic implication per split; deep-dive mode with 2-3 follow-up questions.
- [ ] "All personas agree" appears only if they literally all do.
- [ ] No em-dashes in the output. Use en-dashes or commas.

## Ruled out

- Never flatten disagreement into false consensus. Divergence is signal; personas with different ICP tiers will naturally disagree, and that's the point.
- Never write "all personas agree" unless they literally all do.
- Never invent an answer for a persona the question doesn't apply to (for example, pricing for a persona who won't pay); say so explicitly.
- Never break character to give a neutral summary in a persona's slot.

## Not covered

- Creating the personas the board loads: use [`/persona-create`](https://k8mak.com/skills/persona-create/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Validating job clusters: use [`/jtbd-analysis`](https://k8mak.com/skills/jtbd-analysis/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Hearing from real users rather than simulated ones: use [`/interview-plan`](https://k8mak.com/skills/interview-plan/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
