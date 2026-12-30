# Contributing to NEIP

## Getting set up

Follow [docs/LOCAL_SETUP.md](docs/LOCAL_SETUP.md). Develop on your own computer against a local database. Budget, environments and
access rules are in [docs/ENVIRONMENTS.md](docs/ENVIRONMENTS.md). Do not create your own paid Vercel or Neon subscription.

## Branches

| Branch | Purpose | Who merges |
|---|---|---|
| `main` | Always deployable. Production deploys from here once agreed. | Technical lead, via approved pull request only |
| `develop` | Integration branch where finished work meets before release. | Reviewer for the package, via pull request |
| `feature/<role>-<topic>` | One piece of work, for example `feature/gis-boundary-polygons` | Author opens a PR into `develop` |
| `fix/<topic>` | Bug fix | PR into `develop` |
| `hotfix/<topic>` | Urgent production fix | PR into `main`, then merged back into `develop` |
| `docs/<topic>` | Documentation only | PR into `develop` |

Rules:
- Nobody pushes directly to `main` or `develop`.
- Branch from `develop`, keep branches short-lived (days, not weeks) and PRs small.
- Use lower-case, hyphenated branch names.

## Pull-request flow

1. Update your local `develop` and create a branch from it.
2. Commit in small steps with clear messages (`area: what changed`).
3. Push and open a PR into `develop`. Fill in the template.
4. Run `npm run lint`, `npm test` and `npm run build` locally first. CI must pass: type-check, tests (including the
   PostGIS database tests), build and secret scan.
5. At least one approval is needed. The author never approves their own PR.
   Changes to `db/`, `scripts/`, `.github/` or auth code need the technical lead.
6. Squash-merge into `develop`; the branch is deleted automatically.
7. Release: the technical lead opens a PR from `develop` into `main`.

## Secrets and production

- Never commit `.env*` files, passwords, tokens or connection strings.
- Secrets live only in your own `.env.local` (never committed), the provider settings and the PIPI password manager.
- Do not change production deployment settings in a PR. Those changes are agreed
  with the technical lead first and made by the people who hold access.

## Definition of done

Code merged, tests passing, docs updated, and checked on a phone-sized screen.

## Tests and data rules

- Any change to upload validation rules, authentication or the database schema ships with tests.
- Keep the "Demo data, not official statistics" banner and per-row data status labels while data is synthetic.
- Never point `TEST_DATABASE_URL` at a database you cannot lose: the integration tests wipe its public schema.
