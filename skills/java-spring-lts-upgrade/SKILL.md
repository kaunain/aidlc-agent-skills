---
name: java-spring-lts-upgrade
description: Safely upgrade Java (17/21), Spring Boot (3.x), and Hibernate (6.x) to LTS releases while eliminating CVEs and preserving production behavior.
---

# Java & Spring Boot LTS Upgrade Playbook

Use this skill when upgrading enterprise Java backends to LTS releases without breaking runtime behavior, ORM queries, or security filters.

## Step 1: Audit Current Versions & CVEs

1. Inspect `pom.xml` or `build.gradle` for `java.version`, `spring-boot-starter-parent`, Hibernate, Jackson, Netty, and Tomcat versions.
2. Check dependency tree and known CVEs before changing anything:
   ```bash
   mvn dependency:tree -Dincludes=org.hibernate.orm,com.fasterxml.jackson.core,io.netty
   ```
3. Search for common breaking-change surfaces:
   ```bash
   rg -n "javax\.(persistence|validation|servlet|annotation)|WebSecurityConfigurerAdapter|JdbcTemplate\.query\(" src/
   ```

## Step 2: Plan Incremental Hops (Never Big-Bang)

- **Rule:** Never jump multiple major versions in one unverified commit.
  - Example path: `Boot 2.7 -> Boot 3.0 (Jakarta migration) -> Boot 3.2/3.3/3.4 LTS`.
- Separate **BOM/build-plugin bumps** from **behavioral code refactors** so regressions are easy to `git bisect`.

## Step 3: Known Breaking-Change Checklist

- **Jakarta Namespace:** `javax.*` -> `jakarta.*` (JPA, Validation, Servlet, Annotation). Use OpenRewrite (`rewrite-spring`) for large codebases.
- **Spring Security 6:** Replace `WebSecurityConfigurerAdapter` with `@Bean SecurityFilterChain`; replace `antMatchers()` with `requestMatchers()`.
- **Hibernate 6:**
  - Verify sequence allocation (`@SequenceGenerator` default `allocationSize = 50` vs legacy `1` — mismatch causes negative IDs or constraint errors!).
  - Check `@Type` / `UserType` custom mappings (JSONB, UUID) and HQL `DISTINCT` / `COUNT` query changes.
  - Test lazy-loading and `JOIN FETCH` queries against a real DB (Testcontainers), not just H2.
- **Spring Boot 3.x Observability & Actuator:** Verify `/actuator/health` and Micrometer metric tag changes if dashboards/alerts depend on them.

## Step 4: Verify & Lock Down

1. Run full build and test suite: `mvn clean verify` (or `./gradlew check`).
2. Inspect generated SQL in integration tests for unexpected N+1 or dialect regressions.
3. Re-run CVE/dependency scan to confirm zero critical/high vulnerabilities remain.
