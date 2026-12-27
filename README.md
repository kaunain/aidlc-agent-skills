# AIDLC Agent Skills & Token Optimization Toolkit

> **Production-tested AI-Native engineering workflows, reusable skills, custom agents, slash commands, and token-budget guardrails for Claude Code, GitHub Copilot, and Google Antigravity.**

Built by **Kaunain Ahmad** ([kaunain.fincz.com](https://kaunain.fincz.com)) from 15+ years of Enterprise Java, Spring Boot, Angular, Reinsurance (Solvency II), and US Healthcare engineering.

---

## Why This Repo Exists

Ad-hoc prompting breaks down on real enterprise codebases:
- **Context bloat & token waste:** Reading entire 1,000-line files repeatedly burns context windows and degrades reasoning quality.
- **Inconsistent output:** Without structured guardrails, AI agents skip tests, duplicate helpers, or miss security/CVE constraints.
- **Tool lock-in:** Teams use different AI CLIs and IDEs (`Claude Code`, `GitHub Copilot`, `Google Antigravity`), so workflows need portable Markdown conventions.

This repository packages **portable, battle-tested building blocks** for **AIDLC (AI-Driven Development Lifecycle)**.

---

## Repository Structure

```text
aidlc-agent-skills/
├── agents/
│   └── enterprise-code-reviewer.md    # Security, N+1 SQL, JVM & diff quality reviewer
├── commands/
│   └── aidlc-spec.md                  # /aidlc-spec slash command (Inception -> Construction)
├── skills/
│   ├── java-spring-lts-upgrade/
│   │   └── SKILL.md                   # Safe Java/Spring Boot/Hibernate LTS & CVE upgrade workflow
│   └── token-budget-optimizer/
│       └── SKILL.md                   # 40-60% token-cost reduction & context hygiene rules
└── README.md
```

---

## The AIDLC 3-Stage Workflow

1. **Inception (Spec & Guardrails):** Define scope, affected modules, schema/API contracts, and failure modes before writing code (`/aidlc-spec`).
2. **Construction (Skills + Batched Execution):** Load focused `SKILL.md` instructions, locate exact line ranges before reading, and batch independent edits.
3. **Operations (Verification & Hardening):** Run typecheck, unit tests, production build, and `enterprise-code-reviewer` checks before committing.

---

## Token Optimization Principles

| Anti-Pattern | Token-Optimized Pattern | Impact |
|---|---|---|
| Reading full files blindly | Search symbols first (`rg`/`grep`), read targeted 50–150 line ranges | **50–70% fewer input tokens** |
| Sequential single tool calls | Batch independent searches, reads, and edits in one turn | **Fewer round-trips & lower re-send cost** |
| Repeating long system prompts | Extract reusable `SKILL.md` + `/slash-commands` loaded on demand | **Consistent quality, minimal boilerplate** |
| Leaving stale context active | Compact or start fresh per milestone with a structured handoff | **Higher accuracy on complex refactors** |

---

## Quick Start

Copy any skill, agent, or command into your project or global AI CLI directory:

- **Claude Code:** `.claude/skills/`, `.claude/commands/`, `.claude/agents/`
- **GitHub Copilot:** `.github/copilot-instructions.md` or `.github/prompts/`
- **Google Antigravity:** `~/.gemini/skills/` or `<workspace>/.gemini/skills/`

---

## License

MIT — [Kaunain Ahmad](https://kaunain.fincz.com)
