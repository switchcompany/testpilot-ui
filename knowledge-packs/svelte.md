# Svelte / SvelteKit Knowledge Pack

Guidance for Svelte and SvelteKit frontend testing.

## Core Patterns

- Prefer **Vitest** with **`@testing-library/svelte`**.
- Test stores separately when they hold meaningful logic.
- Assert rendered output and dispatched events instead of component internals.

## Battle-Tested Practices

1. **Use `render()` + semantic queries for components**
   - Treat Svelte components like user-facing DOM units.

2. **Store testing is often the highest ROI**
   - Verify initial state, updates, derived values, and reset logic.

3. **SvelteKit load function testing**
   - Mock `fetch`, params, cookies, and parent data.
   - Assert returned data, redirects, and error handling branches.

4. **Form actions need full state-flow coverage**
   - invalid input
   - successful submission
   - server validation failure
   - optimistic/reset behavior

5. **Use `tick()` when DOM updates lag behind state changes**
   - Especially useful after programmatic store mutations.

6. **Event dispatching is a primary integration seam**
   - Assert emitted custom events and payloads for reusable components.

## Example Patterns

```ts
import { render, screen } from '@testing-library/svelte';
import userEvent from '@testing-library/user-event';
import ContactForm from './ContactForm.svelte';

test('shows success message after submit', async () => {
  const user = userEvent.setup();
  render(ContactForm);

  await user.type(screen.getByLabelText(/email/i), 'hello@example.com');
  await user.click(screen.getByRole('button', { name: /send/i }));

  expect(await screen.findByText(/message sent/i)).toBeInTheDocument();
});
```

```ts
import { get } from 'svelte/store';
import { searchStore } from './search-store';

test('resets loading and results state', () => {
  searchStore.set({ loading: true, results: ['x'] });
  searchStore.reset();
  expect(get(searchStore)).toEqual({ loading: false, results: [] });
});
```

## Priority Targets

1. SvelteKit pages/load functions/actions
2. form-heavy components
3. stores and derived stores
4. auth-aware navigation
5. reusable components with dispatched events
