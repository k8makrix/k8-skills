# Interaction pattern library templates

## Step 2: Identify patterns in use

```
## Interaction Pattern Inventory -- {{product name}}

### Loading patterns

| Pattern | Where used | Implementation | Consistent? |
|---------|-----------|---------------|-------------|
| Spinner (blocking) | (screens) | (duration, placement) | Yes / No |
| Skeleton screen | (screens) | (shape matches content?) | Yes / No |
| Progressive loading | (screens) | (above-fold first, rest lazy) | Yes / No |
| Optimistic update | (actions) | (show success, rollback on failure) | Yes / No |
| Background refresh | (data) | (silent update, no UI disruption) | Yes / No |

### Feedback patterns

| Pattern | Where used | Implementation | Consistent? |
|---------|-----------|---------------|-------------|
| Toast notification | (actions) | (position, duration, dismissible?) | Yes / No |
| Inline validation | (forms) | (on blur, on submit, or real-time?) | Yes / No |
| Success confirmation | (actions) | (animation, text, auto-dismiss?) | Yes / No |
| Error display | (failures) | (inline, banner, modal?) | Yes / No |
| Progress indicator | (multi-step) | (bar, steps, percentage?) | Yes / No |

### Disclosure patterns

| Pattern | Where used | Implementation | Consistent? |
|---------|-----------|---------------|-------------|
| Accordion/expand | (content) | (single or multi-expand?) | Yes / No |
| Tooltip | (help text) | (hover, click, or focus trigger?) | Yes / No |
| Popover | (details) | (trigger, dismissal, mobile behavior?) | Yes / No |
| Modal/dialog | (decisions) | (focus trap, backdrop, escape to close?) | Yes / No |
| Drawer/panel | (secondary content) | (push or overlay? Responsive behavior?) | Yes / No |

### Navigation patterns

| Pattern | Where used | Implementation | Consistent? |
|---------|-----------|---------------|-------------|
| Tab switching | (content) | (keyboard arrows, URL updates?) | Yes / No |
| Pagination | (lists) | (numbered, load more, infinite scroll?) | Yes / No |
| Back/undo | (actions) | (browser back, in-app back, undo?) | Yes / No |
| Search/filter | (collections) | (instant, debounced, submit?) | Yes / No |
```

## Step 3: Specify standard patterns

```
## Pattern Specification: {{Pattern name}}

**When to use:** (Scenario that calls for this pattern)
**When NOT to use:** (Common misapplication)
**Why it works:** (What it makes easier for the person, and how)
**Where it breaks down:** (The condition that makes even a correct use fail, and the warning sign to look for)

### Behavior
- **Trigger:** (What initiates the pattern)
- **Duration:** (How long it lasts -- timing in ms if animated)
- **Transition:** (How it appears/disappears -- fade, slide, instant)
- **Dismissal:** (How the user exits -- click outside, escape, timer, explicit close)

### States
| State | Visual | Behavior |
|-------|--------|----------|
| Entering | (how it appears) | (what happens on entry) |
| Active | (steady state) | (user can interact with...) |
| Exiting | (how it leaves) | (what happens on exit) |

### Accessibility
- **Keyboard:** (how to trigger and dismiss)
- **Screen reader:** (what's announced)
- **Motion:** (respects prefers-reduced-motion?)

### Platform variations
| Platform | Difference |
|----------|-----------|
| Desktop | (default behavior) |
| Mobile | (touch-specific adaptation -- e.g., bottom sheet instead of dropdown) |
```

## Step 4: Identify inconsistencies

```
## Consistency Report

### Inconsistencies found

| Pattern | Location A | Location B | Difference | Recommendation |
|---------|-----------|-----------|-----------|----------------|
| (pattern) | (screen) | (screen) | (how they differ) | Standardize to (version) |

### Missing patterns
- (Interaction that currently has no defined pattern -- e.g., "no standard for bulk selection")
```
