---
name: project-dev
description: Fix bugs, review changes, and maintain the SEJ/Selyzer repository using its Java/Spring/Gradle constraints and service boundaries. Use with a specific problem in this repo, not for unrelated projects or mentoring-only requests.
---

# Project development

Root `AGENTS.md` requests reading this file at the start of each repository task. Use it as project context; apply development and verification procedures only when relevant to the user's request. The skill can also be invoked explicitly with `$project-dev` followed by a bug, review request, or maintenance problem. Resolve repository-relative paths from the Git root containing `selyzer/settings.gradle.kts`. Recheck relevant files before relying on this snapshot; configuration may change.

## Actual implementation

- `selyzer/` is the only application module and is an independent Gradle build. There is no root wrapper or root Gradle build.
- Entry point: `selyzer/src/main/java/com/sej/selyzer/SelyzerApplication.java`. New Spring components belong under `com.sej.selyzer` unless scanning is deliberately reconfigured.
- `selyzer/src/main/resources/application.yaml` sets only `spring.application.name: selyzer`. No persistence layer, broker, credentials, or profiles are configured.
- `selyzer/src/test/java/com/sej/selyzer/SelyzerApplicationTests.java` contains only a context-loading smoke test. Passing it does not establish event-processing correctness.
- `README.md` describes a target architecture. The React frontend, TypeScript/Playwright scraper, notifications, PostgreSQL, containers, and Kubernetes are not implemented integrations to repair. Do not introduce them incidentally during maintenance.
- Read applicable `AGENTS.md` instructions as they evolve; do not invent missing conventions.

## Build constraints

Treat these as configured pins, not proof that artifacts are available or the build has been verified:

| Setting | Source | Configured value |
| --- | --- | --- |
| Java toolchain | `selyzer/build.gradle.kts` | 25 |
| Spring Boot plugin | Same | 4.2.0 |
| Dependency management plugin | Same | 1.1.7 |
| Gradle distribution | `selyzer/gradle/wrapper/gradle-wrapper.properties` | 9.9.2 |

- Preserve versions during unrelated fixes. For a build compatibility or artifact-resolution problem, establish the cause before changing pins; do not silently downgrade or disable tests.
- Spring MVC and validation use Boot's modular `spring-boot-starter-webmvc`, `spring-boot-starter-validation`, and corresponding `-test` starters. Check the configured major version before replacing dependencies or imports with an older tutorial's examples.
- Lombok has compile-only and annotation-processor configuration for main and test code. Investigate compiler versus IDE annotation processing before replacing Lombok-generated code as a workaround.
- Test tasks use JUnit Platform. Preserve Gradle wrapper scripts and JAR. `selyzer/.gitattributes` requires LF for `gradlew`, CRLF for batch files, and binary treatment for JARs.

## Failure diagnosis and verification

Run from `selyzer/`, using the checked-in wrapper:

```bash
./gradlew --version
./gradlew test
./gradlew build
./gradlew bootRun
```

Choose the relevant command, not the entire sequence. `build` includes tests. For a focused regression, use `./gradlew test --tests 'actual.package.ActualTest'` with an existing or newly added test class.

- Check both the launcher JVM and the Java 25 compilation toolchain when compilation cannot start; they are distinct settings.
- Wrapper startup may require a distribution download and writable Gradle caches; dependency resolution uses Maven Central. The wrapper config sets a 10-second network timeout, zero retries, and distribution URL validation. Distinguish network, missing artifact, cache-permission, and toolchain failures from code failures. Follow environment approval rules when blocked rather than weakening the build or claiming tests passed.
- For context-test failures, inspect the underlying startup exception. No existing database needs resetting. Do not remove `@SpringBootTest` just to make the suite green.
- Test newly fixed behavior directly; keep pure processing tests independent of Spring when wiring is irrelevant.
- For reviews, assess actionable regressions in the diff. Unimplemented roadmap features are not defects in the scaffold.

## Product boundaries

The intended Java responsibility is event analysis and processing; browser collection belongs to the future scraper. Keep fixes within the affected responsibility.

When touching event processing, preserve README requirements: source links and collection timestamps remain traceable, dates and venues are normalized, and repeat ingestion avoids duplicate events or notifications. No event schema or deduplication algorithm is implemented yet. Identify any new contract as a proposal rather than an established invariant.

## Existing files to preserve

- `.agents/skills/socratic-mentor/SKILL.md` is a separate mentoring workflow. Preserve it and respect explicit mentoring requests; it does not turn direct bug-fix requests into mentoring sessions.
- Root and module `.gitignore` files cover generated build output; root rules also cover future Node/Playwright output and `.env` files, while allowing `.env.example`. Keep wrapper files tracked and secrets out of examples.
- Do not rewrite README, change project guidance, or repair unrelated skill discovery as a side effect of a fix.

Report the affected behavior, changed files, verification result, and concrete blockers. Separate observed results from untested assumptions.
