# Plan: state and LGA boundaries on the map

Owner: Eric (GIS/Mapping Developer)
Status: Draft for review
Date: 2 January 2027

## Goal

Show Nigeria's states and Local Government Areas (LGAs) on the NEIP map and link each area to NEIP data.

## Scope

- In: 36 states plus the FCT (37 areas) and 774 LGAs.
- Out for now, to confirm with the technical lead: wards, senatorial districts, editing boundaries in the app.

## Data source

| Option | Notes |
| --- | --- |
| OCHA COD-AB Nigeria (HDX, `cod-ab-nga`) | Preferred. Has states and LGAs with p-codes. Source agencies include OSGOF. Reviewed October 2024, but the boundaries themselves are older. |
| geoBoundaries (Nigeria ADM1, ADM2) | Fallback. |
| GRID3 Nigeria | Alternative to compare. |

To confirm before use: licence and required attribution, download date, and feature counts.

## Approach

1. **Inspect.** Check counts, names, geometry validity and coordinate system (target EPSG:4326).
2. **Store.** Load into PostGIS through a migration in `db/migrations`, keeping p-code, name, level, parent state, source, version and geometry.
3. **Join.** Match NEIP data on p-code rather than name. List any names that do not match.
4. **Serve.** Add a read-only endpoint that returns simplified GeoJSON: all states, or the LGAs of one state.
5. **Display.** Show states first. Load a state's LGAs when it is selected. Include attribution and keep the demo data banner.

## Tests

- 37 state-level areas and 774 LGAs are loaded.
- Every geometry is valid and every LGA has a parent state.
- The endpoint rejects an unknown state code.
- The map is usable on a phone-sized screen.

## Delivery order (one small pull request each)

1. This plan.
2. Schema and loading script (needs technical lead approval: `db/`, `scripts/`).
3. Boundary endpoint.
4. Map layer.

## Open questions

- Which map library and geography tables does the repo already use?
- Is COD-AB acceptable to PIPI as the reference source, including its licence?
- Should boundary files be committed, or downloaded by a script?
