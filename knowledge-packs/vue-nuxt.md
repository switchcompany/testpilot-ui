# Vue / Nuxt Knowledge Pack

Guidance for Vue 3 and Nuxt frontend testing.

## Core Patterns

- Prefer **Vitest** for Vue/Nuxt unless the project already uses Jest.
- Use **`@vue/test-utils`** for component instance access and **`@testing-library/vue`** for user-centric DOM testing.
- Favor behavior assertions over implementation details.

## Battle-Tested Practices

1. **`mount()` vs `shallowMount()`**
   - Use `mount()` for user-facing flows and slot behavior.
   - Use `shallowMount()` only when heavy child trees make full rendering unproductive.

2. **Pinia testing with `createTestingPinia()`**
   - Stub actions by default, then selectively un-stub when store logic itself is under test.
   - Seed initial state explicitly for auth and checkout flows.

3. **Nuxt auto-import mocking**
   - Mock `navigateTo`, `useRoute`, `useRouter`, `useFetch`, `useAsyncData`, and runtime config helpers when components depend on them.
   - Keep those mocks centralized in a setup file to avoid per-test duplication.

4. **Composable testing**
   - Test composables directly when they contain logic.
   - Wrap with providers/plugins only when the composable genuinely depends on them.

5. **Vue Router testing**
   - Use `createRouter()` with `createMemoryHistory()` for realistic navigation tests.
   - Await router readiness before asserting route-aware UI.

6. **Reactive updates need `nextTick()` or `flushPromises()`**
   - Use `await nextTick()` after local state changes.
   - Use `flushPromises()` after async actions, route changes, or mocked API calls.

7. **Emitted events and slots are first-class test targets**
   - Assert emitted payloads for reusable components.
   - Verify slot content renders in the correct location and state.

8. **Component library wrappers need stable adapters**
   - Vuetify, PrimeVue, and similar libraries often need plugin registration or lightweight stubs.
   - Assert accessible text and roles instead of generated internal markup.

## Nuxt-Specific Notes

- Distinguish between server-only and client-only composables when setting up tests.
- Test route middleware by asserting redirects/allowance rather than Nuxt internals.
- If `useAsyncData` drives loading and error states, cover all three states explicitly.

## Example Patterns

```ts
import { render, screen } from '@testing-library/vue';
import userEvent from '@testing-library/user-event';
import { createTestingPinia } from '@pinia/testing';
import LoginForm from './LoginForm.vue';

test('shows server error after failed submit', async () => {
  const user = userEvent.setup();
  render(LoginForm, {
    global: {
      plugins: [createTestingPinia()],
    },
  });

  await user.click(screen.getByRole('button', { name: /sign in/i }));
  expect(await screen.findByText(/unable to sign in/i)).toBeInTheDocument();
});
```

```ts
const wrapper = mount(MyModal, {
  slots: {
    default: '<p>Modal body</p>',
  },
});

expect(wrapper.text()).toContain('Modal body');
expect(wrapper.emitted('close')).toBeFalsy();
```

## Priority Targets

1. route pages and middleware-sensitive views
2. forms and validation flows
3. Pinia-backed screens
4. composables with branching logic
5. shared components with emitted events or slots
