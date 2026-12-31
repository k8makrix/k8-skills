# Remediation plan templates

Templates for [`/accessibility-remediation-plan`](../SKILL.md). Step 2 uses the categories block, Step 4 the story template, Step 5 the plan.

## Remediation categories (Step 2)

```
## Remediation Categories

### Quick fixes (< 1 hour each)
- (Finding) -- (fix: e.g., "Add alt text to 12 product images")
- (Finding) -- (fix)

### Component-level fixes (1-3 days each)
- (Finding) -- (fix: e.g., "Rebuild custom dropdown with ARIA combobox pattern")
- (Finding) -- (fix)

### Architectural changes (1+ sprints each)
- (Finding) -- (fix: e.g., "Implement skip navigation and landmark regions site-wide")
- (Finding) -- (fix)

### Design changes required
- (Finding) -- (what design needs to provide: e.g., "Focus indicator styles for all interactive elements")
- (Finding) -- (what design needs to provide)

### Third-party or dependency issues
- (Finding) -- (what's blocked: e.g., "Date picker library lacks keyboard support -- evaluate alternatives")
- (Finding) -- (what's blocked)
```

## Remediation story (Step 4)

```
## Remediation Story: {{finding title}}

**Priority:** P0 / P1
**Category:** Quick fix / Component / Architectural / Design
**WCAG criterion:** {{criterion ID and name}}
**Effort:** {{size: XS / S / M / L / XL}}

**Description:**
(What's broken, who it affects, and what "fixed" looks like)

**Acceptance criteria:**
- [ ] (Specific testable fix -- e.g., "All form inputs have programmatically associated labels via <label> or aria-labelledby")
- [ ] (Verification method -- e.g., "Passes axe-core scan with zero violations for this component")
- [ ] (AT verification -- e.g., "VoiceOver reads input labels correctly when navigating the form")

**Dependencies:** (design changes, library upgrades, or other stories that must complete first)
```

## The plan (Step 5)

---

## Accessibility Remediation Plan: {{product name}}

**Source audit date:** {{date}}
**Compliance deadline:** {{deadline or "none"}}
**Team capacity:** {{allocation description}}
**Total findings:** {{count by severity: X Critical, Y Major, Z Minor}}

### Sprint roadmap

| Sprint | Focus | Stories | Expected outcome |
|--------|-------|---------|-----------------|
| Sprint 1 | Quick fixes + P0 criticals | (story list) | (what improves) |
| Sprint 2 | P0 component fixes | (story list) | (what improves) |
| Sprint 3 | P1 items | (story list) | (what improves) |
| Sprint 4+ | P2 items, design changes | (story list) | (what improves) |

### Capability gaps

(Skills or tools the team needs but doesn't have. For example: "No one on the team has tested with a screen reader. Recommend a 2-hour training session before Sprint 2.")

### Progress tracking

| Finding | Severity | Priority | Sprint | Status | Verified |
|---------|----------|----------|--------|--------|----------|
| (finding) | Critical | P0 | 1 | Not started | -- |
| (finding) | Major | P1 | 2 | Not started | -- |

### Definition of done for remediation

- Fix implemented and code reviewed
- Automated a11y check passes (axe-core or Lighthouse)
- Manual test with keyboard navigation passes
- Screen reader verification for Critical and Major items
- Regression test added to prevent reintroduction
