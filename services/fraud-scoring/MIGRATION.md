# Migration note - fraud-scoring

- Owner: dana-okafor
- Target SDK: 5.2.0

## Rollback plan

Redeploy the previous image tag; the service keeps its own data store, so no
schema rollback is required.

## Verification

- Contract tests replayed against the 5.x client
- One hour of shadow traffic compared against the 4.x baseline
