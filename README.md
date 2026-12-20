# helios-payments

Monorepo for the payments platform services.

Each service keeps its metadata in `services/<service>/manifest.json`.
Release manifests are assembled under `release/` from approved migrations.

## Local development

Run `make test` before opening a pull request. The platform
team owns the CI configuration.
