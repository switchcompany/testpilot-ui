# React / Next.js Knowledge Pack

Battle-tested guidance for React and Next.js frontend test generation, seeded from TheSwitchCompany's UI website learnings.

## Recommended Baseline

- Prefer **Jest + `next/jest`** for Next.js unless the project is already standardized on Vitest.
- Prefer **`@testing-library/react` + `user-event`** for component behavior.
- Use **jsdom** for DOM rendering tests.
- Keep route, middleware, and API handler tests focused on observable behavior.

## Real Project Learnings — TheSwitchCompany UI Website

1. **Use `next/jest` without overriding transforms**
   - Do not add a custom `transform` unless the project already needs one.
   - Let `next/jest` own the SWC/Jest integration.

2. **Use `setupFilesAfterEnv`, not accidental custom keys**
   - Register setup in `setupFilesAfterEnv`.
   - Avoid misnamed keys such as `setupFilesAfterSetup`; they silently break setup execution.

3. **JSDOM lacks `Response`, `Request`, and `Headers` in some Next test scenarios**
   - For route handlers, mock `next/server` directly:

   ```ts
   jest.mock('next/server', () => ({
     NextResponse: {
       json: (data: unknown, init?: { status?: number }) => ({
         status: init?.status || 200,
         json: async () => data,
       }),
     },
   }));
   ```

4. **SWC will not parse JSX inside `.ts` setup files**
   - Keep setup files as `.ts` and avoid JSX inside them.
   - If a wrapper needs JSX, move it to a test utility file, not the setup file itself.

5. **Module-level env capture happens at import time**
   - Code like `const URL = process.env.X` locks values during module import.
   - Use `jest.resetModules()` plus dynamic `import()` when testing env-dependent branches.

6. **Do not add a second transform layer over `next/jest`**
   - Extra transforms often break TS/JSX support or coverage instrumentation.

7. **Mock `next/navigation` globally in setup**
   - Provide stable stubs for `useRouter`, `useSearchParams`, and `usePathname`.
   - Reset return values between tests when route behavior changes.

8. **Mock `next/link` as a passthrough component**
   - Preserve children and href semantics where useful.
   - Keep the mock lightweight to avoid brittle DOM assertions.

9. **API route testing works best with a small `makeReq` helper**
   - Use a helper that mimics the minimal request shape needed by the route.
   - For JSON body routes: `{ json: async () => body }` is usually enough.

10. **Analytics and tracking are legitimate test targets**
    - Assert that sheet URLs, analytics calls, or tracking helpers receive the correct payload.
    - Do not stop at “button clicked”; verify the external side effect was attempted.

11. **Contact forms need full-flow coverage**
    - Test required fields and invalid email format.
    - Test Brevo/API success.
    - Test SMTP fallback when primary delivery fails.
    - Test console/log fallback if both network layers fail.

12. **Auth flows should assert transitions, not just messages**
    - Signup → verification message → redirect behavior
    - Login loading and error states
    - Successful auth messaging and navigation

13. **Environment-dependent modules require reset/import patterns**
    - Re-import modules after setting env vars to test missing/present env branches reliably.

14. **Components using `useSearchParams` may need Suspense wrappers**
    - Wrap render helpers when the component depends on search params or suspense-driven router context.

15. **`supabase-browser` returns `null` when env vars are missing**
    - Tests should explicitly cover the null-client or disabled-auth branch.

## Shared Setup Template

```ts
import '@testing-library/jest-dom';

Object.defineProperty(window, 'matchMedia', {
  writable: true,
  value: jest.fn().mockImplementation((query) => ({
    matches: false,
    media: query,
    onchange: null,
    addListener: jest.fn(),
    removeListener: jest.fn(),
    addEventListener: jest.fn(),
    removeEventListener: jest.fn(),
    dispatchEvent: jest.fn(),
  })),
});

class MockIntersectionObserver {
  observe = jest.fn();
  unobserve = jest.fn();
  disconnect = jest.fn();
}

// @ts-expect-error test polyfill
global.IntersectionObserver = MockIntersectionObserver;
window.scrollTo = jest.fn();

jest.mock('next/navigation', () => ({
  useRouter: () => ({ push: jest.fn(), replace: jest.fn(), refresh: jest.fn() }),
  usePathname: () => '/',
  useSearchParams: () => new URLSearchParams(),
}));

jest.mock('next/link', () => {
  return ({ children }: { children: React.ReactNode }) => children;
});
```

## What to Prioritize in React / Next.js Apps

1. App Router pages and route segments
2. Client components with form logic or async data
3. Auth views and protected navigation
4. API route handlers and server actions with mocked framework helpers
5. Hooks, context providers, and Zustand/Redux stores
6. Analytics, search, pagination, and optimistic update behavior

## Anti-Patterns to Avoid

- Testing internal state instead of DOM behavior
- Mocking every child component by default
- Depending on live network calls
- Writing setup JSX into `.ts` files
- Overriding `next/jest` transforms unnecessarily
