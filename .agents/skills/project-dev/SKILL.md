---
name: project-dev
description: Fix bugs, review changes, and maintain the VulnRadar backend using its Java/Spring/Gradle configuration and vulnerability intelligence scope. Use for repository development tasks, not unrelated projects or mentoring-only requests.
---

# VulnRadar development

Root `AGENTS.md` requests reading this file at the start of each repository task. Use it as project context; apply development procedures when relevant to the request. Recheck the owning files before relying on this snapshot.

## Current implementation

- `radarbe/` is the only application module and an independent Gradle build. Keep its wrapper and build files there; the repository root has no Gradle build.
- Entry point: `radarbe/src/main/java/com/vulnradar/radarbe/RadarbeApplication.java`. New Spring components belong under `com.vulnradar.radarbe` unless component scanning is deliberately reconfigured.
- `radarbe/src/main/resources/application.yaml` sets only `spring.application.name: radarbe`. No persistence layer, broker, external API client, credentials, or profiles are configured.
- `radarbe/src/test/java/com/vulnradar/radarbe/RadarbeApplicationTests.java` contains the `contextLoads()` smoke test. It checks Spring context startup, not HTTP endpoints or vulnerability processing.
- `README.md` describes planned functionality. NVD, FIRST EPSS, CISA KEV, PostgreSQL, the React dashboard, subscriptions, and notifications are not implemented yet.

## Build configuration

| Setting | Owning file | Configured value |
| --- | --- | --- |
| Java toolchain | `radarbe/build.gradle.kts` | 25 |
| Spring Boot plugin | Same | 4.2.0 |
| Dependency management plugin | Same | 1.1.7 |
| Gradle distribution | `radarbe/gradle/wrapper/gradle-wrapper.properties` | 9.9.3 |

- Preserve versions during unrelated fixes. Diagnose resolution or compatibility failures before changing pins or disabling tests.
- MVC and validation use Boot's modular `spring-boot-starter-webmvc`, `spring-boot-starter-validation`, and corresponding `-test` starters. Check the configured Boot major version before following older examples.
- Lombok is configured for compile-only use and annotation processing in main and test code. Validation and Lombok are available dependencies, but the scaffold does not currently use them.
- Tests use JUnit Platform. Preserve wrapper scripts and JAR. `radarbe/.gitattributes` requires LF for `gradlew`, CRLF for batch files, and binary treatment for JARs.

## Verification and diagnosis

Run commands from `radarbe/`, using its checked-in wrapper. Select the command needed for the change:

```bash
./gradlew test
./gradlew test --tests 'com.vulnradar.radarbe.RadarbeApplicationTests'
./gradlew build
./gradlew bootRun
```

`build` includes tests. Use `./gradlew --version` when diagnosing the build environment.

- Distinguish the JVM launching Gradle from the Java 25 compilation/test toolchain. The terminal's default Java version may differ from the toolchain and IDE settings.
- Gradle needs a writable user cache and may download its distribution or Maven Central dependencies. Follow environment approval rules when sandbox permissions block the cache or network.
- The wrapper sets a 10-second network timeout, zero retries, and distribution URL validation. Distinguish network, unavailable artifacts, cache permissions, and missing toolchains from code failures.
- For context startup failures, inspect the underlying exception. The scaffold has no database to reset; retain `@SpringBootTest` when testing context startup.
- Test changed behavior directly. Use plain unit tests for processing logic when Spring wiring is irrelevant.
- Treat a successful context test as evidence of startup only. Do not report unimplemented roadmap features as regressions.

## Product boundaries

VulnRadar aggregates vulnerability records, exploitation evidence, and security reports for developers and small teams. The initial planned sources are NVD, FIRST EPSS, and CISA KEV.

- Start from the modular Spring Boot backend described in README. Kafka, independently deployed services, Elasticsearch, AI analysis, IDE plugins, and an MCP server are later possibilities, not existing infrastructure or requirements for every change.
- When implementing ingestion, retain source references and synchronization timestamps. Repeated imports should update existing vulnerabilities without duplicate records or notifications. No schema or deduplication mechanism has been implemented yet.
- Keep severity, estimated exploitation probability, and evidence of known exploitation distinct. Missing data must not be interpreted as proof that a vulnerability is safe or unexploited.
- Treat local conversation notes as design background, not automatically approved requirements or current API documentation.

## Repository guidance

- Follow root `AGENTS.md`. Explicit mentoring uses `.agents/skills/socratic-mentor/SKILL.md`; leave implementation edits to the user unless they request direct edits.
- Root and module `.gitignore` files cover build output. Root rules also ignore `.env` files except `.env.example`, and local notes under `docs/local/`. Keep credentials and local notes out of commits, and retain tracked wrapper files.
- `.idea/gradle.xml` links `radarbe/`; `.idea/misc.xml` records IDE JDK settings. These are IDE configuration, not prerequisites for a command-line build.
- Preserve unrelated work and avoid rewriting README or project guidance as a side effect of an application fix.

Report changed behavior, affected files, verification results, and concrete blockers. Distinguish observed results from assumptions.
