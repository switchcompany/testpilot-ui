---
mode: agent
description: "Generate frontend coverage reports and convert them into prioritized file-level test targets"
tools: ["bash", "glob", "grep", "view"]
---

# Generate Frontend Coverage Report

Generate and interpret coverage for a frontend project.

## Step 1 — Detect the Coverage Path
Use the framework's configured tooling first.

Common defaults:

| Stack | Typical Command | Coverage Engine |
|---|---|---|
| Jest / `next/jest` | `npm test -- --coverage` | Istanbul |
| Vitest | `vitest run --coverage` | c8 / V8 |
| Angular | `ng test --watch=false --code-coverage` | `karma-coverage` |

## Step 2 — Verify Configuration
Check for:

- `collectCoverage`
- `collectCoverageFrom`
- `coverageDirectory`
- `coverageThreshold`
- excludes for generated files, stories, mocks, build outputs, and declaration files

Recommended inclusion patterns:

```text
src/**/*.{js,jsx,ts,tsx,vue,svelte}
app/**/*.{js,jsx,ts,tsx}
components/**/*.{js,jsx,ts,tsx,vue,svelte}
```

Recommended exclusions when appropriate:

```text
**/*.d.ts
**/*.stories.*
**/__mocks__/**
**/coverage/**
**/dist/**
**/.next/**
**/node_modules/**
```

## Step 3 — Run Coverage
Use the repo's existing command. Prefer full-project coverage first, then scoped coverage in targeted mode when supported.

## Step 4 — Parse Output
Read whichever report the tool provides:

- `coverage/coverage-summary.json`
- `coverage/lcov.info`
- Jest console summary
- Vitest coverage summary
- Angular HTML/LCOV outputs

Capture:
- overall line coverage
- branch coverage when available
- file-level or component-level breakdown
- obvious exclusion or instrumentation problems

## Step 5 — Prioritize Frontend Targets
Prioritize files with:

- many uncovered lines
- user-facing behavior
- forms or auth logic
- async data loading
- routing logic
- state management logic

Prioritize these categories before low-value presentational components:
- pages/routes
- forms
- hooks/composables/stores
- logic-heavy shared components
- navigation/auth boundaries

## Step 6 — Output Format

```markdown
## Frontend Coverage Report
- Overall line coverage: X%
- Overall branch coverage: Y%
- Coverage engine: Istanbul / c8 / karma-coverage
- Report path: `coverage/...`

### Highest-Priority Gaps
| File | Coverage % | Missed Lines | Why It Matters |
|---|---|---:|---|
| `src/app/contact/page.tsx` | 38% | 42 | route entry + form submission |

### Notes
- ...
```

Keep the raw numbers because rollback protection depends on them.
