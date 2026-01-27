# Traccar GPS Tracking Server

High-performance, modular [GPS tracking server](https://www.traccar.org).

## Overview

Traccar is the most popular open-source GPS tracking system. It supports over 200 tracking protocols and thousands of device models. This repository contains the backend server written in Java.

For the web interface, please check the [traccar-web repository](https://github.com/traccar/traccar-web).

## Tech Stack

- **Lanuage**: Java 17
- **Networking**: [Netty](https://netty.io/)
- **Dependency Injection**: [Guice](https://github.com/google/guice)
- **API**: [Jersey](https://eclipse-ee4j.github.io/jersey/) (JAX-RS)
- **Database Persistence**: Custom lightweight storage layer with [HikariCP](https://github.com/brettwooldridge/HikariCP)
- **Migrations**: [Liquibase](https://www.liquibase.org/)
- **Build System**: [Gradle](https://gradle.org/)

## Getting Started

### Prerequisites

- Java Development Kit (JDK) 17 or newer
- A database (H2, MySQL, PostgreSQL, MariaDB, or SQL Server)

### Installation & Development

1. **Clone** the repository.
2. **Setup** the configuration file (default is `debug.xml`).
3. **Run** the server using Gradle:

```bash
./gradlew run
```

### Build

To build a standalone JAR file:

```bash
./gradlew assemble
```

The output will be in the `target` directory.

## Core Services

- **Protocol Decoders**: High-performance networking layer using Netty to handle device communication.
- **REST API**: Comprehensive management API for users, devices, geofences, and reports.
- **Event Engine**: Automatic event generation for geofences, overspeeding, and maintenance.
- **Forwarding**: Support for forwarding GPS data to external systems (HTTP, MQTT, Kafka, etc.).

## Documentation

- [Project Structure](docs/structure.md)
- [Testing Guide](docs/testing.md) (How to write protocol tests)
- [Configuration Reference](docs/configuration.md) (Keys.java & traccar.xml)
- [Advanced Concepts](docs/advanced.md) (Computed Attributes & Notifications)
- [Protocol Development](docs/protocols.md) (Adding new hardware support)
- [Caching Architecture](docs/caching.md) (In-memory performance)
- [CI/CD & Code Quality](docs/operations.md) (GitHub Actions & Checkstyle)
- [Troubleshooting & FAQ](docs/troubleshooting.md) (Common issues)
- [Performance Tuning](docs/performance.md) (JVM, Netty & HikariCP)
- [Development Tools](docs/tools.md) (Python scripts & Generators)
- [API Documentation](docs/api.md) (OpenAPI & Authentication)
- [Reporting Engine](docs/reports.md) (Architecture & Providers)
- [Database & Persistence](docs/database.md) (Liquibase & Storage)
- [Security Overview](docs/security.md) (Authentication & Permissions)
- [API Reference](https://www.traccar.org/api-reference/)
- [Protocol Documentation](https://www.traccar.org/protocols/)

## License

[Apache License, Version 2.0](LICENSE.txt)
