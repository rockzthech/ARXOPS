# Roadmap

## Completed foundation

FastAPI, Next.js, Docker Compose, PostgreSQL, Redis, configuration validation, JSON logging, Alembic lineage, tests, and CI are established.

## Prerequisites for product work

Define tenancy, identity, authorization, audit, retention, observability, backup/recovery, and asynchronous processing requirements. Network-device and OLT functionality are explicitly out of scope until those decisions are approved.

## Delivery rule

Every future capability requires a documented API contract, database migration, automated tests, container support, and documentation updates.

The foundation validation gate includes installability of each independently built application container.

Validation findings are resolved before the baseline is promoted or pushed.

CI checks must be non-interactive so automated runners never depend on setup prompts.
