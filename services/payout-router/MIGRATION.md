# Migration note - payout-router

- Owner: samir-haddad
- Target SDK: 5.1.9

## Rollback plan

Redeploy the previous image tag; the service keeps its own data store, so no
schema rollback is required.

## Verification

- Contract tests replayed against the 5.x client
- One hour of shadow traffic compared against the 4.x baseline
