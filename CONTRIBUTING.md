# Contributing to Traccar Backend

We welcome contributions to the Traccar project! Whether you're fixing a bug or adding a new protocol decoder, your help is appreciated.

## Code Style

- We follow standard Java coding conventions.
- **Checkstyle** is used to enforce formatting rules. Run `./gradlew check` to verify your changes.
- Use **Guice** for dependency injection.
- Ensure proper logging using **SLF4J**.

## Development Process

1. **Fork** the repository and create your feature branch.
2. **Setup** your development environment (IntelliJ IDEA is recommended).
3. **Run** the server using Gradle: `./gradlew run`.
4. **Test** your changes. Add new test cases in `src/test/java`.
5. **Verify** style: `./gradlew checkstyleMain`.
6. **Submit** a Pull Request with a detailed explanation.

## Protocol Decoders

If you're adding a new protocol:
- Place your decoder in `org.traccar.protocol`.
- Extend `BaseProtocolDecoder`.
- Add a new protocol entry in `MainModule.java`.
- Test with sample raw data in a dedicated test file.

## Reporting Issues

- Use GitHub Issues for bug reports and feature requests.
- Always include the version of Traccar and raw data samples if applicable.
