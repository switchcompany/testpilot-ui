# TestPilot UI — Architecture

## System Overview

TestPilot UI extends the TestPilot architecture with **frontend-specific intelligence**: component tree understanding, JSDOM mastery, backend flow awareness, and accessibility testing.

```
┌────────────────────────────────────────────────────────────────────────┐
│                         LAYER 1: Central Hub                          │
│                     (testpilot-ui repository)                         │
│                                                                       │
│  ┌──────────────┐  ┌──────────────┐  ┌───────────────────────────┐   │
│  │   Prompts    │  │  Knowledge   │  │     LEARNINGS.md          │   │
│  │ (frontend    │  │   Packs      │  │  (cross-project memory)   │   │
│  │  workflow)   │  │ (per-frame)  │  │                           │   │
│  └──────────────┘  └──────────────┘  └───────────────────────────┘   │
└────────────────────────────────────────────────────────────────────────┘
                              │
                    setup.sh distributes
                              │
┌─────────────────────────────▼────────────────────────────────────────┐
│              LAYER 2: Per-Project Copy (.github/)                    │
│                                                                      │
│  Frontend-Specific Analysis:                                         │
│  ┌────────────┐ ┌──────────────┐ ┌──────────────┐ ┌──────────────┐ │
│  │ Component  │ │    State     │ │   Routing    │ │  API Layer   │ │
│  │   Tree     │ │  Management  │ │  Analysis    │ │  Analysis    │ │
│  └────────────┘ └──────────────┘ └──────────────┘ └──────────────┘ │
└──────────────────────────────────────────────────────────────────────┘
                              │
                    Copilot executes
                              │
┌─────────────────────────────▼────────────────────────────────────────┐
│              LAYER 3: Test Generation Runtime                        │
│                                                                      │
│  ┌────────────────────────────────────────────────────────────────┐  │
│  │                   Test Categories                              │  │
│  │                                                                │  │
│  │  ┌────────────┐ ┌──────────┐ ┌──────────┐ ┌──────────────┐   │  │
│  │  │ Component  │ │  Hook /  │ │   API    │ │ Accessibility│   │  │
│  │  │  Render +  │ │Composable│ │  Route   │ │   (a11y)     │   │  │
│  │  │ Interact   │ │  Tests   │ │  Tests   │ │   Tests      │   │  │
│  │  └────────────┘ └──────────┘ └──────────┘ └──────────────┘   │  │
│  └────────────────────────────────────────────────────────────────┘  │
└──────────────────────────────────────────────────────────────────────┘
```

## Frontend Analysis Pipeline

```
DETECT FRAMEWORK
│
├── React/Next.js ──▶ Check: App Router vs Pages, Server Components, API Routes
├── Vue/Nuxt ──────▶ Check: Composition API, Auto-imports, Composables
├── Angular ───────▶ Check: Standalone Components, Signals, Modules
├── Svelte/Kit ────▶ Check: Runes, Load Functions, Form Actions
└── SolidJS ───────▶ Check: Signals, Resources, Context

ANALYZE COMPONENT TREE
│
├── Pages (route-level components)
│   ├── Data fetching patterns (SSR, CSR, ISR)
│   ├── Auth protection (middleware, guards)
│   └── SEO/meta handling
│
├── Layouts (shared structure)
│   ├── Navigation components
│   ├── Footer, Sidebar
│   └── Provider wrappers (Theme, Auth, Store)
│
├── Feature Components (business logic)
│   ├── Forms (validation, submission, error handling)
│   ├── Data display (tables, lists, cards)
│   ├── Interactive elements (modals, dropdowns, tabs)
│   └── Auth components (login, signup, profile)
│
└── Utility Components (pure display)
    ├── Buttons, Inputs, Labels
    ├── Icons, Badges, Spinners
    └── Layout primitives (Grid, Stack, Container)

MAP API LAYER
│
├── API client configuration (base URL, headers, auth token)
├── Request/response shapes (TypeScript types or schemas)
├── Error handling patterns (try/catch, error boundaries)
├── Loading state management
└── Cache/revalidation strategy
```

## Test Generation Strategy

### Priority Matrix

```
                    High Business Impact
                           │
        ┌──────────────────┼──────────────────┐
        │                  │                  │
        │   Auth Flows     │   Forms +        │
        │   Payment        │   Data Submit    │
        │   Critical CTA   │   Search/Filter  │
        │                  │                  │
  Easy ─┼──────────────────┼──────────────────┼─ Hard
  to    │                  │                  │  to
  Test  │   Display        │   Complex State  │  Test
        │   Components     │   Real-time      │
        │   Static Pages   │   Canvas/WebGL   │
        │                  │                  │
        └──────────────────┼──────────────────┘
                           │
                    Low Business Impact

  Priority: Top-Right first → Top-Left → Bottom-Left → Bottom-Right (skip)
```

### Test Types per Component Category

| Component Type | Unit Test | Interaction Test | Integration Test | a11y Test |
|---------------|-----------|------------------|------------------|-----------|
| Form | Validation logic | Submit flow | API call + response | Labels, errors |
| Auth | Token handling | Login/signup flow | OAuth redirect | Focus management |
| Navigation | Active state | Click navigation | Route change | Keyboard nav |
| Data Display | Render with data | Sort/filter/page | Fetch + display | Screen reader |
| Modal/Dialog | Open/close state | User dismissal | Form inside modal | Focus trap |

## JSDOM Compatibility Layer

```
┌────────────────────────────────────────────────────┐
│            JSDOM Environment                        │
│                                                     │
│  ✅ Available          │  ❌ Missing (Need Mock)    │
│  ─────────────         │  ────────────────────      │
│  document              │  Response / Request        │
│  window (partial)      │  IntersectionObserver      │
│  localStorage          │  ResizeObserver            │
│  sessionStorage        │  matchMedia                │
│  CustomEvent           │  window.scrollTo           │
│  MutationObserver      │  crypto.randomUUID         │
│  AbortController       │  TextEncoder (partial)     │
│  URL / URLSearchParams │  fetch (older versions)    │
│  FormData              │  CSS animations            │
│  Blob                  │  Canvas / WebGL            │
│                        │  Web Workers               │
│                        │  Service Workers           │
└────────────────────────────────────────────────────┘

TestPilot UI auto-generates setup files with all required mocks.
```

## Backend Flow Awareness Architecture

```
Frontend Component
     │
     ├── User Action (click, type, submit)
     │
     ├── Client-Side Validation
     │   └── Test: invalid inputs, edge cases, error messages
     │
     ├── API Call
     │   ├── Test: correct URL, method, headers, body
     │   ├── Test: auth token attached
     │   └── Test: loading state shown
     │
     ├── Response Handling
     │   ├── Test: success → update UI, redirect, toast
     │   ├── Test: 4xx → show validation errors
     │   ├── Test: 5xx → show error message, retry option
     │   └── Test: network error → offline state
     │
     └── Post-Action
         ├── Test: cache invalidation / refetch
         ├── Test: optimistic update rollback
         └── Test: analytics event fired
```

## Security Model

Same as TestPilot Core:
- Agent runs entirely within Copilot's sandbox
- No external API calls
- No credentials stored or transmitted
- LEARNINGS.md contains only patterns, never source code
- All operations are local to the developer's environment
