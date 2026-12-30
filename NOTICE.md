# Notice

NEIP (Nigeria Energy Intelligence Platform) is developed for PIPI. Ownership and licensing of the NEIP source
code are described in `docs/OWNERSHIP_AND_LICENCE.md`. No open-source licence has been chosen yet.

## Third-party software

NEIP depends on open-source packages that keep their own licences. A review on 29 December 2026 found, among production dependencies:

- Mostly MIT, ISC, Apache-2.0 and BSD licences.
- Leaflet (BSD-2-Clause) is used for maps. `react-leaflet` and `@react-leaflet/core` are under the Hippocratic License 2.1, which is not OSI-approved; PIPI is deciding whether to keep them.
- `@img/sharp-libvips` (LGPL-3.0-or-later), an optional image library used unmodified by Next.js.
- `jszip` is used under its MIT option.
- Fonts (Fraunces and Instrument Sans) are under the SIL Open Font License 1.1.
- Map tiles come from OpenStreetMap and require attribution to the OpenStreetMap contributors, which the site shows.

The full list can be produced with `npx license-checker-rseidelsohn --production`.
