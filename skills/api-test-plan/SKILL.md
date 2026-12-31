---
name: api-test-plan
description: >-
  Design Gherkin test scenarios for every endpoint of a REST, GraphQL or gRPC
  API: success, error, auth, pagination and rate limiting, each with a test
  level. Use when an API needs a structured test plan that PMs can review and
  engineers can implement. Triggers: "API test plan", "test scenarios for this
  API", "endpoint test coverage", "API Gherkin".
status: experimental
updated: 2026-10-19
category: Engineering
version: 1.0.0
license: MIT
distribution: public
tags: [testing, api, engineering]
---

# /api-test-plan -- Design API test scenarios from endpoint specs [Experimental]

Use this when you have an API (REST, GraphQL or gRPC) and need structured test scenarios. It generates Gherkin scenarios for each endpoint covering success, error, auth, pagination and rate limiting, and recommends a test level for each. It serves two audiences: PMs define what to test, engineers implement the tests. You walk away with an API test plan: an endpoint coverage table, Gherkin scenarios grouped by endpoint and a priority order.

> **Related skills:** Follows [`/test-strategy`](../test-strategy/SKILL.md), which decides where API tests fit in the overall strategy. Use [`/test-case-design`](../test-case-design/SKILL.md) to expand scenarios with BVA and ECP. Feeds [`/e2e-test-gen`](../e2e-test-gen/SKILL.md) for Playwright tests and [`/tdd-tests`](../tdd-tests/SKILL.md) for unit and integration tests.

## You provide

- `{{api_spec}}`: an OpenAPI/Swagger doc, an endpoint list, or the routes pasted in.
- `{{auth_model}}`: how the API is authenticated (API key, OAuth, JWT, session).
- `{{critical_endpoints}}`: the endpoints that matter most (high traffic, user-facing, revenue-impacting).
- `{{known_risks}}`: endpoints that have broken before or handle sensitive data.
- `{{test_level}}`: contract, integration, e2e, or all.
- `{{api_name}}`: the API's name for the plan header.

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing.

### Step 2: Map endpoints to scenarios

For each endpoint in `{{api_spec}}`, generate Gherkin scenarios across these categories.

**Success paths:**
```gherkin
Scenario: [Success] GET /resource returns list
  Given an authenticated user with valid permissions
  When they request GET /resource
  Then the response status is 200
  And the response body contains a list of resources
```

**Error handling:**
```gherkin
Scenario: [Error] GET /resource/:id with invalid ID returns 404
  Given an authenticated user
  When they request GET /resource/nonexistent-id
  Then the response status is 404
  And the error message describes what was not found
```

**Auth and authorization:**
```gherkin
Scenario: [Auth] GET /resource without token returns 401
  Given no authentication token
  When they request GET /resource
  Then the response status is 401

Scenario: [AuthZ] GET /admin-resource as regular user returns 403
  Given a user with role "member"
  When they request GET /admin-resource
  Then the response status is 403
```

**Pagination (if applicable):**
```gherkin
Scenario: [Pagination] GET /resource with page parameter
  Given 50 resources exist
  When they request GET /resource?page=2&limit=10
  Then the response contains 10 resources
  And the response includes pagination metadata
```

**Rate limiting (if applicable):**
```gherkin
Scenario: [Rate Limit] Excessive requests return 429
  Given an authenticated user
  When they send 100 requests to GET /resource within 1 minute
  Then requests beyond the limit return status 429
  And the response includes a Retry-After header
```

### Step 3: Classify by test level

| Scenario type | Recommended test level | Rationale |
|---|---|---|
| Success paths | Integration | Verify real data flow without UI overhead |
| Error handling | Integration | Cheap to test, high value for reliability |
| Auth/AuthZ | Integration + E2e | Integration for logic, e2e for full flow |
| Pagination | Integration | Verify query logic |
| Rate limiting | E2e or manual | Hard to test in unit tests, needs real infra |

### Step 4: Generate the plan

```markdown
## API Test Plan: {{api_name}}

**Date:** {{date}}
**Endpoints covered:** {{count}}
**Total scenarios:** {{count}}

### Endpoint coverage

| Endpoint | Method | Success | Error | Auth | Pagination | Rate limit | Total |
|---|---|---|---|---|---|---|---|
| {{path}} | {{method}} | {{count}} | {{count}} | {{count}} | {{count}} | {{count}} | {{count}} |

### Gherkin scenarios by endpoint

#### {{METHOD}} {{/path}}

(All Gherkin scenarios for this endpoint, grouped by category)

### Priority order

1. {{highest priority endpoint -- why}}
2. {{second priority -- why}}
```

### Step 5: Review

Ask:
- Do the scenarios cover the right endpoints?
- Any endpoints I missed or that need more depth?
- Which test level fits your team's setup?
- Ready to feed these to [`/tdd-tests`](../tdd-tests/SKILL.md) or [`/e2e-test-gen`](../e2e-test-gen/SKILL.md)?

## Output contract

- [ ] Every endpoint in the spec appears in the coverage table, and its row totals match the scenarios listed under it.
- [ ] Every endpoint has at least one happy-path and one unhappy-path scenario.
- [ ] Every authenticated endpoint has auth scenarios.
- [ ] Every scenario is in Gherkin, tagged with its category, and states the status code; error scenarios also state the error message or response shape.
- [ ] Every scenario type has a recommended test level from Step 3.
- [ ] The priority order gives a reason for each endpoint.
- [ ] An engineer could implement the plan without additional context.
- [ ] Presented in the conversation, ready to feed to test generation skills or to implement directly.

## Ruled out

- Never write a scenario outside Gherkin. The format is what traces it back to AC.
- Never skip auth scenarios for an authenticated API. They are non-negotiable.
- Never cover only the happy path for an endpoint.
- Never leave status codes, error messages or response shapes vague.

## Not covered

- Deciding where API tests fit in the overall test strategy: use [`/test-strategy`](../test-strategy/SKILL.md).
- Expanding scenarios with boundary value analysis and equivalence partitioning: use [`/test-case-design`](../test-case-design/SKILL.md).
- Writing Playwright tests from the scenarios: use [`/e2e-test-gen`](../e2e-test-gen/SKILL.md).
- Writing unit and integration tests from the scenarios: use [`/tdd-tests`](../tdd-tests/SKILL.md).
- Generating tests directly from AC or code with AI: use [`/ai-test-gen`](../ai-test-gen/SKILL.md).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
