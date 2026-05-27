---
mode: agent
description: "Frontend test orchestrator — analyze UI architecture, repair failing tests, and iteratively generate coverage-focused frontend tests"
tools: ["bash", "glob", "grep", "view", "edit", "create"]
---

# TestPilot UI — Full Workflow

This is the primary orchestrator for TestPilot UI.

## Phase -1 — Load Learnings
1. Read `.github/agent-config.yml`.
2. Read central `LEARNINGS.md` if `central_agent_path` exists.
3. Read local `LEARNINGS.md`.
4. After stack detection, load the matching `knowledge-packs/*.md` file.

## Phase 0 — User Gate
Ask the user which mode to run:

1. **Full frontend run** — analyze the whole app and generate tests
2. **Specific components/pages/hooks only** — write tests only for requested targets
3. **Analyze only** — architecture + existing test audit, no test generation

If the user selects targeted mode, request concrete files, routes, components, hooks, or stores.

## Phase 1 — Detect Tech Stack
Run `detect-tech-stack.prompt.md`.

Record:
- framework
- test runner
- component test library
- DOM environment
- coverage tool
- package manager
- rendering model (SSR/CSR/SSG/hybrid)
- state management and routing approach

## Phase 2 — Deep Frontend Analysis
Run `analyze-project.prompt.md`.

Focus on:
- page/layout/component tree
- routes and protected navigation
- state management
- API layer and data fetching patterns
- auth and form flows
- SSR/CSR boundaries and middleware

## Phase 3 — Existing Test Audit
Run `analyze-existing-tests.prompt.md`.

Output must include:
- baseline test health
- baseline coverage
- top missing behavioral scenarios
- brittle or low-value tests worth improving

## Phase 3.5 — Fix Broken Frontend Tests
Run `fix-broken-tests.prompt.md`.

Prioritize fixes that unblock the existing suite:
- JSDOM/browser API gaps
- Next.js route/runtime mocks
- async rendering warnings
- failing provider or store wrappers
- timer and fetch mock issues

Re-run the suite and coverage after fixes.

Record:
- `BASELINE_COVERAGE`
- `POST_FIX_COVERAGE`
- `BEST_COVERAGE = max(BASELINE_COVERAGE, POST_FIX_COVERAGE)`

## Phase 4 — Iterative Test Generation
Run `write-unit-tests.prompt.md` in batches.

Suggested loop:

```text
ITERATION = 1
MAX_ITERATIONS = 5
TARGET = 90
BEST_COVERAGE = current best
STALL_COUNT = 0
```

For each iteration:

1. Read the latest coverage report.
2. Rank gaps by `uncovered testable lines × user/business impact`.
3. Prefer these frontend targets:
   - route pages
   - auth and form flows
   - logic-heavy components
   - hooks/composables/stores
   - navigation/middleware behavior
   - API interaction boundaries (mocked)
4. Generate tests in project-native style.
5. Run tests and coverage.
6. Compare with `BEST_COVERAGE`.

### Rollback Protection

If `NEW_COVERAGE < BEST_COVERAGE`:
1. Identify the new or modified test files from this iteration.
2. Fix leaked mocks, unstable timing, async race conditions, or environment setup gaps.
3. Re-run tests and coverage.
4. If coverage still dropped, remove only the problematic iteration changes.
5. Confirm the project is back at or above `BEST_COVERAGE` before continuing.
6. Increment `STALL_COUNT`.

If `NEW_COVERAGE >= BEST_COVERAGE`:
- update `BEST_COVERAGE`
- reset `STALL_COUNT` when the gain is meaningful
- increment `STALL_COUNT` when gains are below 2 percentage points

### Exit Conditions
Stop when any of the following is true:
- target coverage reached
- max iterations reached
- two consecutive low-gain iterations
- remaining files are not unit-testable without real infrastructure

## Phase 5 — Final Report
Output:

```markdown
## TestPilot UI — Final Report
- Mode: Full / Targeted / Analyze only
- Stack: [framework + runner + coverage]
- Baseline coverage: X%
- Final coverage: Y%
- Improvement: +Z%
- Broken tests fixed: N
- Test files created: [...]
- Test files updated: [...]
- Remaining gaps: [...]
- Production code modified: ❌ None
```

## Phase 6 — Self-Learning
Run `self-learn.prompt.md`.

Capture:
- new framework-specific fixes
- new environment or mocking patterns
- coverage or tooling workarounds
- high-yield test strategies discovered in this project
