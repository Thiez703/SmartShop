# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

SmartShop is a Jakarta EE web application (WAR) built with Maven. It uses Jakarta Servlet 6.1, JPA (via `persistence.xml`), and JUnit 5 for testing. The target Java version is 8.

## Build & Run Commands

```bash
# Build (produces target/SmartShop-1.0-SNAPSHOT.war)
./mvnw clean package

# Run tests
./mvnw test

# Run a single test class
./mvnw test -Dtest=YourTestClassName

# Skip tests during build
./mvnw clean package -DskipTests
```

The WAR must be deployed to a Jakarta EE-compatible servlet container (e.g., Apache Tomcat 10+). There is no embedded server configured — deploy `target/SmartShop-1.0-SNAPSHOT.war` to your container manually or via IDE run configuration.

## Architecture

- **`src/main/java/com/smartshop/smartshop/`** — Servlet classes (Jakarta Servlet annotations used; no XML servlet mappings)
- **`src/main/webapp/`** — JSP views and static resources
- **`src/main/webapp/WEB-INF/web.xml`** — Minimal web descriptor (Jakarta EE 6.0 schema)
- **`src/main/resources/META-INF/persistence.xml`** — JPA configuration (currently empty; add `persistence-unit` here when wiring a database)

## Key Dependencies

| Dependency | Version | Scope |
|---|---|---|
| `jakarta.servlet-api` | 6.1.0 | provided (container supplies it) |
| `junit-jupiter-api/engine` | 5.13.2 | test |

JPA is structurally present (`persistence.xml`) but no JPA provider (e.g., Hibernate, EclipseLink) or JDBC driver is declared in `pom.xml` yet — add them when implementing database features.
