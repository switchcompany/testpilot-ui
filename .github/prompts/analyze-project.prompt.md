---
mode: agent
description: "Analyze frontend architecture: routes, component tree, state, API layer, auth flows, and rendering boundaries"
tools: ["bash", "glob", "grep", "view"]
---

# Analyze Frontend Project

Produce a practical architecture report that helps test generation.

## Step 1 — Map the UI Surface
Build a two-level map of:

- pages/routes
- layouts/templates
- feature folders
- shared components
- hooks/composables
- stores/reducers
- API or service directories
- test setup and fixture directories

## Step 2 — Component Tree and Route Analysis
For each important route or page, document:

- route path or file path
- parent layout/template
- primary child components
- data dependencies
- auth requirements
- SSR/CSR/server-component status

Produce a route-centric tree such as:

```text
/contact
  ├─ ContactPage
  ├─ ContactForm
  ├─ FormFieldGroup
  └─ SubmissionBanner
```

## Step 3 — State Management Analysis
Detect and document:

- stores, reducers, slices, atoms, contexts, composables
- selector patterns
- actions, dispatchers, store mutations
- async side effects and caching
- provider hierarchy used in tests

## Step 4 — API Layer and Backend Flow Awareness
Identify:

- fetch/axios clients
- GraphQL clients and hooks
- server actions or route handlers
- response shapes used by the UI
- retries, error parsing, fallback behaviors
- loading, success, and failure state transitions

Explicitly trace important flows such as:
- login / signup / verify / logout
- contact form submission
- search + debounce + results rendering
- paginated or infinite-scroll listings
- protected route redirect behavior

## Step 5 — Forms and Validation
Capture for each important form:

- validation library and schema source
- client-side validation rules
- server-side error propagation
- disabled/loading/success states
- analytics or tracking side effects

## Step 6 — Rendering and Runtime Boundaries
Note:

- server components vs client components
- hydration-sensitive components
- middleware and route guards
- suspense boundaries
- environment-dependent modules

## Step 7 — Testability Ranking
Rank files/features by test value:

1. route/page components
2. auth flows
3. form-heavy features
4. logic-heavy shared components
5. hooks/composables/stores
6. navigation and middleware behavior
7. purely presentational UI

## Step 8 — Output Format

```markdown
## Frontend Architecture Report

### High-Level Summary
- Purpose: [...]
- Framework: [...]
- Rendering model: [...]
- Key user journeys: [...]

### Route and Component Map
| Route / Entry | Layout | Key Components | Data / Auth Notes |
|---|---|---|---|
| `/contact` | `app/layout.tsx` | `ContactForm`, `SuccessBanner` | client component, API submit |

### State and Data Layer
| Area | Pattern | Files | Test Notes |
|---|---|---|---|
| Auth | Context + fetch client | `auth-context.tsx` | test transitions + redirects |

### High-Value Test Targets
1. ...
2. ...
3. ...
```
