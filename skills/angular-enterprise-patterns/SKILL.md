---
name: angular-enterprise-patterns
description: Solve enterprise Angular/TypeScript performance, state management, RxJS memory leak, SSR hydration, and form validation problems cleanly.
---

# Enterprise Angular & TypeScript Problem-Solving Playbook

Use this skill when building or debugging production Angular applications (v16–v19+), especially with Signals, RxJS, `OnPush`, SSR, and large forms.

## 1. Change Detection & Performance

- Default to `ChangeDetectionStrategy.OnPush` on all components.
- Never call non-trivial functions or array `.filter()`/`.map()` directly inside templates — compute derived values with `computed()` (Signals) or pure pipes.
- Always provide `track` in `@for (item of items; track item.id)` to avoid full DOM re-creation.

## 2. RxJS & Memory Leak Prevention

- **Rule:** Every `.subscribe()` in a component/directive must have automatic teardown via `takeUntilDestroyed(this.destroyRef)` (or `async` pipe / `toSignal()`).
- Use `switchMap` for typeahead/search (cancels stale requests), `exhaustMap` for form submits/payments (prevents double-submit), and `concatMap` when order matters.
- Never nest `.subscribe()` inside another `.subscribe()` — compose with RxJS operators.

## 3. State & Immutability

- Update Signal arrays/objects immutably (`items.update(list => [...list, next])`) so change detection and equality checks work predictably.
- Keep HTTP calls and business logic in injectable services, not inside smart/presentational components.

## 4. SSR, Hydration & Security

- Guard browser-only globals (`window`, `document`, `localStorage`) with `isPlatformBrowser(this.platformId)` or `afterNextRender()`.
- Never bypass Angular sanitization (`bypassSecurityTrustHtml`) on user-supplied or API-supplied HTML without strict DOMPurify-style sanitization.

## 5. Verification Gate

After any frontend edit, run:
```bash
npm run typecheck && npm run build
```
And verify no new console errors, hydration warnings, or unsubscribed leaks exist.
