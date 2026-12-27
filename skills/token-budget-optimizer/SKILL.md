---
name: token-budget-optimizer
description: Reduce AI coding token consumption by 40-60% and improve reasoning accuracy using targeted search, bounded reads, parallel batching, and milestone compaction.
---

# Token Budget Optimizer

Apply these rules across Claude Code, GitHub Copilot, and Google Antigravity sessions to cut token waste by **40–60%** while *improving* answer accuracy (less noise in context = sharper reasoning).

## The 5 Rules of Context Hygiene

### 1. Locate Before Reading
- **Never** open an 800-line file just to find one method.
- Search first with `rg -n "<symbol>"` or `grep -rn "<symbol>"`, then read only the targeted **50–150 line window** (`StartLine` / `EndLine`).
- Exception: small files under ~200 lines can be read in one shot.

### 2. Batch Independent Calls
- Every tool-call turn re-sends the entire conversation history.
- Issue all independent searches, file reads, and edits in the **same turn**.
- Chain dependent shell commands with `&&` (e.g., `npm run typecheck && npm test`).

### 3. Never Re-Read Unchanged Code
- Track what is already in your context window.
- Only re-read a file if it was modified externally or by a formatter/merge.

### 4. Isolate Heavy Research in Subagents
- When exploring an unfamiliar module across 10+ files, delegate the survey to a read-only subagent so raw search logs don't pollute the main implementation context.

### 5. Compact at Milestone Boundaries
- Once a feature or bugfix is committed and verified, run `/aidlc-handoff` and start a fresh session (or `/compact`) instead of dragging 50k+ tokens of stale diffs and logs into the next task.

## Anti-Pattern vs Optimized Impact

| Anti-Pattern | Token-Optimized Pattern | Savings |
|---|---|---|
| Reading full files blindly | `rg -n` -> targeted 50–150 line read | **50–70% input tokens** |
| One tool call per turn | Parallel batching of reads & edits | **30–50% fewer turns** |
| Pasting full test logs on pass | Print summary/exit status; inspect only failing lines | **40–80% output tokens** |
| Long multi-feature sessions | `/aidlc-handoff` per milestone | **Sustained peak accuracy** |
