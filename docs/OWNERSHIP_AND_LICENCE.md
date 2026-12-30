# Ownership and licence

## Goal

All NEIP code, documentation and infrastructure end up under PIPI's ownership and control. The project lead
holds administrative ownership of the GitHub organisation and the production infrastructure.

## Where things stand

| Item | Status |
|---|---|
| Source code and documentation location | Moving into `PIPI-ENERGY/neip`, owned by the PIPI GitHub organisation, by pull request |
| Author's written statement of contribution | Email to PIPI prepared for sending. A formal signed statement may follow if PIPI wants one |
| Project licence | **Not chosen.** `package.json` says `UNLICENSED` for now, which means no licence is granted to anyone |
| Other contributors | Each signs a short contributor statement before their first pull request is merged (template below) |
| Third-party dependencies | Keep their own licences. See [PROTOTYPE_REVIEW.md](PROTOTYPE_REVIEW.md) and `NOTICE.md` |
| Sponsor dataset | The synthetic sponsor dataset in `data/` belongs to its provider. PIPI should confirm the terms under which it may be kept in the repository |
| Original prototype repository | `KolaAdetola/neip-prototype` and its live demo stay as they are until PIPI says whether to archive them or point them to PIPI's site |

## Decisions PIPI needs to make

1. **Licence.** Options include keeping the code proprietary (all rights reserved by PIPI) or publishing it under
   an open-source licence such as Apache-2.0 or MIT. This depends on whether the repository will be public or
   private, and on PIPI's aims. Ask a lawyer if unsure. Once chosen, add a `LICENSE` file and update the
   `license` field in `package.json`.
2. **Repository visibility.** Public or private. See section 6 of the architecture report: GitHub Free limits some review controls on private repositories.
3. **Hippocratic License terms** for `react-leaflet`, or replace it. See finding 3 in the review.

## Contributor statement (template, for PIPI to have reviewed)

> I, [full name], confirm that the work I contribute to the NEIP repository belongs to me or that I am allowed to
> contribute it, that I contribute it to PIPI to be used under the licence PIPI chooses, and that it contains no
> code, data or secrets that I am not allowed to share. Signed [name], [date].

This template is plain-language and is not legal advice. PIPI should have the final wording reviewed before it is relied on.
