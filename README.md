# webtools-service-registry

`webtools-service-registry` is a service registry built with Spring Boot and Spring Cloud Netflix Eureka. It serves as the central discovery server for the webtools microservices ecosystem, allowing services to register and discover other services dynamically.

## Tech Stack

- **Java 21**
- **Spring Boot 3.4.2**
- **Spring Cloud 2024.0.0**
- **Netflix Eureka Server**
- **Maven**

## Runtime profiles

The standard Docker image defaults to the `homelab` profile. The selected profile can be overridden through `SPRING_PROFILES_ACTIVE`.

| Profile | Configuration | Intended runtime |
|---|---|---|
| `homelab` | `application-homelab.yaml` | Homelab Docker network; Eureka listens on 8188 and advertises the Docker service name |
| `public` | `application-public.yaml` | Public deployment using the dedicated Render Dockerfile |

The homelab profile defaults to the Docker service name `webtools-service-registry` and disables self-registration and registry fetching by the Eureka server. The hostname and Eureka client flags can be overridden with `EUREKA_INSTANCE_HOSTNAME`, `EUREKA_CLIENT_REGISTER_WITH_EUREKA` and `EUREKA_CLIENT_FETCH_REGISTRY`.

The Render-specific `Dockerfile.render` continues to select the `public` profile independently.

## Getting Started

### Prerequisites

- Java 21 JDK
- Maven (or use the provided `./mvnw` wrapper)

### Building the Project

To build the project and install the artifact to your local repository:

```bash
./mvnw clean install
```

### Running the Service Registry

To run Eureka locally with the homelab profile:

```bash
SPRING_PROFILES_ACTIVE=homelab ./mvnw spring-boot:run
```

To select the public profile explicitly:

```bash
SPRING_PROFILES_ACTIVE=public ./mvnw spring-boot:run
```

The homelab profile listens on port `8188`; the public profile uses its own configured port.

## Project Structure

- `src/main/java`: Contains the Spring Boot application entry point.
- `src/main/resources`: Shared and profile-specific configuration files.
- `Dockerfile`: Standard container image; defaults to `homelab` and honors `SPRING_PROFILES_ACTIVE`.
- `Dockerfile.render`: Render container image; selects `public`.
- `.github/workflows/maven.yml`: Maven verification on pull requests and image publication from `master`.
- `Jenkinsfile`: CI/CD pipeline definition.

## Homelab deployment context

This repository owns the Eureka service-registry application. The homelab deployment runs it as an internal service-discovery dependency; it is not a public application endpoint.

Private deployment owner: `ikoyski/myhomelab`, `pve/prod-pve/`. The runtime profile, internal listener and management binding are defined by the prod-pve Compose and Config Server files.

The application repository owns implementation and tests; the private homelab repository owns the deployment definition, host assignment, published ports, Caddy/Cloudflare routes, persistent volumes and operational runbooks. Read `ikoyski/myhomelab/docs/agent-start-here.md` and `docs/repository-catalog.md` there, then inspect the target guest's Compose/Caddy/configuration before operating. If you lack access to that private repository, do not infer private addresses, ports, routes, mounts, credentials or live health. Do not duplicate private allowlists, OAuth client details, tokens, certificates or host mappings into this repository.
