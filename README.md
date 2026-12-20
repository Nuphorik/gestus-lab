# Gestus training lab

Gestus manages projects, keywords and documents. This workshop uses a [2024 version of Gestus](https://github.com/sweet-peach/gestus.xyz/tree/9650743e7958894c794c418972b97b13c5a48f41) under the [MIT licence](LICENSE). Spring Boot and SvelteKit run locally. Choose Docker Compose or a local PostgreSQL installation for the database.

## Install the tools

Install JDK 21, Node.js 24 with npm, and either Docker with Compose or PostgreSQL 17. JDK 17 also works. The Maven wrapper downloads Maven when first needed.

On Windows:

1. Install [Node.js 24](https://nodejs.org/en/download/archive) using the Windows installer.
2. Install [Eclipse Temurin JDK 21](https://adoptium.net/temurin/releases/?version=21). Select the installer options to add Java to PATH and set `JAVA_HOME`.
3. Install [Docker Desktop](https://www.docker.com/products/docker-desktop/) or the [PostgreSQL 17 Windows installer](https://www.postgresql.org/download/windows/), including its command-line tools.
4. Open a new terminal and check `node --version`, `npm --version` and `java -version`.

## Create and load .env

Run commands from the `gestus-lab` folder. Copy `.env.example` to `.env` if `.env` does not already exist, then open it in a text editor. The example contains the usual ports and URLs. Keep the file private and use workshop credentials only.

**PowerShell**

```powershell
Copy-Item .env.example .env
notepad .env
```

**macOS terminal**

```bash
cp .env.example .env
open -e .env
```

Copy only on first setup: copying over an existing `.env` replaces its settings. Enter values without quotes, spaces or shell special characters; use letters, numbers, underscores and hyphens for passwords. This keeps the file compatible with both terminals below.

For Docker, set `ROOT_USER_PASSWORD` to the classroom password. Bootstrap fills the blank database password and JWT secret. For local PostgreSQL, set `DATABASE_PASSWORD` to the database user's password, set `ROOT_USER_PASSWORD`, and generate a `JWT_SECRET` with the following command. Paste the output into `.env`:

```bash
node -e "console.log(require('node:crypto').randomBytes(64).toString('hex'))"
```

When running commands manually, load `.env` from the repository root in **each new terminal**:

**PowerShell**

```powershell
Get-Content .env | Where-Object { $_ -match '^[A-Za-z_][A-Za-z0-9_]*=' } | ForEach-Object {
    $name, $value = $_ -split '=', 2
    [Environment]::SetEnvironmentVariable($name, $value, 'Process')
}
```

**macOS terminal**

```bash
set -a
source .env
set +a
```

Reload the file after changing it. The macOS command executes the file, so only load a `.env` you trust.

## Start with Docker

Start Docker, then run this from the repository root:

```bash
node bootstrap.js
```

Keep the terminal open. Bootstrap fills blank secrets in `.env`, starts PostgreSQL, installs frontend dependencies and starts the API. In a second terminal, load `.env` as shown above and start the frontend:

```bash
cd client
npm run dev -- --port 5173 --strictPort
```

Open http://localhost:5173. The API runs on port 8080 and Docker PostgreSQL on port 55432. Bootstrap also creates `client/.env.local` on first run; the `VITE_API_URL` loaded from `.env` takes precedence.

## Start without Docker

Install and start PostgreSQL 17. On Windows, choose port **55432** during installation to match `.env.example`; otherwise update `DATABASE_PORT` and the test URL in `.env` to your PostgreSQL port. On macOS, use your existing PostgreSQL installation or install PostgreSQL 17 and start its service.

Connect to PostgreSQL as an administrator. On Windows, for example:

```powershell
& 'C:\Program Files\PostgreSQL\17\bin\psql.exe' -h 127.0.0.1 -p 55432 -U postgres -d postgres
```

At the `psql` prompt, create a user and separate application and test databases. Set the user password when prompted:

```sql
CREATE ROLE gestus LOGIN;
\password gestus
CREATE DATABASE gestus OWNER gestus;
CREATE DATABASE gestus_test OWNER gestus;
\q
```

If these names already exist, choose unused names and update `.env` to match. Add the database password and JWT secret to `.env` as described above. Then load `.env` in a terminal and start the backend:

**PowerShell**

```powershell
cd server
.\mvnw.cmd spring-boot:run
```

**macOS terminal**

```bash
cd server
./mvnw spring-boot:run
```

Keep the backend terminal open. In a second terminal, load `.env` from the repository root, then run:

```bash
cd client
npm ci
npm run dev -- --port 5173 --strictPort
```

Open http://localhost:5173. The backend creates the tables, administrator and sample data on first startup.

## Try the sample data

Use ROOT_USER_PASSWORD in the local .env for all three demo accounts. Keep that file private. Changing the value after initial setup does not reset existing users.

| Email | Role |
| --- | --- |
| admin@example.test | Administrator |
| modifier@example.test | Project editor |
| reader@example.test | Read only |

The sample company manages events. Each Gestus project represents one engagement, with execution dates, keywords and documents. The 12 projects include eight active and four closed records.

Search for **Penang**. You should see Penang Digital Commerce Forum and Penang Food Carnival. Filter by **commerce** to narrow the results to Penang Digital Commerce Forum. Open its project details to find the event brief and Operations folder.

For January 2027, compare the execution dates for Penang Food Carnival, Cyberjaya Startup Expo, KL Indie Music Festival and Johor Anime Convention. They overlap on 19 January. Klang Valley Charity Run starts on 31 January and ends on 1 February.

[Project locations](server/src/main/resources/seed/project-locations.csv) provides approximate city coordinates keyed by project code. These are fictional planning examples. Multiple projects can share a point and Putrajaya Family Fun Day has no coordinates. The CSV is a reference file. Bootstrap does not import it into the application.

On first run the seeder adds the 12 projects only if both projects and keywords are empty. Restarting preserves your edits. If a previous workshop database has different dates, keep it intact and run a fresh clone in a uniquely named folder with an unused database port in `.env`. The account seeder adds missing demo accounts by email.

## Run the SQL manually

If the seeder fails, first check that the API created the tables and the administrator. The SQL scripts need both. Open a terminal in the repository root and run the command for your shell. The transaction rolls back if either file fails.

**Windows Command Prompt**

```cmd
type server\src\main\resources\seed\01-users.sql server\src\main\resources\seed\02-projects.sql | docker compose exec -T db17 psql -U gestus -d gestus -v ON_ERROR_STOP=1 -1 -f -
```

**Bash**

```bash
cat server/src/main/resources/seed/0*.sql | docker compose exec -T db17 psql -U gestus -d gestus -v ON_ERROR_STOP=1 -1 -f -
```

Alternatively, open the two files in a PostgreSQL client and run them in numeric order. These are the same files the Spring seeder loads.

## Check the setup

With Docker running, run these commands from the repository root. By default, the tests start their own database and do not require bootstrap.

**Bash**

```bash
(cd server && bash mvnw test)
(cd client && npm ci && npm run build)
```

**PowerShell**

```powershell
Push-Location server
./mvnw.cmd test
Pop-Location
Push-Location client
npm ci
npm run build
Pop-Location
```

By default, the Spring tests use Testcontainers and require a running Docker engine. If `mvnw test` reports `Could not find a valid Docker environment`, start Docker Desktop and wait for it to be ready, then retry. The UI build can also be checked in Node.js 24 Alpine with `docker build -t gestus-ui-check client`. The development UI runs locally as shown above. Hibernate uses ddl-auto=update. This baseline has no versioned migrations or rollback scripts.

### Run backend tests without Docker

Use a **separate, empty PostgreSQL database** owned by the test user. Tests create and modify tables and data; never use the application database or a database containing data you need. The setup above creates `gestus_test` for this purpose. Uncomment the three `TEST_DATABASE_*` entries in `.env`, enter the database user's password and load `.env` in a new terminal as shown above. Then run:

```powershell
Set-Location server
.\mvnw.cmd test
```

On macOS, run `cd server` and `./mvnw test`. The test database retains its data between runs; use a new empty database if it has been modified outside the tests. To return to Testcontainers, comment out the test entries and open a new terminal.
