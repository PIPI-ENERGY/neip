# Shared development database

One shared PostgreSQL/PostGIS database lets the team test integration (for example, one developer's upload
flow against another's API) without each person running everything. It is for **development only**.

## Rules

- **One** shared database, on a **free** Neon project owned by PIPI. No individual developer creates or pays for their own.
- **Synthetic or approved test data only.** Never real, unpublished or sensitive data.
- **Separate from production.** It is never used as, or pointed at by, a production site. Production hosting is
  not activated; see [ENVIRONMENTS.md](ENVIRONMENTS.md).
- The connection string is a secret. It lives in the PIPI password manager and in each developer's
  `.env.local`. Never in the repository, chat, email, screenshots or CI logs.
- **Never use it as `TEST_DATABASE_URL`.** Integration tests wipe the public schema.
- Daily work uses the local database ([LOCAL_SETUP.md](LOCAL_SETUP.md)). Use the shared one for integration checks.
- Nobody upgrades it to a paid plan. If the free limits get in the way, tell the technical lead; any spending
  goes through the approval gate in [ENVIRONMENTS.md](ENVIRONMENTS.md).

## One-time creation (by the project lead, or the technical lead with the project lead's approval)

This needs a PIPI-owned Neon account, with two-factor authentication on, so it is done by the account owner.

1. In the PIPI Neon account, create a project named `neip-dev`. Choose the region closest to the team and use the
   free plan. Do not add a payment method.
2. In the SQL editor, run `CREATE EXTENSION IF NOT EXISTS postgis;`
3. Copy the **pooled** connection string (the host contains `-pooler`) into the PIPI password manager.
4. From a computer with the repository checked out, load the schema and synthetic data once, without writing the
   string into any file:

   ```bash
   # macOS / Linux (then close the terminal)
   read -s -p "Connection string: " DATABASE_URL; export DATABASE_URL; npm run db:setup
   # Windows PowerShell
   $env:DATABASE_URL = Read-Host "Connection string"; npm run db:setup
   ```
5. Share it with the technical lead and the QA / DevOps developer through the password manager. Others ask for
   it only when they need it.
6. Record the date and who holds access in the monthly report.

## Using it

Set `DATABASE_URL` in your own `.env.local` to the shared string when you need it, then `npm run dev`.
Switch back to the local string afterwards so you do not change shared data by accident.

## What to expect on the free plan

- The database sleeps when idle, so the first request after a quiet period is slow.
- The free plan has monthly usage limits. If they are used up, the database pauses until the next month.
  Check the current limits on Neon's pricing page, as they change.
- Free plans may not include backups you can rely on. That is acceptable here because the data is synthetic and
  the database can be rebuilt.

## Rebuilding it

If it is broken or cluttered, rebuild it from the repository. Tell the team first, because it removes everyone's test data:

```sql
DROP SCHEMA public CASCADE;
CREATE SCHEMA public;
CREATE EXTENSION IF NOT EXISTS postgis;
```

Then run `npm run db:setup` as in step 4 above.

## Leavers and rotation

When someone with the string leaves the team, reset the database role's password in Neon and update the password
manager the same day. The quarterly access review in [ENVIRONMENTS.md](ENVIRONMENTS.md) covers this.
