# CI/CD & Code Quality

Traccar uses automated workflows to ensure code stability and maintain a consistent coding standard across the full stack.

## 1. GitHub Actions (CI/CD)

Both backend and frontend utilize GitHub Actions located in `.github/workflows/`.

### Backend (`traccar`)
- **`gradle.yml`**: Compiles the Java code and runs the unit/integration tests on every push and Pull Request.
- **`release.yml`**: Automates the build and packaging of the server for distribution (JARs, installer scripts).

### Frontend (`traccar-web`)
- **`build.yml`**: Verifies that the React application can be built successfully using Vite.
- **`lint.yml`**: Runs specialized linting checks to enforce React best practices.
- **`translation.yml`**: Orchestrates the synchronization of JSON translation files with external translation portals.

## 2. Code Style & Quality

### Backend (Checkstyle)
- **Configuration**: `gradle/checkstyle.xml`
- **Enforcement**: Gradle runs Checkstyle as part of the `build` task.
- **Rules**: Focuses on indentation (4 spaces), import ordering, and naming conventions.
- **Action**: To check locally, run `./gradlew checkstyleMain`.

### Frontend (ESLint)
- **Configuration**: `eslint.config.js`
- **Enforcement**: Integrated into the Vite build process.
- **Rules**: Follows `standard` React and JSX rules to ensure clean, error-free component code.
- **Action**: Run `npm run lint` for a full project scan.

## 3. Deployment Pipeline
The "Full Pack" Traccar deployment is often containerized. Every significant change is verified against the Docker build process to ensure that the server, web interface, and database drivers collaborate correctly in a containerized environment.
