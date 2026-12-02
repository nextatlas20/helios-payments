# Migration note - statement-renderer

- Owner: priya-nair
- Target SDK: 5.2.1

## Rollback plan

Redeploy the previous image tag; the service keeps its own data store, so no
schema rollback is required.

## Verification

- Contract tests replayed against the 5.x client
- One hour of shadow traffic compared against the 4.x baseline
