# /aidlc-debug — Systematic Root-Cause Problem Solver

Diagnose and fix `$ARGUMENTS` without guessing or shotgun-editing. Follow the 5-phase **AIDLC Debug Protocol** strictly in order.

## Protocol

1. **Triage & Reproduce**
   - Capture the exact symptom: error message, stack trace, HTTP status, failing test, or reproduction steps.
   - If not yet reproduced, write or run a minimal failing test/command first. **Never patch blindly.**

2. **Isolate & Locate**
   - Search (`rg -n`) for the exact error string, exception class, or failing symbol.
   - Trace the call path (entrypoint -> service -> DB/external call) by reading only the relevant 50–150 line ranges.

3. **Hypothesize (Max 2 Ranked Hypotheses)**
   - State the top 1–2 root-cause hypotheses and the exact evidence that confirms or refutes each.
   - Check recent changes (`git log -n 10 --oneline`, `git diff`) if this is a regression.

4. **Minimal Fix & Regression Guard**
   - Apply the smallest clean fix at the true root cause (not a symptom band-aid).
   - Add or update a unit/integration test that fails without the fix and passes with it.

5. **Verify End-to-End**
   - Run the targeted test, then the affected module's test suite and build/typecheck.

## Output Format

```markdown
## AIDLC Root-Cause Report: <Issue>
- **Symptom:** <Exact error / behavior>
- **Root Cause:** <File:Line — why it failed>
- **Fix Applied:** <Summary of minimal change>
- **Regression Test:** <Test name & file>
- **Verification:** <Exact command & observed result>
```
