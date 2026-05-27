---
mode: agent
description: "Write frontend unit and component tests with framework-specific patterns and coverage-focused prioritization"
tools: ["bash", "glob", "grep", "view", "edit", "create"]
---

# Write Frontend Tests

Generate frontend tests that increase confidence and coverage without touching production code.

## Critical Rules
1. **Never modify production code**.
2. **Match the project's existing testing stack and style**.
3. **Test behavior visible to users or consumers of logic**.
4. **Prefer realistic provider wrappers over over-mocking component internals**.
5. **All new tests must pass before you finish**.

## Prioritization
Write tests in this order unless the codebase provides a better local signal:

1. **Pages / route entries**
2. **Components with logic**
3. **Forms**
4. **Hooks / composables / stores**
5. **Pure display components**
6. **Layouts**

## Required Scenario Coverage
Include the relevant subset of these scenarios for each target:

- component rendering tests
- user interaction tests
- form validation tests
- API integration boundary tests with mocks
- hook/composable tests
- state management tests
- route/navigation tests
- accessibility tests
- error boundary or error-state tests

## React / Next.js Patterns

### Component rendering and interaction
```tsx
import { render, screen } from '@testing-library/react';
import userEvent from '@testing-library/user-event';
import ContactForm from './ContactForm';

test('submits valid form data', async () => {
  const user = userEvent.setup();
  render(<ContactForm />);

  await user.type(screen.getByLabelText(/name/i), 'Alex');
  await user.type(screen.getByLabelText(/email/i), 'alex@example.com');
  await user.click(screen.getByRole('button', { name: /submit/i }));

  expect(await screen.findByText(/thanks for reaching out/i)).toBeInTheDocument();
});
```

### Hook testing
```tsx
import { renderHook, waitFor } from '@testing-library/react';
import { useProducts } from './useProducts';

test('loads products successfully', async () => {
  const { result } = renderHook(() => useProducts());
  await waitFor(() => expect(result.current.isSuccess).toBe(true));
  expect(result.current.data).toHaveLength(3);
});
```

### Navigation testing
- Mock `next/navigation` or React Router once in shared setup when possible.
- Assert redirects, query param behavior, and button navigation using user-visible triggers.

## Vue / Nuxt Patterns

### Component and form testing
```ts
import { render, screen } from '@testing-library/vue';
import userEvent from '@testing-library/user-event';
import LoginForm from './LoginForm.vue';

test('shows validation errors for invalid input', async () => {
  const user = userEvent.setup();
  render(LoginForm);

  await user.click(screen.getByRole('button', { name: /sign in/i }));

  expect(screen.getByText(/email is required/i)).toBeInTheDocument();
});
```

- Use `mount()` / `shallowMount()` when component-level instance access is required.
- Use `createTestingPinia()` for Pinia-backed components.
- Use router stubs or `createRouter()` with memory history for navigation assertions.

## Angular Patterns

### Component test example
```ts
beforeEach(async () => {
  await TestBed.configureTestingModule({
    imports: [ReactiveFormsModule],
    declarations: [LoginComponent],
    providers: [{ provide: AuthService, useValue: authServiceSpy }],
  }).compileComponents();
});

it('shows an error when login fails', fakeAsync(() => {
  authServiceSpy.login.and.returnValue(throwError(() => new Error('boom')));
  fixture.detectChanges();
  component.submit();
  tick();
  fixture.detectChanges();
  expect(fixture.nativeElement.textContent).toContain('Unable to sign in');
}));
```

- Use TestBed wrappers consistently.
- Prefer DOM assertions over direct internal method spying unless the method itself is the unit.

## Svelte / SvelteKit Patterns

```ts
import { render, screen } from '@testing-library/svelte';
import userEvent from '@testing-library/user-event';
import SearchBox from './SearchBox.svelte';

test('emits a search after typing', async () => {
  const user = userEvent.setup();
  render(SearchBox);
  await user.type(screen.getByRole('textbox', { name: /search/i }), 'test');
  expect(screen.getByDisplayValue('test')).toBeInTheDocument();
});
```

- Test stores separately when logic is non-trivial.
- For SvelteKit load/actions, mock framework context and assert returned states.

## What to Cover by Category

### Pages and Route Entries
- default render
- route params/query params
- auth protection / redirect behavior
- loading, error, empty, and success states
- critical analytics or tracking side effects when present

### Forms
- required fields
- format validation
- disabled submit states
- successful submit flow
- failed submit flow
- server-side error propagation

### Hooks / Composables / Stores
- initial state
- state transitions
- success/error outcomes
- memoization or derived state where relevant
- retry or refetch behavior

### Accessibility
Always prefer:
- `getByRole`
- `getByLabelText`
- `getByPlaceholderText` only when no better semantic selector exists

Add assertions for:
- visible labels
- error messaging linked to fields
- accessible button names
- heading hierarchy or landmarks when meaningful

## Batch Workflow
1. Read the source file and its nearest related test utilities.
2. Create or extend the corresponding test file.
3. Run the smallest relevant test command first.
4. Fix failures before moving to the next batch.
5. Re-run broader coverage after each clean batch.
