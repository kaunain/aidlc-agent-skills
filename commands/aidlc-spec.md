# /aidlc-spec — Feature Specification & Guardrails

Before writing implementation code for `$ARGUMENTS`, produce a concise AIDLC Inception Spec:

1. **Goal & Non-Goals:** One-sentence objective and explicit out-of-scope boundaries.
2. **Affected Files & Contracts:** Exact files, APIs, schemas, or i18n keys to modify.
3. **Edge Cases & Failure Modes:** At least 3 failure paths (validation, auth, timeout/retry, or empty state).
4. **Verification Plan:** Exact build, typecheck, and test commands to run after the final edit.

Wait for confirmation if any architectural trade-off is ambiguous; otherwise proceed to Construction.
