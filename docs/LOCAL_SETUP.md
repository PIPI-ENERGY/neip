# Local development setup

Everyone develops on their own computer, against their own local database. This costs nothing and needs no
account on Vercel or Neon. Allow about 30 minutes the first time.

Never commit `.env.local`, passwords, tokens or connection strings. Never paste them into chat or screenshots.

## 1. Install the tools

| Tool | Version | Notes |
|---|---|---|
| Git | current | https://git-scm.com |
| Node.js | 20.9 or newer (22 LTS recommended) | https://nodejs.org . Check with `node -v` |
| PostgreSQL with PostGIS | 16 recommended (14 or newer works) | see section 2 |

A code editor such as VS Code is recommended.

## 2. A local PostgreSQL database with PostGIS

Pick **one** of these. Option A is lighter on a computer with little disk space or memory.

### Option A: native install (no Docker)

1. Install PostgreSQL 16 from https://www.enterprisedb.com/downloads/postgres-postgresql-downloads (Windows) or
   with your package manager (macOS: Homebrew `postgresql@16` and `postgis`; Ubuntu: `postgresql-16-postgis-3`).
2. On Windows, at the end of the installer, run **Application Stack Builder**, choose your server, then
   *Spatial Extensions > PostGIS* and install it. Remember the `postgres` password you set; it stays on your computer.
3. Create the database and a user (in **SQL Shell (psql)** or `psql -U postgres`):

   ```sql
   CREATE USER neip WITH PASSWORD 'neip';
   CREATE DATABASE neip OWNER neip;
   CREATE DATABASE neip_test OWNER neip;
   \c neip
   CREATE EXTENSION IF NOT EXISTS postgis;
   \c neip_test
   CREATE EXTENSION IF NOT EXISTS postgis;
   ```

   The password `neip` is for a database that only exists on your own computer. Use something stronger if
   your machine accepts outside connections.

### Option B: Docker

If Docker Desktop is already installed and your computer can run it comfortably:

```bash
docker compose up -d
```

This starts PostGIS 16 on port 5432 with the user, password and database all named `neip`. Create the test
database once: `docker compose exec db createdb -U neip neip_test` and then
`docker compose exec db psql -U neip -d neip_test -c "CREATE EXTENSION IF NOT EXISTS postgis"`.

### Option C: cannot run a database locally

Use the shared development database (see [SHARED_DEV_DATABASE.md](SHARED_DEV_DATABASE.md)) for daily work.
Ask the technical lead for access. **Never point `TEST_DATABASE_URL` at it**: the integration tests wipe the
public schema of whatever database they are given.

## 3. Get the code and configure it

```bash
git clone https://github.com/PIPI-ENERGY/neip.git
cd neip
git checkout develop
npm install
npm run setup:local      # creates .env.local with new random secrets (it prints none of them)
npm run db:setup         # creates the tables and loads the synthetic demo data
npm run dev              # http://localhost:3000
```

Then open http://localhost:3000/admin once and create your own admin account. The setup password it asks
for is `ADMIN_PASSWORD` in your `.env.local`. It works only while no account exists.

`.env.local` holds three values:

| Name | Purpose |
|---|---|
| `DATABASE_URL` | Your database. The default points at the local `neip` database from section 2 |
| `ADMIN_PASSWORD` | One-time setup password for the first admin account |
| `SESSION_SECRET` | Signs the sign-in cookie. 32 or more random characters |

## 4. Run the checks before every pull request

```bash
npm run lint      # type-check
npm test          # unit tests; the database tests are skipped unless TEST_DATABASE_URL is set
npm run build     # production build
```

To include the database tests, point them at the throwaway `neip_test` database from section 2:

```bash
# macOS / Linux
TEST_DATABASE_URL=postgresql://neip:neip@localhost:5432/neip_test npm test
# Windows PowerShell
$env:TEST_DATABASE_URL="postgresql://neip:neip@localhost:5432/neip_test"; npm test
```

These tests **wipe the public schema** of that database. Use only a database you can lose.
CI runs the same tests on every pull request against a throwaway PostGIS database.

## 5. Everyday commands

| Command | What it does |
|---|---|
| `npm run dev` | Start the site with live reload |
| `npm run db:migrate` | Apply new files from `db/migrations` (safe to re-run) |
| `npm run db:seed` | Reload the synthetic demo dataset |
| `npm run db:setup` | Migrate and seed |
| `npm run lint`, `npm test`, `npm run build` | The checks above |

## 6. Troubleshooting

- **`extension "postgis" is not available`**: PostGIS is not installed for this PostgreSQL version. Repeat the
  Stack Builder step (Windows) or install the `postgis` package.
- **`password authentication failed`**: `DATABASE_URL` in `.env.local` does not match the user and password you created.
- **`SESSION_SECRET must be set`** in a production build: add a 32+ character value to `.env.local`.
- **Port 5432 already in use**: another PostgreSQL is running. Use it, or change the port in `DATABASE_URL`.
- **Out of disk space**: use option C, and ask the QA / DevOps developer for help.
- **`git push` is refused**: you cannot push to `main` or `develop`. Open a pull request from a `feature/*` branch.

The data in a fresh setup is synthetic. The site shows a "Demo data, not official statistics" banner until real,
verified data replaces it. Keep that banner and the per-row data status labels.
