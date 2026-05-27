---
mode: agent
description: "Audit frontend tests for quality, missing behaviors, poor mocks, and accessibility coverage gaps"
tools: ["bash", "glob", "grep", "view"]
---

# Analyze Existing Frontend Tests

Audit the existing frontend test suite before creating new tests.

## Step 1 — Find Existing Tests
Search for:

- `*.test.ts`, `*.test.tsx`, `*.test.js`, `*.test.jsx`
- `*.spec.ts`, `*.spec.tsx`, `*.spec.js`, `*.spec.jsx`
- Angular `*.spec.ts`
- `__tests__/`, `tests/`
- setup files and custom test utilities

## Step 2 — Classify Test Types
Tag each test file as one or more of:

- component rendering test
- user interaction test
- form validation test
- hook/composable/store test
- API integration boundary test (mocked)
- route/navigation test
- snapshot test
- accessibility-focused test

## Step 3 — Evaluate Quality
For representative tests, assess:

- whether they assert user-visible behavior
- whether they rely on brittle implementation details
- whether they overuse snapshots
- whether they mock internal components unnecessarily
- whether async behavior is handled correctly
- whether accessibility assertions exist
- whether test data is readable and reusable

## Step 4 — Run the Suite
Use the project's existing commands to:

1. compile
2. run the tests
3. generate coverage

Capture:
- pass/fail counts
- setup/runtime errors
- coverage numbers
- warnings such as `act()` or missing DOM APIs

## Step 5 — Gap Analysis
Build a gap table focused on frontend behavior:

| Source File | Existing Test Type | Coverage % | Missing Scenarios |
|---|---|---|---|
| `ContactForm.tsx` | render + submit | 48% | invalid email, API failure, accessibility error text |

Include gaps such as:
- loading states
- error states
- success states
- route transitions
- state management behavior
- keyboard interactions
- ARIA/label coverage
- async data refresh

## Step 6 — Recommendations
Prioritize by impact:

1. route/page tests with low coverage
2. forms and auth flows
3. hooks/composables/stores without tests
4. logic-heavy shared components
5. brittle tests that need stabilization before expansion

## Step 7 — Output Format

```markdown
## Frontend Test Audit Report
- Total test files: N
- Test runner: [...]
- Current line coverage: X%
- Notable setup issues: [...]

### Quality Findings
- ...

### Highest-Value Gaps
1. ...
2. ...
3. ...
```
