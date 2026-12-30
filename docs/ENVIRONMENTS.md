# Environments, budget and access

PIPI's rules, as set out in the approved architecture (Version 1.2). If this page and the architecture report differ, the report wins.

## Budget rules

- Development and testing: **$20 per month maximum**, for the whole team.
- **No individual paid subscriptions** to Vercel, Neon or similar tools for NEIP.
- **No paid production subscription is activated** until PIPI has reviewed the real requirements and approved the spending in writing.
- Any paid item is bought on a PIPI account by the project lead, never by a developer and reimbursed later.

## Environments

| Environment | Where it runs | Database | Cost | Status |
|---|---|---|---|---|
| Local | Each developer's computer | Local PostgreSQL with PostGIS | $0 | In use. See [LOCAL_SETUP.md](LOCAL_SETUP.md) |
| Automated tests | GitHub Actions | Throwaway PostGIS container inside the job | $0 (GitHub Free) | In use. See `.github/workflows/ci.yml` |
| Shared development | One PIPI-owned free Neon project | One shared development database | $0 | See [SHARED_DEV_DATABASE.md](SHARED_DEV_DATABASE.md) |
| Shared development deployment | Only when needed for a demonstration or review | The shared development database | $0 to $20, only in months needed | Not created. Needs project lead approval |
| Staging | Not created | none | none | Decided after the spending gate |
| Production | Not created | none | none | **Not activated**. Preferred design: Vercel and Neon, subject to cost approval |

Monthly demonstrations can run from a developer's computer, so a hosted copy is not required for them.

## Spending gate for production

1. Measure real requirements: expected visitors, database size, data refresh rate, availability needed.
2. Re-check provider prices and terms on the day, including whether a free tier is allowed for an organisation's production site.
3. Submit a one-page spending request: item, monthly and annual cost, alternatives, date needed.
4. Project lead approves in writing, sets a spend alert and a monthly ceiling, and the decision is logged.
5. Activate on a PIPI account only. The project lead enters payment details.

## Access and security controls

- **Two-factor authentication** on every account that can reach NEIP: GitHub organisation, Vercel, Neon, domain and DNS, and owners' email.
- **Production credentials** are held only in provider settings and the PIPI password manager, separate per environment, readable only by the project lead and the named second owner. Rotated at launch, when someone with access leaves, and at least every six months.
- **Deployment permissions:** production deploys only from `main`, after an approved pull request and passing checks, with the project lead's approval. The technical lead may deploy to development and staging. Developers cannot change production settings.
- **Access revocation:** on the day someone leaves or changes role, remove them from GitHub, Vercel and Neon, revoke their tokens and rotate any secret they could see. The project lead reviews all access every quarter.
- **Backups and restore tests:** see section 7 of the architecture report. The first restore test is on development in February 2027.

## Do not change production configuration in a pull request

Vercel project settings, environment variables, regions, domains and Neon configuration are agreed first with the
project lead and made only by people who hold that access. The prototype's own Neon and Vercel configuration
files were deliberately **not** migrated (see [PROTOTYPE_REVIEW.md](PROTOTYPE_REVIEW.md)).
