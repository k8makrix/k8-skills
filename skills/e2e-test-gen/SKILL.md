---
name: e2e-test-gen
description: >-
  Generate failing Playwright e2e tests from Gherkin acceptance criteria before
  implementation begins. Use when a story has Gherkin AC and you want tests
  that verify what the user sees, so agents can implement code to make them
  pass. Triggers: "e2e tests from AC", "Playwright tests", "failing e2e tests",
  "red phase e2e", "Gherkin to Playwright".
status: experimental
updated: 2026-12-24
category: Engineering
version: 1.0.0
license: MIT
distribution: public
tags: [testing, automation, engineering]
---

# /e2e-test-gen -- Generate failing e2e tests from Gherkin AC using Playwright [Experimental]

Use this when you have a user story with Gherkin acceptance criteria and want to generate failing end-to-end tests before implementation begins. It is the engineer-facing counterpart to [`/tdd-tests`](../tdd-tests/SKILL.md): instead of unit tests, it generates Playwright e2e tests that verify what the user actually experiences. In AI-assisted development, unit tests verify how the agent implemented something; e2e tests verify what the user sees. The testing pyramid is inverting, with e2e tests as the primary validation mechanism, and this skill operationalizes that shift. The ideal PM-to-engineer handoff: the PM writes Gherkin AC, the engineer (or this skill) generates failing e2e tests, and then agents implement code to make the tests pass. You walk away with a test file that fails on purpose (the Red phase).

> **Related skills:** Complements [`/tdd-tests`](../tdd-tests/SKILL.md) (unit test generation). Uses AC from [`/story-write`](https://k8mak.com/skills/story-write/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills). Expanded AC from [`/test-case-design`](../test-case-design/SKILL.md) and [`/edge-case-hunt`](../edge-case-hunt/SKILL.md) make better tests.

## You provide

- `{{user_story}}`: the full story with Gherkin acceptance criteria. If it has no Gherkin AC, stop and send the user to [`/story-write`](https://k8mak.com/skills/story-write/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) first.
- `{{test_framework}}`: default Playwright with TypeScript. Alternatives: Cypress, Playwright with Python.
- `{{base_url}}`: the application's local dev URL, for example `http://localhost:3000`.
- `{{existing_tests}}` (optional): an existing e2e test file, so new tests match the team's conventions.
- `{{auth_setup}}`: whether the app requires login and how tests should authenticate (stored state, API login, test fixtures).
- `{{mcp_integration}}`: whether the Playwright MCP server is connected. If so, tests can interact with the running app directly.

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing. If the story doesn't have Gherkin AC, direct the user to [`/story-write`](https://k8mak.com/skills/story-write/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) first.

### Step 2: Map AC to e2e test scenarios

For each Gherkin scenario, generate a Playwright test:

- **Given** → page navigation + state setup (API calls, fixtures, or UI setup steps)
- **When** → user interactions (click, fill, select, navigate)
- **Then** → assertions on visible page state (text content, element visibility, URL, toast messages)

```typescript
// Example structure (Playwright + TypeScript)
import { test, expect } from '@playwright/test';

test.describe('{{Feature name}}', () => {

  // Scenario 1: {{Scenario name from AC}}
  test('should {{expected behavior from Then clause}}', async ({ page }) => {
    // Given: {{setup from Given clause}}
    await page.goto('/path');

    // When: {{action from When clause}}
    await page.getByRole('button', { name: 'Submit' }).click();

    // Then: {{assertion from Then clause}}
    await expect(page.getByText('Success')).toBeVisible();
  });

  // Scenario 2: {{Error path scenario}}
  test('should {{error handling behavior}}', async ({ page }) => {
    // Given: {{error setup}}
    // When: {{action that triggers error}}
    // Then: {{error assertion}}
  });
});
```

### Step 3: Apply e2e-specific patterns

Beyond the AC mapping, apply these e2e testing patterns.

**Selector strategy:**
- Prefer `getByRole`, `getByText`, `getByLabel` over CSS selectors.
- Use `data-testid` only when semantic selectors aren't specific enough.

**Async handling:**
- Use Playwright's built-in auto-waiting (no explicit waits).
- For API-dependent state, use `page.waitForResponse` or `page.route` for mocking.
- For animations and transitions, use `toBeVisible()`, which auto-retries.

**Test isolation:**
- Each test sets up its own state (no shared state between tests).
- Use `test.beforeEach` for common navigation, not shared data.
- API-based setup is faster than UI-based setup for preconditions.

### Step 4: Check for missing e2e coverage

After mapping all AC, review for e2e-specific gaps:
- **Visual states not in AC:** loading spinners, skeleton screens, empty states.
- **Navigation flows:** back button behavior, deep links, browser refresh.
- **Responsive behavior:** if the feature has mobile breakpoints, add viewport-specific tests.
- **Accessibility assertions:** focus management, aria labels, keyboard navigation.

Propose additional tests marked as "e2e coverage beyond AC".

### Step 5: Review with the user

Present the test file and ask:
- Do the selectors match your app's actual UI? (Role names, button text, labels.)
- Is the auth setup realistic for your test environment?
- Any tests that should use API mocking vs. hitting real endpoints?
- Ready to run these and confirm they all fail (Red phase)?

## Output contract

Present the test file as a code block. The user saves it to their test directory and runs `npx playwright test` to confirm all tests fail.

- [ ] Every Gherkin scenario has at least one test, with a `// Scenario N: (name)` comment for traceability.
- [ ] Every test has Given, When and Then comments mapped to setup, interaction and assertion.
- [ ] No implementation code: every test fails when run.
- [ ] Assertions are on visible text, element state or URL changes only.
- [ ] Selectors are semantic (`getByRole`, `getByText`, `getByLabel`), with `data-testid` only where those are not specific enough.
- [ ] No explicit waits and no shared state between tests.
- [ ] Test names describe user behavior ("should display error when email is invalid").
- [ ] Extra tests from Step 4 are marked "e2e coverage beyond AC".
- [ ] If `{{existing_tests}}` was given, the file matches its selector, setup and structure patterns.

## Writing guidelines

- **Tests must fail.** Every test should fail when run.
- **Test what users see.** Assert on visible text, element state, URL changes.
- **One flow per test.** Each test verifies one user journey. If a test name includes "and", consider splitting.
- **Clear test names.** Describe the user behavior: "should display error when email is invalid", not "test email validation".
- **Match team conventions.** If the user provides an existing test file, match their patterns for selectors, setup and structure.
- **Prefer real interactions.** Click buttons, fill forms, navigate.
- **Comment the AC mapping.** Include `// Scenario N: (name)` comments so the AC-to-test traceability is visible.

## Ruled out

- Never write implementation code.
- Never assert on DOM structure, class names, or internal state.
- Never use fragile selectors (class names, nth-child, DOM structure).
- Never shortcut interactions with `page.evaluate()` unless setting up preconditions.
- Never generate tests from a story without Gherkin AC; send it to `/story-write` first.

## Not covered

- Unit tests from AC: use [`/tdd-tests`](../tdd-tests/SKILL.md).
- Writing the story and its Gherkin AC: use [`/story-write`](https://k8mak.com/skills/story-write/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Expanding AC with BVA and ECP before generating: use [`/test-case-design`](../test-case-design/SKILL.md).
- Finding edge cases to add as scenarios: use [`/edge-case-hunt`](../edge-case-hunt/SKILL.md).
- AI-generated tests across e2e, integration and unit levels with review annotations: use [`/ai-test-gen`](../ai-test-gen/SKILL.md).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
