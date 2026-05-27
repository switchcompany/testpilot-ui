# Angular Knowledge Pack

Guidance for Angular frontend test generation.

## Core Patterns

- Use the project's existing runner: **Karma** or **Jest**.
- Use **TestBed** as the default foundation for component and service tests.
- Prefer template-visible assertions over implementation-only checks.

## Battle-Tested Practices

1. **`TestBed.configureTestingModule()` is the source of truth**
   - Keep declarations, imports, and providers explicit.
   - Mirror the runtime module or standalone-component shape closely.

2. **`ComponentFixture` lifecycle matters**
   - Call `fixture.detectChanges()` after mutations that affect the template.
   - Re-run change detection after async events settle.

3. **Service injection mocking**
   - Use `jasmine.createSpyObj` or Jest spies for services.
   - Provide spies through TestBed, not ad-hoc mutation after creation.

4. **HTTP mocking**
   - Use `HttpClientTestingModule` and `HttpTestingController`.
   - Assert request method, URL, body, and error handling branches.

5. **Reactive forms testing**
   - Verify invalid/valid states, control errors, and submit behavior.
   - Test async validators when present.

6. **NgRx store testing**
   - Use `provideMockStore` with explicit initial state.
   - Assert selectors, dispatched actions, and UI reaction to state transitions.

7. **Router testing**
   - Use `RouterTestingModule` or modern router providers.
   - Assert redirects, guards, and route-param-driven rendering.

8. **Standalone components need imports, not declarations**
   - Many modern Angular failures come from misconfigured standalone setup.

## Example Patterns

```ts
beforeEach(async () => {
  authService = jasmine.createSpyObj('AuthService', ['login']);

  await TestBed.configureTestingModule({
    imports: [ReactiveFormsModule, HttpClientTestingModule],
    declarations: [LoginComponent],
    providers: [{ provide: AuthService, useValue: authService }],
  }).compileComponents();

  fixture = TestBed.createComponent(LoginComponent);
  component = fixture.componentInstance;
  fixture.detectChanges();
});
```

```ts
it('shows validation errors when form is submitted empty', () => {
  component.submit();
  fixture.detectChanges();

  expect(fixture.nativeElement.textContent).toContain('Email is required');
});
```

## Priority Targets

1. routed pages and guards
2. reactive forms
3. NgRx-driven smart components
4. HTTP-backed services
5. reusable presentational components with output events
