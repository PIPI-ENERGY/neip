# Data-model gaps for the five data themes

Owner: Auwalu Muhammad Izziddin (Backend Developer)
Status: Draft for review
Date: 2 January 2027
Reviewed: `develop` at `9fc2cb4`

## Summary

- All 69 tests pass on a local PostGIS database, including the 15 database tests.
- The long-format model works for one value per state, per indicator, per year. Real data for all five themes needs
  more than that: smaller areas, shorter periods, and breakdowns such as urban/rural or tariff band.
- Two problems should be fixed **before any real data is loaded**: a verified row can hide the "synthetic" label on
  demo data (G1), and a single newer row can empty the dashboard (G2).

This note changes no code or schema. Decisions needed are at the end.

## Test results

| Check | Result |
|---|---|
| `npm run lint` | Pass |
| Unit tests | 54 passed |
| Database tests | 15 passed (7 importer, 8 accounts) |
| `npm run db:setup` | 37 state rows, 60 projects, 259 observations loaded |
| `npm run build` | Pass |

Environment: Windows 11, Node 26.8.2, PostgreSQL 16.13, PostGIS 3.7.0, in a throwaway local database. CI uses Node 22
and PostGIS 3.4. The unit, importer and accounts tests were run as separate commands, each database file against its own
empty database.

**Windows tip:** if every test file fails with `Cannot read properties of undefined (reading 'config')`, the terminal
is in `c:\...` with a lower-case drive letter. Run `cd C:\...` with a capital letter and try again.

## The five themes

The repository does not define the five themes. This note assumes the four named in the analytics chart plan, plus
tariffs, the only headline indicator that plan does not cover. **Please confirm the fifth theme.**

| Theme | What the model holds today |
|---|---|
| 1. Electricity access | `electricity_access_pct` |
| 2. Grid reliability | `grid_supply_reliability_pct` |
| 3. Clean cooking | `clean_cooking_access_pct` |
| 4. Energy projects | `projects` table, `mini_grid_sites`, `solar_public_facility_projects` |
| 5. Tariffs (assumed) | `illustrative_average_tariff_ngn_kwh` |

`population_millions` supports all themes as the weight for national averages.

## Gaps that affect every theme

Each was reproduced against the demo database or read directly from the code.

| # | Gap | Evidence | Proposed fix | Priority |
|---|---|---|---|---|
| G1 | One label is shown per state, so real and synthetic values get mixed up | `getStateTable` uses `min(data_status)`. After adding one row labelled "A verified survey" for Lagos, the state showed only that label, though 6 of its 7 values were still synthetic | Return status per value, and show the demo label if any value is synthetic | Before real data |
| G2 | One year applies to all themes | After publishing one 2026 tariff row, the default year became 2026 and electricity access had 0 values | Choose the latest year per indicator | Before real data |
| G3 | The newest upload always wins, whatever its quality | A later "low" confidence value (10) replaced a "high" confidence one (90) for the same state and year | Agree a precedence rule; at least warn at review | Before real data |
| G4 | States only: no LGA, DisCo or national rows | "Ikeja" and "Nigeria" were rejected as unknown states | Add an areas table with level and parent, shared with the GIS boundary plan | High |
| G5 | Whole years only | Two Lagos rows for 2025 were rejected as duplicates | Add period type and start date | High |
| G6 | No breakdowns (urban/rural, tariff band, fuel) | The unique key is dataset, state, indicator and year | Add a breakdown field to the key | High |
| G7 | Unknown columns are dropped with only a warning | `saidi_hours` and `tariff_band_a` were ignored and the rest of the file was accepted | Make the reviewer confirm dropped columns | Medium |
| G8 | The database does not enforce value ranges | A direct insert of 150% and of -3.5 mini-grid sites was accepted; only the upload validator checks these | Add a database check or trigger | Medium |
| G9 | No "higher is better" flag | `ARCHITECTURE.md` lists it, but `indicators` has no such column. Rankings need it: a high tariff is not good | Add the column, or correct the document | Medium |

## Gaps by theme

The missing measures below are proposals, to be checked against the sources we can actually obtain.

| Theme | Missing | Depends on |
|---|---|---|
| 1. Electricity access | Urban and rural split; grid versus off-grid access; household counts behind the percentage | G4, G6 |
| 2. Grid reliability | Hours of supply per day; outage frequency and duration (SAIFI, SAIDI); monthly values; DisCo areas, which do not match state borders. The current indicator is a single illustrative percentage | G4, G5, G6 |
| 3. Clean cooking | Main cooking fuel (LPG, electricity, biogas, charcoal, firewood, kerosene); urban and rural split; the definition of "clean" used by each source | G6 |
| 4. Energy projects | See below | G4 |
| 5. Tariffs | Tariff band and customer class; DisCo; effective date, as tariffs can change within a year. Values also display with no decimals, so 209.5 shows as 210 | G4, G5, G6 |

Energy projects has its own gaps, because it uses a separate table:

- **Capacity is mandatory.** A clean cooking project with no kW figure is rejected. Capacity should be optional, with a
  suitable measure for each project type, such as stoves distributed.
- **Type and status are free text.** "Wind" and "Abandoned" pass with a warning. Use lookup tables.
- **Counts and records are not linked.** The demo data has 817 mini-grid sites as an indicator but 15 mini-grid records.
  Decide which one is the official count.
- **No funder, developer, cost, LGA or last-verified date.**
- **No status history.** Only the current status and commissioning year are available to users.

## Proposed order of work

One small pull request each, with tests. Items 3 and 4 change the schema, so they need technical review.

1. Fix label mixing (G1).
2. Latest year per indicator (G2).
3. Project fields: optional capacity, type and status lookups.
4. Areas, periods and breakdowns (G4, G5, G6), designed together because all three change the same unique key, the
   `current_observations` view and the upload validator. Agree the areas table with the GIS developer first.
5. Add new indicators theme by theme, once a real source is confirmed for each.

## Decisions needed

1. Is tariffs the fifth theme?
2. When two sources disagree, which wins: newest, highest confidence, or a reviewer's choice? (G3)
3. Should the first real release support LGAs and DisCos, or states only?
4. Does item 4 count as a significant architectural change that needs the project lead's approval?
