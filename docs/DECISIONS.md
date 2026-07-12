# Architecture Decisions

## ADR-001: Modular monorepo

**Accepted 2026-07-12.** Frontend, backend, contracts, deployment definitions, and documentation share one repository for coordinated change while retaining independently buildable containers.

## ADR-002: FastAPI and async SQLAlchemy

**Accepted 2026-07-12.** FastAPI supplies typed OpenAPI contracts; SQLAlchemy 2 with asyncpg provides mature PostgreSQL integration behind an infrastructure boundary.

## ADR-003: PostgreSQL source of record, Redis auxiliary

**Accepted 2026-07-12.** Durable transactional data belongs in PostgreSQL. Redis is only for reconstructible cache and coordination state.

## ADR-004: No product functions in the foundation

**Accepted 2026-07-12.** Authentication and network-device functions are deferred until governance and product requirements exist.

## ADR-005: Explicit backend package discovery

**Accepted 2026-07-12.** Only the `app` namespace is distributed as Python application code. Alembic remains an operational migration artifact, preventing accidental package discovery and ensuring container builds are reproducible.

## ADR-006: Isolated configuration for unit tests

**Accepted 2026-07-12.** Tests provide only valid connection-string configuration before importing the application. This preserves production startup validation while allowing transport-level tests to remain independent of infrastructure availability.

## ADR-007: Non-interactive frontend linting

**Accepted 2026-07-12.** The frontend commits a Core Web Vitals ESLint configuration so local and CI lint runs share deterministic, non-interactive behavior.
