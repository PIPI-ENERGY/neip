# NEIP: Nigeria Energy Intelligence Platform

PIPI's national energy data, research, analytics and policy intelligence platform, for the public, policymakers and researchers.

> **Status:** early development. All data currently in the platform is **synthetic demo data, not official statistics**.
> The site shows a banner and per-row status labels for this until verified data replaces it.
> Target: public MVP launch in June 2027.

## What is here

A Next.js (App Router, TypeScript) application with a PostgreSQL/PostGIS database:

- Public dashboard, state profiles, comparison and map pages, and a read-only JSON API with OpenAPI docs and CSV export.
- An admin area with per-user accounts (admin and editor roles) to upload, validate, review, publish and revoke datasets, with an audit log.
- A schema that keeps provenance for every dataset: source, method, geographic level, confidence, file hash and status.

| Layer | Choice |
|---|---|
| App | Next.js 16, React 19, TypeScript, Tailwind CSS 4 |
| Data | PostgreSQL with PostGIS |
| Maps and charts | Leaflet with OpenStreetMap tiles, Recharts |
| Tests | Vitest; database tests run against a throwaway PostGIS database |
| CI | GitHub Actions: type-check, tests, build and secret scan on every pull request |

## Get started

```bash
git clone https://github.com/PIPI-ENERGY/neip.git
cd neip
git checkout develop
npm install
npm run setup:local   # creates .env.local with new random secrets
npm run db:setup      # needs a local PostgreSQL with PostGIS: see docs/LOCAL_SETUP.md
npm run dev           # http://localhost:3000
```

Full instructions, including database options and troubleshooting: [docs/LOCAL_SETUP.md](docs/LOCAL_SETUP.md).

## How we work

| Branch | Purpose |
|---|---|
| `main` | Approved release code. Always deployable. |
| `develop` | Integration branch. |
| `feature/<role>-<topic>` | One developer task. Opened as a pull request into `develop`. |

Nobody pushes directly to `main` or `develop`. Every pull request needs passing checks and a review.
See [CONTRIBUTING.md](CONTRIBUTING.md).

## Documents

| Document | Contents |
|---|---|
| [docs/LOCAL_SETUP.md](docs/LOCAL_SETUP.md) | Local development setup |
| [docs/SHARED_DEV_DATABASE.md](docs/SHARED_DEV_DATABASE.md) | The one shared development database |
| [docs/ENVIRONMENTS.md](docs/ENVIRONMENTS.md) | Budget rules, environments, access and deployment controls |
| [docs/PROTOTYPE_REVIEW.md](docs/PROTOTYPE_REVIEW.md) | Review of the original prototype |
| [docs/OWNERSHIP_AND_LICENCE.md](docs/OWNERSHIP_AND_LICENCE.md) | Ownership, licence and contributor statements |
| [docs/BRANCH_PROTECTION.md](docs/BRANCH_PROTECTION.md) | GitHub settings for a repository admin |
| [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md), [docs/API.md](docs/API.md) | Prototype architecture and API (being updated) |
| [docs/PROTOTYPE_README.md](docs/PROTOTYPE_README.md), [docs/PLAN.md](docs/PLAN.md), [docs/DEPLOYMENT.md](docs/DEPLOYMENT.md) | Original prototype notes, kept for reference |

## Security

Never commit `.env*` files, passwords, tokens or connection strings. To report a security problem, tell the technical lead directly rather than opening a public issue.
