# /aidlc-handoff — Milestone Context Compaction

Generate a high-signal, low-token handoff snapshot for `$ARGUMENTS` so a fresh AI session (or another engineer) can resume immediately without re-reading the entire codebase or conversation history.

## Protocol

Produce a concise Markdown handoff containing only verified facts from the current session:

```markdown
## AIDLC Session Handoff — <Milestone / Task>

### 1. Current State
- **Branch / Commit:** `<branch>` @ `<short-sha>`
- **Completed:** <bullet list of verified changes>
- **In Progress / Remaining:** <ordered next steps>

### 2. Key Files & Symbols
- `path/to/file#L10-L45` — <role in this task>

### 3. Decisions & Constraints
- <Architectural decision or user constraint that must not be reversed>

### 4. Verification Status
- `<command>` — PASS / FAIL / NOT RUN

### 5. Immediate Next Action
> <Single concrete command or edit to start the next session>
```
