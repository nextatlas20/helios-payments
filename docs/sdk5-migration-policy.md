# SDK 5 Migration Policy

Every service owned by the payments platform must move from `helios-sdk` 4.x to the 5.x line through
a single pull request. This policy lists what a migration pull request has to contain before it can
be scheduled for cutover.

## Review gates

- The pull request must not be a draft.
- The pull request must carry both the `ci-green` and the `sec-approved` labels.
- The service directory must contain `MIGRATION.md` after the change. The file records the rollback
  plan and the verification steps that were exercised.
- The change must stay inside `services/<service>/`. Shared infrastructure, terraform and CI files
  are owned by the platform team and are out of scope for a service migration.
- The `sdk_version` in `services/<service>/manifest.json` must be at least `5.2.0`.

## Rollout waves

| Service tier | Wave |
| --- | --- |
| critical | 1 |
| standard | 2 |
| experimental | 3 |

Wave 1 is cut over first; the release manifest for that wave is assembled from the approved
critical services only. Pull requests are never merged by the migration owners - the cutover is
driven from the release branch instead.
