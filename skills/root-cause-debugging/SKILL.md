---
name: root-cause-debugging
description: Hypothesis-driven debugging workflow to diagnose backend, database, and frontend failures from evidence without guessing or shotgun-editing.
---

# Root-Cause Debugging Playbook

Use this skill whenever investigating a bug, flaky test, 500 error, or production incident. **Rule #1: Never edit code until you can explain *why* the current code fails.**

## The 5-Step Protocol

### 1. Reproduce Deterministically
- Capture the exact failing command, HTTP request, stack trace, or test case.
- If the bug only happens under specific inputs/timing, write a minimal failing unit/integration test first.

### 2. Locate the Failure Boundary
- Search (`rg -n`) for the exact error message, exception class, or metric name.
- Read the throwing function and its immediate caller (50–150 lines each).
- Check recent history if it used to work:
  ```bash
  git log -n 10 --oneline -- <affected-path>
  ```

### 3. Form Max 2 Ranked Hypotheses
- Write down *what* you think is wrong and *what evidence* will prove or disprove it.
- Prefer binary-search isolation (commenting/mocking half the pipeline or using `git bisect`) over reading 15 files.

### 4. Apply Minimal Root-Cause Fix
- Fix the underlying invariant (e.g., missing null/empty guard, wrong transaction boundary, race condition, stale cache key) — never mask symptoms with broad `try/catch` blocks.

### 5. Lock With a Regression Test
- Ensure the new/updated test **fails before** the fix and **passes after** the fix.
- Run the full affected module test suite and typecheck/build after the final edit.

## Quick Triage Matrix

| Symptom | First Place to Check |
|---|---|
| `LazyInitializationException` | Accessing lazy JPA relation outside `@Transactional` |
| `NullPointerException` / `undefined` | Unvalidated external payload, optional config, or async race |
| `401` / `403` after deploy | Filter order, CORS preflight, JWT clock skew, or tenant header stripping |
| Timeout / Hikari pool exhausted | External HTTP call inside `@Transactional` or missing DB index |
| Works locally, fails in CI/Prod | Env var diff, case-sensitive Linux paths, timezone (`UTC` vs local), lockfile drift |
