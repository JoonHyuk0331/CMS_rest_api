# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

A CMS (Contents Management System) REST API built with Spring Boot 4 and Java 25. The project implements content CRUD operations with authentication and role-based access control (ADMIN, USER).

## Build & Run Commands

```bash
# Build
./gradlew build

# Run the application
./gradlew bootRun

# Run all tests
./gradlew test

# Run a single test class
./gradlew test --tests "com.malgn.SomeTest"

# Run a single test method
./gradlew test --tests "com.malgn.SomeTest.methodName"

# Clean build
./gradlew clean build
```

### Code Quality
```bash
# Run checkstyle for all source code (main and test)
./gradlew checkstyle

# Check code formatting with Spotless
./gradlew spotlessCheck

# Apply code formatting with Spotless
./gradlew spotlessApply
```

## Tech Stack

- **Java 25** (Amazon Corretto via SDKMAN, see `.sdkmanrc`)
- **Spring Boot 4.0.3** with Gradle 8.14
- **Spring Security** - multiple SecurityFilterChain beans with `@Order` for different paths
- **Spring Data JPA** with QueryDSL 7.1 (openfeign fork, Jakarta)
- **H2** in-memory database (`jdbc:h2:mem:test`) with SQL init scripts
- **Lombok** for boilerplate reduction
- **P6Spy** for SQL logging
- **JUnit 5** for testing

## Architecture

- Base package: `com.malgn`
- Configuration classes in `com.malgn.configure`
- Security filter chains are split into separate configuration classes:
  - `SecurityConfiguration` - default chain (all requests require authentication, CSRF/CORS disabled)
  - `H2DbSecurityConfiguration` - permits `/h2-console/**` without auth (highest precedence)
  - `ActuatorSecurityConfiguration` - permits actuator endpoints without auth (highest precedence)

### Layer Organization
Each domain follows this structure:
```
domain/
├── controller/ (REST endpoints)
├── service/ (Business logic)
├── repository/ (Data access)
├── model/
│   ├── entity/ (JPA entities)
│   ├── dto/ (Request/Response objects)
│   └── enums/
└── mapper/ (MapStruct mappers)
```

## Database

- H2 in-memory DB, schema managed via `src/main/resources/db/sql/h2-schema.sql`
- Initial data loaded from `src/main/resources/db/sql/h2-data.sql`
- JPA ddl-auto is set to `validate` - schema must match entity definitions
- H2 console available at `/h2-console` (no auth required)