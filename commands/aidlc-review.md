# /aidlc-review — Pre-Merge Risk & Quality Gate

Run an adversarial review on `$ARGUMENTS` (current `git diff`, staged changes, or specified branch/files) using the `enterprise-code-reviewer` rubric.

## Protocol

1. **Inspect the Diff Only:** Run `git status` and `git diff` (or `git diff main...HEAD`) instead of reading unrelated files.
2. **Audit Against 5 Gates:**
   - **Correctness:** Nulls, boundaries, idempotency, transaction scope, error handling.
   - **Performance/DB:** N+1 queries, missing pagination, unbounded loops, missing timeouts.
   - **Security & NDA:** Authz checks, parameterized queries, no secrets, no proprietary client identifiers.
   - **Maintainability:** No duplicated logic, shallow nesting, clean docstrings.
   - **Verification:** Confirm tests/build actually passed *after* the last edit.
3. **Report Findings by Severity:** Group strictly into `[BLOCKER]`, `[WARNING]`, and `[NIT]` with exact `file:line` references and concrete fixes.
4. **Issue Verdict:** `APPROVE`, `REQUEST_CHANGES`, or `BLOCKED` (if any `[BLOCKER]` exists or verification was skipped).
