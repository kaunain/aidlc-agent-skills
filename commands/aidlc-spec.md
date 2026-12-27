# /aidlc-spec — Inception Spec & Guardrails

Before writing any implementation code for `$ARGUMENTS`, run the **AIDLC Inception Phase** and output a concise, decision-complete specification.

## Protocol

1. **Locate First (Zero Blind Reads):** Search the codebase (`rg -n` / `grep -rn`) for relevant symbols, routes, schemas, and tests. Read only the targeted line ranges needed to understand the contracts.
2. **Define the Problem & Blast Radius:** State the exact problem being solved, the explicit non-goals (what we will *not* touch), and every downstream caller/module affected.
3. **Specify Contracts & Data Flow:** List exact files, API endpoints, DTOs, DB migrations, or i18n keys to create or modify.
4. **Enumerate Failure Modes (Minimum 3):**
   - Input validation / malformed payload / null-empty boundary
   - Authn/Authz / tenant isolation / rate-limit boundary
   - Partial failure / timeout / retry / idempotency / empty UI state
5. **Define the Verification Gate:** Exact build, typecheck, lint, and unit/integration test commands that must pass after the final edit.

## Output Format

```markdown
## AIDLC Inception Spec: <Feature or Fix Title>

- **Problem:** <1–2 sentences on root problem and user/system impact>
- **Non-Goals:** <explicitly out of scope>
- **Affected Modules & Files:**
  - `path/to/file` — <what changes and why>
- **Contract / Schema Changes:** <API, DB, events, or "None">
- **Failure Modes & Guardrails:**
  1. <Failure mode> -> <Guardrail / fallback>
  2. <Failure mode> -> <Guardrail / fallback>
  3. <Failure mode> -> <Guardrail / fallback>
- **Verification Commands:**
  - `<command 1>`
  - `<command 2>`
```

## Gate Rule

- If an architectural trade-off, breaking schema change, or requirement is ambiguous, **stop and ask** before editing files.
- If requirements and contracts are unambiguous, proceed directly to **Construction** using batched edits and targeted reads.
