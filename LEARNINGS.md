# TestPilot UI Learnings

> This knowledge base stores sanitized, reusable frontend testing patterns discovered across real projects.
> It should grow over time and be shared across teams through `central_agent_path`.

---

## Seed Learnings — TheSwitchCompany UI Website

### Project: theswitchcompany-website | Stack: Next.js / React / Jest | Date: 2025-05-27

**Fix Patterns Discovered:**

1. **Use `next/jest` as the transform authority** — avoid adding a second custom `transform` layer in `jest.config` unless the project already depends on one.

2. **Setup belongs in `setupFilesAfterEnv`** — incorrect config keys silently skip test setup and cause browser/API mocks to disappear.

3. **Mock `next/server` for route handler tests** — JSDOM does not reliably provide `Response`, `Request`, or `Headers` for Next route tests. Mock `NextResponse.json` and return `{ status, json: async () => data }`.

4. **Keep setup files as `.ts` without JSX** — SWC will not parse JSX in `.ts` setup files. Put wrapper JSX in a separate helper file if needed.

5. **Environment-dependent modules capture values at import time** — when code reads `process.env` into module-level constants, use `jest.resetModules()` and dynamic `import()` to test alternate env states.

6. **Mock `next/navigation` globally** — stable setup mocks for `useRouter`, `useSearchParams`, and `usePathname` eliminate repeated boilerplate and reduce route-related flakiness.

7. **Mock `next/link` as a passthrough** — preserve children and avoid tying tests to framework internals.

8. **Use a `makeReq` helper for route handlers** — most route tests only need the smallest request shape, commonly `{ json: async () => body }`.

9. **Analytics side effects deserve assertions** — when forms send data to sheets or tracking endpoints, assert payload correctness rather than only button clicks.

10. **Contact form coverage must include fallback paths** — test required fields, invalid email, primary API success, SMTP fallback, and final console/log fallback paths.

11. **Auth flows should cover transitions end-to-end** — signup, verify, login success, login failure, redirect, and user-facing status messages all matter.

12. **Suspense wrappers may be required for search-param-driven components** — components depending on `useSearchParams` can fail or warn unless rendered within an appropriate wrapper.

13. **Missing env vars can intentionally disable browser auth clients** — `supabase-browser` returning `null` is a valid branch and should be asserted.

**Coverage Insights:**
- Highest-yield targets were contact forms, auth pages, analytics helpers, and route handlers.
- Purely decorative marketing sections produced low-value tests compared with form and navigation flows.
- Shared setup mocks removed the majority of repeated test boilerplate.

**Tooling Notes:**
- Jest + `next/jest` was stable once transforms were left alone.
- Route handler tests became deterministic only after `next/server` was mocked directly.
- Env-sensitive branches required module resets to avoid false positives.

---

<!-- Append future learnings below this line -->
