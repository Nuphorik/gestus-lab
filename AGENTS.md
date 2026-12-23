# Gestus

## Context

Workshop participants use Gestus to manage projects, keywords, and documents for a fictional events company. Each project represents an engagement. The workshop includes administrator, project editor, and read-only accounts.

## Working locations

- `client/src/routes/` contains SvelteKit pages and server loads. `(auth)` contains login, and `(app)` contains projects, users, and statistics. Start with `client/src/hooks.server.js` for session handling.
- `client/src/components/` contains shared UI and forms. `client/src/lib/api/` contains API wrappers, `client/src/lib/axiosClient.js` configures bearer tokens and response handling, and `client/src/lib/stores/` contains shared state.
- `server/src/main/java/xyz/gestus/gestus/feature/` groups controllers, services, repositories, and DTOs by feature. The sibling `core/` directory contains Spring Security, exception handling, and the audit logging aspect.
- `server/src/main/resources/` contains application configuration and workshop seed data. `InitialDataLoader` initializes the administrator. `TrainingSeeder` runs in the development profile with `TRAINING_SEED=true` and adds sample projects only when both projects and keywords are empty. `seed/project-locations.csv` is workshop reference data. Hibernate updates the schema on startup with `ddl-auto=update`.
- `server/src/test/java/xyz/gestus/gestus/` contains the Spring context and seed tests. `PostgresIntegrationTest` supplies their database configuration.

## Commands

Use Node.js 24 with npm, JDK 21 or 17, and PostgreSQL 17. Follow [README.md](README.md) for `.env` setup, loading the environment in each terminal, and setting up PostgreSQL without Docker. The default UI, API, and database ports are `5173`, `8080`, and `55432`. When changing ports, keep `VITE_API_URL` and `CORS_ALLOWED_ORIGIN` aligned with the API and UI addresses.

| Task | Directory | Command | Result |
| --- | --- | --- | --- |
| Start | Repository root, then `client/` | With Docker running, run `node bootstrap.js`. In a second terminal, load `.env`, then run `npm run dev -- --port 5173 --strictPort` from `client/`. | Starts PostgreSQL, the API, and the UI at `http://localhost:5173`. |
| Tests | `server/` | Windows `./mvnw.cmd test`, Bash `bash mvnw test` | Runs the Spring tests with PostgreSQL via Testcontainers by default. |
| Client build | `client/` | `npm ci` followed by `npm run build` | Verifies the SvelteKit production build. |

For manual startup, load `.env`, then run `./mvnw.cmd spring-boot:run` on Windows or `bash mvnw spring-boot:run` in Bash from `server/`. In a second terminal, load `.env`, run `npm ci` from `client/`, and start Vite using the command above. For tests without Docker, set `TEST_DATABASE_URL`, `TEST_DATABASE_USERNAME`, and `TEST_DATABASE_PASSWORD` for a separate, empty PostgreSQL test database.

## Three coding rules

1. Keep backend changes in the owning feature package. Use the existing controller, service, repository, and DTO boundaries where present. When an endpoint contract changes, update its client API wrapper and affected callers in the same change.
2. Route authenticated client requests through the existing API services or `createAxiosClient` so they share bearer-token and error handling.
3. Keep seed changes safe to rerun. Preserve the check for existing demo accounts and the guard that inserts demo projects only when both projects and keywords are empty.

## Verification

Run the backend tests for server changes, the client build for frontend changes, and both for changes that cross the API boundary. The client currently exposes build, dev, and preview scripts. For behavior changes, exercise the affected flow in the browser with the relevant demo roles. The README's Penang search and project details give a starting point for checking the seeded project, keyword, and document flows. Report the checks run and identify the specific cause of any failure or blocker.
