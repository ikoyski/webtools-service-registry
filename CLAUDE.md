# CLAUDE.md - webtools-service-registry

## Build and Run Commands
- Build: `./mvnw clean install`
- Run: `./mvnw spring-boot:run`
- Test: `./mvnw test`
- Package: `./mvnw package`

## Coding Guidelines
- **Language**: Java 21
- **Framework**: Spring Boot 3.4.2, Spring Cloud 2024.0.0
- **Style**:
  - Follow standard Spring Boot project structure.
  - Use descriptive variable and method names.
  - Ensure all new features are covered by unit tests.
- **Configuration**:
  - Primary configuration in `src/main/resources/application.yaml`.
  - Environment-specific overrides in `application-homelab.yaml` and `application-public.yaml`.
  - The standard Docker image defaults to the `homelab` profile through `SPRING_PROFILES_ACTIVE=homelab`; deployments may override the environment variable to select another profile.
  - The Render-specific Dockerfile continues to select the `public` profile.

## Project Context
- This project is a Netflix Eureka Server used for service discovery in the `webtools` microservices architecture.
- It allows other `webtools` services to register and locate each other without hardcoding network locations.
- The `homelab` profile is the standard internal deployment: port 8188, Docker service-name discovery, and no Eureka self-registration or registry fetch by the server itself.
