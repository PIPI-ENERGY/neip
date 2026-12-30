# Prototype review

| | |
|---|---|
| Date | 29 December 2026 |
| Reviewed | The NEIP prototype, github.com/KolaAdetola/neip-prototype, commit `9826f5c` (all 107 tracked files) |
| Reviewer | Prepared for review and sign-off by Kolawole Adetola, Technical Lead / Architect. Analysis assisted by Claude |
| Scope | Source code, dependencies, security and technical quality, and licences, as required before migration into PIPI-ENERGY/neip |

This is a technical assessment, not legal advice, and not a penetration test.

## Result

**Suitable for migration, with conditions.** The conditions are listed at the end.

## What was checked and what was found

| Area | Method | Result |
|---|---|---|
| Type-check | `npm run lint` (tsc, no emit) | Pass, no errors |
| Tests | `npm test` | 54 unit tests pass. With a throwaway PostgreSQL 16 and PostGIS database, all 69 tests pass, including the 15 database tests (uploads, importer, accounts). CI runs the same on every pull request. |
| Clean install and build | `npm ci`, then `npm run build` on the migrated tree | Pass |
| Secrets | Pattern search of all tracked files; check that env files are not tracked | None found. Only `.env.example` is tracked, with placeholders. |
| Dependencies | `npm audit --omit=dev` | 3 findings (2 high, 1 moderate), all through the `exceljs` spreadsheet library: `unzipper` (zip path validation) and `uuid` (buffer bounds). The tool's only fix is a downgrade, which is not a real fix. |
| Licences | `license-checker-rseidelsohn`, production dependencies | Mostly MIT, ISC, Apache-2.0 and BSD. Exceptions listed below. |
| Authentication | Code reading | Per-user accounts; scrypt password hashes; HTTP-only, SameSite=Strict signed session cookie (8 hours) carrying a session version, so disabling an account, changing its role or resetting its password ends its sessions at once; `admin` and `editor` roles; the setup password only works while no account exists, and the first-admin creation is protected against two simultaneous setups; same-origin check on state-changing requests; login throttling. |
| Headers | Code reading of `next.config.ts` | `X-Content-Type-Options`, `X-Frame-Options: DENY`, `Referrer-Policy`, `Permissions-Policy`, no `X-Powered-By`. |
| Uploads | Code reading | Admin-only, 5 MB cap, type checks, in-memory parsing (nothing is extracted to disk), staged then reviewed before publishing, with an audit log. |
| Database | Code reading | Parameterised queries; versioned migrations; schema supports provenance and revoking a dataset. |

## Findings and required follow-up

| # | Finding | Severity | Follow-up | When |
|---|---|---|---|---|
| 1 | `exceljs` advisories (zip path validation, buffer bounds). Practical exposure looks low: uploads are admin-only, capped at 5 MB, and read in memory. This is a reading of the code, not a tested exploit. | Medium | Replace or update the library, or restrict uploads to `.csv` plus a safer `.xlsx` reader, before production. Keep the upload limits and sign-in requirement. | Before launch |
| 2 | The project has no licence and no stated owner. | Medium | PIPI chooses a licence and records the contribution. See [OWNERSHIP_AND_LICENCE.md](OWNERSHIP_AND_LICENCE.md). | January 2027 |
| 3 | `react-leaflet` and `@react-leaflet/core` use the Hippocratic License 2.1, an ethical-source licence that is not OSI-approved open source. It is used in one file, `src/components/NigeriaMap.tsx`. Leaflet itself is BSD-2-Clause. | Medium | PIPI accepts the terms after reading them, or the wrapper is replaced by Leaflet used directly. | January 2027 |
| 4 | No two-factor authentication for admin accounts. | Medium | Add before real data is published. | Before launch |
| 5 | Login throttling is in memory, so it resets on a cold start and is per server instance. | Low | Move to a shared store or an edge rate limit. | Before launch |
| 6 | No Content-Security-Policy header and no explicit HSTS header. | Low | Add both, test, and include in the security review. | Before launch |
| 7 | No two-person publication: one editor can publish a dataset. | Low now, higher with real data | Add an approval step before real data is loaded. | Before real data |
| 8 | Development defaults (`dev-only` session secret and a demo setup password) apply when `NODE_ENV` is not `production`. Production refuses to start without a real secret. | Info | Keep as is; never run `next dev` on a public server. | Ongoing |
| 9 | Licence notes: `@img/sharp-libvips` is LGPL-3.0-or-later (optional, used unmodified by Next.js); `jszip` is dual MIT or GPL (the MIT option applies); `buffers@0.1.1` has no declared licence (it comes in through `exceljs` and goes away if that library is replaced); `caniuse-lite` is CC-BY-4.0; fonts are OFL-1.1. | Info | Record in `NOTICE.md`. | January 2027 |

## Deliberately not migrated

| File | Why |
|---|---|
| `neon.ts` | A Neon project configuration seeded from the author's own production project. PIPI sets its own Neon configuration after the access and deployment arrangements are agreed. Its two packages (`@neon/config`, `@neon/env`) were also dropped, as nothing else uses them. |
| `vercel.json` | A Vercel deployment setting (region). Deployment configuration is decided with the project lead, not inherited. |
| `.env.local`, `node_modules`, `.next`, `.vercel`, `.neon` | Local or machine-specific files. They were never tracked, and were never read in this review. |

## Not covered

No penetration test, load test, accessibility audit or review of the sponsor dataset's licence terms. Those are in the plan for later months.

## Conditions for the migration to be complete

1. PIPI chooses a project licence, and the author's contribution is recorded (finding 2).
2. PIPI decides on `react-leaflet` (finding 3).
3. A dated plan exists for replacing the spreadsheet library (finding 1).
4. No environment files or secrets were migrated. This was checked.
