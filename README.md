# AIDLC Agent Skills — Enterprise AI Problem-Solving Toolkit

> **A production-tested AI-Driven Development Lifecycle (AIDLC) operating system: structured specs, hypothesis-driven debugging, adversarial code review, domain playbooks, and 40–60% token-budget optimization for Claude Code, Google Antigravity, and GitHub Copilot.**

Built by **Kaunain Ahmad** ([kaunain.fincz.com](https://kaunain.fincz.com)) from 15+ years of Enterprise Java, Spring Boot, Angular, Reinsurance (Solvency II), and US Healthcare engineering.

---

## Why Ad-Hoc AI Prompting Fails (And How AIDLC Solves It)

| Real-World Failure Mode | What Ad-Hoc AI Does | What AIDLC Enforces |
|---|---|---|
| **Shotgun Debugging** | Guesses & patches symptoms across 5 files | `/aidlc-debug` + `root-cause-debugger`: Reproduce -> Isolate -> Max 2 Hypotheses -> Minimal Fix -> Regression Test |
| **Context Bloat & Cost** | Reads whole 1,000-line files sequentially | `token-budget-optimizer`: `rg` symbol search -> 50–150 line reads -> parallel batching -> `/aidlc-handoff` |
| **Silent Production Regressions** | Skips failure paths, introduces N+1 SQL or leaks | `/aidlc-review` + `enterprise-code-reviewer`: `[BLOCKER]`/`[WARNING]` gate on DB, security, concurrency & tests |
| **Breaking Framework Upgrades** | Big-bang version jumps that break Hibernate/Security | `java-spring-lts-upgrade`: Incremental hops, `javax`->`jakarta`, `SecurityFilterChain`, sequence allocation checks |
| **Over-Engineered Designs** | Jumps into code before checking trade-offs | `/aidlc-spec` + `solution-architect`: Blast radius, 3+ failure modes, rollback plan, verification commands |

---

## The AIDLC Problem-Solving Loop

```text
  [1. INCEPTION]          [2. DIAGNOSE / DESIGN]        [3. CONSTRUCTION]
   /aidlc-spec      --->   root-cause-debugger    --->   Domain SKILL.md +
  (Contracts &             solution-architect            token-budget-optimizer
   Failure Modes)          (Evidence & ADR)              (Targeted Batched Edits)
         ^                                                         |
         |                                                         v
  [5. COMPACT & HANDOFF]  <---   [4. ADVERSARIAL VERIFICATION] <---'
   /aidlc-handoff                 /aidlc-review + enterprise-code-reviewer
  (Fresh Low-Token State)        (Tests + Build + [BLOCKER] Gate)
```

---

## Toolkit Catalog

### Slash Commands (`commands/`)
| Command | Purpose | When to Use |
|---|---|---|
| `/aidlc-spec` | Produces a decision-complete Inception Spec (blast radius, contracts, 3+ failure modes, verification gate) | Before implementing any feature or non-trivial refactor |
| `/aidlc-debug` | Enforces a 5-phase evidence-first debugging protocol (no guessing) | Investigating bugs, flaky tests, 500 errors, or incidents |
| `/aidlc-review` | Runs an adversarial pre-merge diff audit with `[BLOCKER]` / `[WARNING]` / `[NIT]` rubric | Before committing or opening a Pull Request |
| `/aidlc-handoff` | Compacts session state into a high-signal handoff snapshot | At milestone boundaries to reset context cleanly |

### Specialized Agents (`agents/`)
| Agent | Persona & Focus |
|---|---|
| `enterprise-code-reviewer` | Principal Staff Engineer auditing correctness, N+1 SQL, `@Transactional` boundaries, security, NDA hygiene, and test proof |
| `root-cause-debugger` | Production Reliability Engineer running hypothesis-driven triage across JVM/Spring, SQL, Angular/React, and CI/CD |
| `solution-architect` | Enterprise Architect producing Architecture Decision Records (ADRs) with trade-off matrices and rollback plans |

### Domain & Optimization Skills (`skills/`)
| Skill | Problem Domain |
|---|---|
| `token-budget-optimizer` | Cuts token waste by 40–60% via symbol search, bounded line reads, parallel batching, and subagent isolation |
| `root-cause-debugging` | Step-by-step incident triage matrix & regression-test-first bugfixing |
| `java-spring-lts-upgrade` | Safe Java 17/21, Spring Boot 3.x, Hibernate 6.x & Spring Security 6 upgrades with CVE verification |
| `sql-performance-tuning` | `EXPLAIN (ANALYZE, BUFFERS)`, JPA N+1 fixes, composite index ordering, and keyset pagination |
| `angular-enterprise-patterns` | Signals, `OnPush`, RxJS `takeUntilDestroyed()`, SSR hydration guards, and XSS hygiene |

### Templates (`templates/`)
- [`AIDLC_HANDOFF.md`](templates/AIDLC_HANDOFF.md) — Milestone context compaction template
- [`INCIDENT_POSTMORTEM.md`](templates/INCIDENT_POSTMORTEM.md) — Blameless root-cause postmortem template

---

## Quick Start

### Option 1: One-Command Installer (`install.sh`)

```bash
# Preview what will be installed into the current project
./install.sh --target all --local --dry-run

# Install into the current project (.claude/, .gemini/, .github/)
./install.sh --target all --local

# Or install globally for Claude Code & Google Antigravity (~/.claude, ~/.gemini)
./install.sh --target claude --global
./install.sh --target antigravity --global
```

### Option 2: Manual Copy
- **Claude Code:** Copy `skills/`, `commands/`, `agents/` into `.claude/` (or `~/.claude/`)
- **Google Antigravity:** Copy `skills/`, `commands/`, `agents/` into `.gemini/` (or `~/.gemini/`)
- **GitHub Copilot:** Copy `commands/` into `.github/prompts/` and `skills/` into `.github/skills/`

---

## Repository Structure

```text
aidlc-agent-skills/
├── agents/
│   ├── enterprise-code-reviewer.md
│   ├── root-cause-debugger.md
│   └── solution-architect.md
├── commands/
│   ├── aidlc-debug.md
│   ├── aidlc-handoff.md
│   ├── aidlc-review.md
│   └── aidlc-spec.md
├── skills/
│   ├── angular-enterprise-patterns/SKILL.md
│   ├── java-spring-lts-upgrade/SKILL.md
│   ├── root-cause-debugging/SKILL.md
│   ├── sql-performance-tuning/SKILL.md
│   └── token-budget-optimizer/SKILL.md
├── templates/
│   ├── AIDLC_HANDOFF.md
│   └── INCIDENT_POSTMORTEM.md
├── install.sh
└── README.md
```

---

## License

MIT — [Kaunain Ahmad](https://kaunain.fincz.com)
