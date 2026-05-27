---
mode: agent
description: "Fix broken frontend tests by resolving JSDOM gaps, async timing issues, framework mocks, and flaky render behavior"
tools: ["bash", "glob", "grep", "view", "edit"]
---

# Fix Broken Frontend Tests

Repair failing frontend tests without changing production code.

## Critical Rule
**Never modify production/source files.** Only update tests, setup files, and test-only helpers.

## Step 1 — Reproduce Failures
Run the existing test command and capture:
- compile errors
- runtime errors
- missing DOM/browser API failures
- `act()` warnings
- fake timer / async deadlocks
- React 18 concurrent rendering issues

## Step 2 — Match Known Patterns

### JSDOM / Browser API Gaps
- `IntersectionObserver` missing → add global mock in setup
- `ResizeObserver` missing → add global mock in setup
- `matchMedia` missing → add global mock returning listener stubs
- `scrollTo` missing → mock with `jest.fn()` / `vi.fn()`
- `crypto.randomUUID` missing → polyfill or mock
- `TextEncoder` / `TextDecoder` missing → polyfill in setup
- `fetch`, `Request`, `Response`, `Headers` missing or incompatible → mock or polyfill in setup, or fully mock `next/server`

### Next.js-Specific Failures
- mock `next/navigation` globally
- mock `next/link` as pass-through
- mock `next/image` as plain image
- mock `next/server` response helpers for route handler tests
- use `jest.resetModules()` + dynamic import for env-dependent modules
- wrap Suspense-sensitive search param components when needed

### Async Rendering Problems
- replace premature assertions with `findBy*` / `waitFor`
- await `userEvent` actions
- flush pending promises after mocked async work
- for Vue, use `nextTick()` / `flushPromises()`
- for Angular, use `fakeAsync`, `tick`, and `detectChanges()` coherently

### `act()` Warnings
- await stateful interactions
- avoid direct invocation of implementation details when user events are possible
- ensure timers and promise queues are advanced before assertions

### Timer Mocking
- when using fake timers, also flush microtasks
- restore real timers in `afterEach`
- do not mix real and fake timers casually inside the same test

### React 18+ Concurrent Features
- avoid assuming immediate DOM updates
- use async assertions after transitions
- ensure provider wrappers match real runtime requirements

### Mock Hygiene
- clear/reset mocks between tests
- reset modules when import-time env capture exists
- avoid over-mocking internal child components unless isolation is necessary

## Step 3 — Apply Fixes Incrementally
1. Fix setup-level problems first.
2. Re-run the affected suite.
3. Fix file-specific issues next.
4. Re-run the project suite.
5. Generate coverage to confirm stability.

## Step 4 — Report

```markdown
## Frontend Test Fix Report
- Failures fixed: N
- Setup files updated: [...]
- Main patterns applied: [...]
- Remaining blocked tests: [...]
- Production code modified: ❌ None
```
