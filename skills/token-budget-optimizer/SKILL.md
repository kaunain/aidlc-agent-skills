---
name: token-budget-optimizer
description: Reduce AI coding token consumption by 40-60% using targeted search, bounded reads, parallel batching, and on-demand skill loading.
---

# Token Budget Optimizer

Apply these rules across Claude Code, GitHub Copilot, and Google Antigravity sessions to keep context sharp and costs low.

## Core Rules

1. **Locate Before Reading**
   - Always run `rg -n` or `grep -rn` for the target symbol before opening a file.
   - Read only the relevant 50–150 line window (`StartLine` / `EndLine`), never whole 800-line files unless small (<200 lines).

2. **Batch Independent Calls**
   - Issue independent file reads, searches, and edits in the same turn. Every extra turn re-sends the full conversation history.

3. **Never Re-Read Unchanged Code**
   - Track what is already in context; only re-read lines after an external edit or merge.

4. **Compact at Milestone Boundaries**
   - Once a feature or bugfix is committed and verified, compact or open a fresh session with a concise summary instead of carrying 50k tokens of old logs.
