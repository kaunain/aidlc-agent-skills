---
name: java-spring-lts-upgrade
description: Safely upgrade Java, Spring Boot, and Hibernate dependencies to LTS releases while patching CVEs and preserving API compatibility.
---

# Java & Spring Boot LTS Upgrade Skill

Use this skill when upgrading enterprise Java backends (Java 17/21, Spring Boot 3.x, Hibernate 6.x) to eliminate CVEs without breaking production behavior.

## Workflow

1. **Audit Current Versions & CVEs**
   - Inspect `pom.xml` or `build.gradle` for `java.version`, `spring-boot-starter-parent`, Hibernate, Jackson, and Netty versions.
   - List deprecated APIs (`javax.*` -> `jakarta.*`, `WebSecurityConfigurerAdapter`, Hibernate 5->6 dialect/query changes).

2. **Plan Incremental Hop**
   - Never jump multiple major versions without an intermediate test pass.
   - Separate build-plugin/BOM updates from behavioral code refactors.

3. **Execute & Verify**
   - Update parent BOM and property versions first.
   - Run full compile + test suite (`mvn test` / `gradle test`).
   - Check SQL generation and lazy-loading behavior in Hibernate integration tests.
   - Confirm zero critical/high CVEs remain.
