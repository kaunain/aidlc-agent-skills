---
name: sql-performance-tuning
description: Diagnose and fix slow SQL queries, JPA/Hibernate N+1 problems, lock contention, and pagination bottlenecks in enterprise applications.
---

# SQL & ORM Performance Tuning Playbook

Use this skill when an endpoint is slow, CPU/DB connections spike, or JPA/Hibernate generates excessive queries.

## Step 1: Measure Before Guessing

- Enable SQL logging/statistics in local/test runs to count queries per request.
- Capture the actual execution plan on realistic data volume:
  ```sql
  EXPLAIN (ANALYZE, BUFFERS)
  SELECT ...;
  ```
- Look for: `Seq Scan` on large tables, high `Buffers: shared read`, `Sort` spilling to disk, and nested loops over thousands of rows.

## Step 2: Fix ORM / JPA Anti-Patterns

1. **N+1 Queries:**
   - **Symptom:** 1 query for parent list + N queries for child collection inside a loop or mapper.
   - **Fix:** Use `@EntityGraph(attributePaths = ...)` or `JOIN FETCH` in JPQL, or project directly into a DTO (`SELECT new com.example.SummaryDto(...)`).
   - **Warning:** Never combine `JOIN FETCH` on a collection with `Pageable` (Hibernate paginates in memory -> `HHH90003004`). Instead, fetch IDs paginated first, then fetch entities by `WHERE id IN :ids`.

2. **Eager Fetching Abuse:**
   - Default `@ManyToOne` and `@OneToOne` are `EAGER` in JPA. Explicitly set `fetch = FetchType.LAZY` and opt-in per query.

3. **Open-Session-in-View (`spring.jpa.open-in-view`):**
   - Set `spring.jpa.open-in-view=false` so lazy-loading bugs fail fast in dev/tests instead of holding DB connections open during JSON serialization.

## Step 3: Index & Pagination Rules

- **Composite Index Order:** Equality columns first, range/sort columns last (`WHERE tenant_id = ? AND status = ? ORDER BY created_at DESC` -> index `(tenant_id, status, created_at DESC)`).
- **Avoid `OFFSET` on Deep Pages:** Replace `OFFSET 50000 LIMIT 50` with **keyset (cursor) pagination**:
  ```sql
  WHERE tenant_id = :tenantId AND (created_at, id) < (:lastCreatedAt, :lastId)
  ORDER BY created_at DESC, id DESC
  LIMIT 50;
  ```
- **Verify:** Re-run `EXPLAIN (ANALYZE, BUFFERS)` and confirm index scan + sub-10ms execution.
