# TestPilot UI — Product Overview

## The Problem

Frontend testing is **the most neglected area** in modern web development:
- Average frontend coverage: **25-35%** (vs. 50-60% for backend)
- JSDOM limitations make testing frustrating
- Component testing requires understanding user behavior, not just code
- Framework-specific quirks (Next.js, Nuxt, Angular) add complexity
- API integration testing is often skipped entirely

## The Solution

**TestPilot UI** is an AI agent that acts as a **dedicated frontend test engineer**. It understands components, user interactions, state management, AND the backend flows behind them.

```
Your Frontend Project + TestPilot UI = 90%+ Coverage with Meaningful Tests
```

### What Makes Us Different

| Feature | Generic Test Tools | TestPilot UI |
|---------|-------------------|--------------|
| Component understanding | Basic render checks | Full component tree analysis |
| Interaction testing | Click/type only | User journey simulation |
| API awareness | Mock everything | Understands real API contracts |
| Auth flow testing | Not covered | Login → verify → redirect → refresh |
| JSDOM handling | Manual workarounds | 15+ pre-loaded fixes |
| Framework quirks | Generic | Framework-specific knowledge packs |
| Accessibility | Optional | Built into every test |

---

## What You Get

### For Frontend Developers
- **Stop writing boilerplate tests**: Focus on features, not test plumbing
- **Real behavior tests**: Tests that catch actual bugs, not implementation changes
- **JSDOM expertise**: Pre-solved workarounds for every JSDOM limitation
- **Framework-native**: Tests use your framework's conventions and idioms

### For QA Engineers
- **Coverage visibility**: Before/after reports for every component
- **Edge case discovery**: Tests for error states, loading states, empty states
- **Accessibility audit**: Every component tested for a11y compliance
- **Regression safety**: Comprehensive tests prevent UI regressions

### For Product Managers
- **Ship faster**: Automated tests reduce manual QA cycles by 60%+
- **Fewer production bugs**: Comprehensive coverage catches issues before users do
- **Accessibility compliance**: Built-in a11y testing for ADA/WCAG requirements

---

## Supported Frameworks

| Framework | Version | Component Testing | State Management |
|-----------|---------|-------------------|------------------|
| **React** | 16+ | @testing-library/react | Redux, Zustand, Jotai, Context |
| **Next.js** | 12+ | @testing-library/react | + App Router, Server Components |
| **Vue** | 3.x | @vue/test-utils | Pinia, Vuex |
| **Nuxt** | 3.x | @vue/test-utils | + Auto-imports, Composables |
| **Angular** | 14+ | TestBed | NgRx, Signals |
| **Svelte** | 4+ / 5 | @testing-library/svelte | Svelte Stores |
| **SvelteKit** | 1+ / 2 | @testing-library/svelte | + Load Functions, Form Actions |
| **SolidJS** | 1.x | @solidjs/testing-library | Solid Stores, Signals |

---

## Backend Flow Awareness

TestPilot UI doesn't just test components — it understands the **full user journey**:

```
┌──────────┐    ┌─────────┐    ┌──────────┐    ┌──────────┐
│  User    │───▶│  Form   │───▶│  API     │───▶│  UI      │
│  Action  │    │  Valid.  │    │  Call    │    │  Update  │
└──────────┘    └─────────┘    └──────────┘    └──────────┘
     │               │              │               │
     ▼               ▼              ▼               ▼
  Click/Type    Required?      Success/Error    Show Result
  Navigate      Format?        Network fail     Redirect
  Submit        Length?        Auth expired     Error toast
```

**What we test at each stage:**
- ✅ Form validation (required, email format, min/max length, custom rules)
- ✅ API request payload (correct shape, headers, auth token)
- ✅ Success response handling (show data, redirect, clear form)
- ✅ Error response handling (show error message, retry option)
- ✅ Network failure (offline state, timeout, retry)
- ✅ Auth expiry (token refresh, redirect to login)

---

## Proven Results

### Case Study: SaaS Marketing Website (Next.js 16 + React 19)

**Project Profile:**
- Framework: Next.js 16 (App Router) + React 19
- Features: Auth (Supabase), Contact Form (Brevo), Analytics, Product Pages
- Components: 15+ (Navbar, Footer, AuthCTA, Forms, Product Cards)
- Lines of code: ~3,000

**Results:**

| Metric | Before TestPilot | After TestPilot |
|--------|-----------------|-----------------|
| Line Coverage | 0% | 85% |
| Test Suites | 0 | 6 |
| Test Cases | 0 | 71 |
| JSDOM Issues Solved | — | 8 |
| Execution Time | — | 15 minutes |

**What was generated:**

| Test Suite | Tests | What's Covered |
|-----------|-------|----------------|
| Components | 12 | Navbar render, Footer links, AuthCTA states, responsive behavior |
| Contact Form | 15 | 7 field validations, email format, submission flow, API integration |
| Contact API | 10 | Brevo integration, SMTP fallback, console fallback, error handling |
| Auth Flow | 14 | Signup, login, Google OAuth, verification, redirect, error states |
| Analytics | 8 | Sheet URL tracking, env-conditional firing, payload format |
| Supabase Config | 6 | Env detection, URL validation, null safety, middleware matchers |
| Middleware | 6 | Route matching patterns, static asset exclusion |

**Patterns Discovered (auto-captured):**
1. JSDOM lacks `Response`/`Request` — mock `next/server` entirely
2. `setupFilesAfterEnv` (NOT `setupFilesAfterSetup`) — Jest silently ignores wrong key
3. SWC won't parse JSX in `.ts` files — setup must be `.ts` not `.tsx`
4. Module-level `process.env` capture needs `jest.resetModules()` + dynamic import
5. `next/jest` handles transform — don't override with custom config
6. Mock `next/navigation` globally (useRouter, useSearchParams, usePathname)
7. Suspense wrapper required for components using `useSearchParams`
8. `supabase-browser` returns null when env vars missing — test this path

---

## Pricing

| Plan | Price | What's Included |
|------|-------|----------------|
| **Starter** | Free | 1 project, 3 runs/month, community support |
| **Professional** | $29/mo | 5 projects, unlimited runs, email support, all knowledge packs |
| **Team** | $99/mo | 20 projects, priority support, custom knowledge packs, team analytics |
| **Enterprise** | Custom | Unlimited projects, dedicated support, on-prem, SLA |

---

## FAQ

**Q: Does it generate snapshot tests?**
A: Sparingly and intentionally. Snapshots are only generated for stable, pure-display components. We prefer behavioral assertions.

**Q: How does it handle CSS-in-JS / Tailwind?**
A: TestPilot UI focuses on behavior, not styling. It tests that the right classes/styles are applied but doesn't visual-diff.

**Q: Can it test Server Components (Next.js)?**
A: Server Components are tested via their data-fetching logic and rendered output. Client Components get full interaction testing.

**Q: Does it work with Storybook?**
A: Current focus is unit/component tests. Storybook interaction testing integration is on the roadmap.

**Q: How does the learning work?**
A: After each run, the agent captures new patterns (JSDOM fixes, mock approaches, framework quirks) into LEARNINGS.md. These patterns are automatically applied to all future projects.

---

<p align="center">
  <strong>Ready to automate your frontend testing?</strong><br/>
  <a href="https://theswitchcompany.online/contact?product=testpilot">Get Started →</a>
</p>
