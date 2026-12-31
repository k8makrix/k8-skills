# Assistive technology scenarios and plan template

Long form for [`/accessibility-test-plan`](../SKILL.md). Step 2 uses the scenario patterns, Step 4 the plan template.

## Scenario patterns (Step 2)

Write one set per critical user flow, from the perspective of the assistive technology user.

**Screen reader scenarios:**
```gherkin
Scenario: [A11y] Screen reader announces form labels
  Given a user navigating with VoiceOver
  When they tab to the email input field
  Then VoiceOver announces "Email address, text field"

Scenario: [A11y] Screen reader announces error messages
  Given a user navigating with VoiceOver
  When they submit a form with invalid email
  Then VoiceOver announces the error message associated with the email field
```

**Keyboard navigation scenarios:**
```gherkin
Scenario: [A11y] All interactive elements reachable by keyboard
  Given a user navigating with keyboard only
  When they tab through the page
  Then every button, link, and form field receives focus in logical order

Scenario: [A11y] Focus is visible on all interactive elements
  Given a user navigating with keyboard only
  When they tab to a button
  Then the button shows a visible focus indicator meeting 3:1 contrast ratio
```

**Dynamic content scenarios:**
```gherkin
Scenario: [A11y] Screen reader announces live region updates
  Given a user navigating with a screen reader
  When a toast notification appears
  Then the screen reader announces the notification content

Scenario: [A11y] Modal traps focus appropriately
  Given a user navigating with keyboard only
  When a modal dialog opens
  Then focus moves to the modal
  And tab cycling stays within the modal until dismissed
```

## Plan template (Step 4)

---

## Accessibility Test Plan: {{product_or_feature}}

**Date:** {{date}}
**WCAG target:** {{level}}
**Assistive technologies:** {{list}}

### Automated checks (run in CI)

| Check | Tool | WCAG criterion | Pass/Fail |
|---|---|---|---|
| Color contrast (4.5:1 text, 3:1 UI), measured on composited pixels | axe-core | 1.4.3, 1.4.11 | |
| Images have alt text | axe-core | 1.1.1 | |
| Form inputs have labels | axe-core | 1.3.1, 4.1.2 | |
| Heading hierarchy is logical | axe-core | 1.3.1 | |
| ARIA roles are valid | axe-core | 4.1.2 | |

### Manual test scenarios (Gherkin)

(All assistive technology Gherkin scenarios, grouped by interaction type)

### Testing schedule

| Test type | When | Who | Time estimate |
|---|---|---|---|
| Automated scan | Every PR (CI) | Automated | 2 min |
| Keyboard navigation | Per feature | Engineer or QA | 15 min |
| Screen reader testing | Per release | QA with AT experience | 30 min |
