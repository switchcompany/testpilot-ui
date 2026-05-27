---
mode: agent
description: "Detect frontend framework, tooling, rendering model, routing, state management, and test stack"
tools: ["bash", "glob", "grep", "view"]
---

# Detect Frontend Tech Stack

Detect the frontend stack before any analysis or test generation.

## Step 1 — Find Key Files
Search the project root and workspace packages for:

- `package.json`
- lockfiles: `package-lock.json`, `yarn.lock`, `pnpm-lock.yaml`, `bun.lockb`
- `tsconfig*.json`
- `vite.config.*`, `webpack.config.*`, `next.config.*`, `nuxt.config.*`, `angular.json`, `svelte.config.*`, `astro.config.*`
- `jest.config.*`, `vitest.config.*`, `karma.conf.*`, `playwright.config.*`, `cypress.config.*`
- `tailwind.config.*`, `postcss.config.*`
- monorepo files: `turbo.json`, `nx.json`, `pnpm-workspace.yaml`

## Step 2 — Identify the UI Framework
Use these signals:

| Signal | Detect |
|---|---|
| `next` dependency | Next.js |
| `react` without `next` | React SPA |
| `nuxt` dependency | Nuxt |
| `vue` without `nuxt` | Vue SPA |
| `@angular/core` | Angular |
| `svelte` / `@sveltejs/kit` | Svelte / SvelteKit |
| `solid-js` | SolidJS |
| `astro` | Astro |

## Step 3 — Detect Supporting Architecture
Report the following when present:

- **Language:** JavaScript / TypeScript
- **Package manager:** npm / yarn / pnpm / bun
- **Bundler/build:** Vite / Next / Nuxt / Angular CLI / Astro / Webpack / Rollup
- **Test runner:** Jest / Vitest / Karma / Angular test runner
- **Component test library:** Testing Library / Vue Test Utils / TestBed / Svelte Testing Library / Solid Testing Library
- **DOM environment:** jsdom / happy-dom
- **Coverage tool:** Istanbul / c8 / `karma-coverage`
- **Routing:** file-based vs config-based
- **State management:** Redux / RTK / Zustand / Context / Pinia / Vuex / NgRx / Svelte stores / custom
- **Data fetching:** fetch / axios / SWR / React Query / RTK Query / Apollo / urql / composables / services
- **CSS approach:** Tailwind / CSS Modules / SCSS / styled-components / Emotion / Material UI / Chakra / Vuetify / PrimeVue / Bootstrap
- **Rendering model:** CSR / SSR / SSG / ISR / hybrid
- **Auth approach:** session cookies / JWT / Supabase / Auth0 / Clerk / custom
- **Workspace layout:** app-only repo vs monorepo with shared packages

## Step 4 — Infer Default Commands
Provide the most likely commands for:

- install
- test
- coverage
- targeted test run

Examples:
- `npm test`
- `npm run test -- --coverage`
- `pnpm vitest run --coverage`
- `yarn jest --coverage`

## Step 5 — Output Format

```markdown
## Frontend Tech Stack Report
- Framework: Next.js 15 (React)
- Language: TypeScript
- Package manager: pnpm
- Test runner: Jest via `next/jest`
- Component testing: @testing-library/react
- DOM environment: jsdom
- Coverage: Istanbul
- Routing: App Router (file-based)
- State: React Context + Zustand
- Data fetching: fetch wrappers + server actions
- CSS: Tailwind CSS
- Rendering: SSR + client components
- Auth: Supabase session cookies
- Test command: `pnpm test`
- Coverage command: `pnpm test -- --coverage`
- Key setup files: [...]
- Relevant knowledge pack: `knowledge-packs/react-nextjs.md`
```

Note any ambiguity explicitly instead of guessing.
