# Branch protection settings (for a repository admin to apply)

These are GitHub settings, not files, so they must be applied by someone with
admin rights on `PIPI-ENERGY/neip`. Apply them only after the team agrees the
workflow, and after the first CI run has succeeded once (so the check names exist).

## Public or private repository

On GitHub Free, protected branches and required reviews are available on public repositories but are paid features on
private ones. PIPI decides which to use (see docs/OWNERSHIP_AND_LICENCE.md). If the repository is private on the free plan,
the rules below cannot be enforced by GitHub, so the team follows them by agreement and CI still runs on every pull request.

## `main` (Settings > Branches > Add rule)
- Require a pull request before merging
  - Required approvals: 1 (raise to 2 once real data is published)
  - Dismiss stale approvals when new commits are pushed
  - Require review from Code Owners
- Require status checks to pass: `Type-check, test, build` and `Secret scan`
  - Require branches to be up to date before merging
- Require conversation resolution before merging
- Do not allow force pushes; do not allow deletions
- Include administrators: off at first so the owner cannot be locked out; turn on later

## `develop`
- Require a pull request before merging, 1 approval
- Require the same two status checks
- No force pushes, no deletions

## Repository settings
- Pull requests: allow squash merging only; automatically delete head branches
- Actions: workflows read-only by default
- Security: enable secret scanning and push protection, and Dependabot alerts

## Deployment (not decided yet, do not change)
Vercel production branch, environment variables and Neon access are to be agreed
first. Until then these files make no deployment changes.
