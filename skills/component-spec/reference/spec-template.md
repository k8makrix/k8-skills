# Component spec template

Output template for [`/component-spec`](../SKILL.md). The first block is the component README. The blocks after it are the full spec, one per process step.

## The component README shape

Every spec opens with a README in these six parts, in this order:

1. **Purpose.** One sentence: what problem the component solves.
2. **Category.** Navigation, Input, Feedback, Layout, Data Display or Action.
3. **When to use, by variant.** One line per variant, plus when to use a neighbouring component instead.
4. **The consumer provides.** Every slot, prop or piece of content the caller must supply.
5. **Rules.** Do and don't, as imperative bullets naming tokens.
6. **Props.** Name, type, default, required. Copied from the code's types, never paraphrased.

```
## {{Component Name}}

**Purpose:** (One sentence -- when and why to use this component)
**Category:** (Navigation / Input / Feedback / Layout / Data Display / Action)

### When to use, by variant
- **(Variant):** (when)
- Use **{{alternative}}** instead when: (scenario)

### The consumer provides
- (Every slot, prop or piece of content the caller must supply)

### Rules
- (Do and don't, as imperative bullets naming tokens)

### Props

| Prop | Type | Default | Required |
|------|------|---------|----------|
| (copied from the code's types) | | | |
```

## Step 2: Anatomy

```
### Anatomy

| Part | Required? | Description |
|------|-----------|-------------|
| (e.g., Label) | Yes / No | (What it is and where it appears) |
| (e.g., Icon) | No | (Leading or trailing icon slot) |
| (e.g., Helper text) | No | (Supplementary text below the input) |
```

## Step 3: Variants

```
### Variants

| Variant | When to use | Visual difference |
|---------|-------------|-------------------|
| Primary | Default, main actions | (describe) |
| Secondary | Supporting actions alongside primary | (describe) |
| Destructive | Irreversible actions (delete, remove) | (describe) |
| Ghost/Tertiary | Low-emphasis actions, inline links | (describe) |
```

## Step 4: States

```
### States

| State | Visual treatment | Behavior |
|-------|-----------------|----------|
| Default | (describe) | Ready for interaction |
| Hover | (describe change) | Cursor changes, visual feedback |
| Focus | (describe focus indicator) | Keyboard navigation indicator, meets 3:1 contrast |
| Active/Pressed | (describe) | Visual feedback during click/tap |
| Disabled | (describe -- reduced opacity, no pointer) | Non-interactive, skip in tab order |
| Loading | (describe -- spinner, skeleton, progress) | Blocks re-submission, shows progress |
| Error | (describe -- border color, icon, message) | Connected to error message via aria-describedby |
| Success | (describe) | Confirmation feedback |
```

## Step 5: Accessibility

```
### Accessibility

| Requirement | Implementation |
|------------|----------------|
| **Role** | (ARIA role if not implicit -- e.g., role="dialog") |
| **Keyboard** | (How to operate -- Enter, Space, Escape, Arrow keys) |
| **Focus management** | (Tab order, focus trap if modal, return focus on close) |
| **Screen reader** | (What is announced -- label, state, live region updates) |
| **Color independence** | (Icons, borders, or text supplement color indicators) |
| **Target size** | (Minimum 24x24px per WCAG 2.5.8, 44x44px recommended for touch) |
| **Motion** | (Respects prefers-reduced-motion? Describe reduced behavior) |
```

## Step 6: Usage guidelines

```
### Do / Don't

| Do | Don't |
|----|-------|
| (Correct usage example) | (Common misuse to avoid) |
| (Correct usage example) | (Common misuse to avoid) |

### Content guidelines
- Label text: (rules -- e.g., "2-4 words, sentence case, start with verb")
- Helper text: (rules -- e.g., "One sentence max, no period")
- Error text: (rules -- e.g., "State what went wrong and how to fix it")

### When to use vs. alternatives
- Use **{{this component}}** when: (scenario)
- Use **{{alternative}}** instead when: (scenario)
```
