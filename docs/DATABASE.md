# Database

PostgreSQL 16 is ARXOPS's authoritative relational store. SQLAlchemy 2 provides asynchronous application access and Alembic controls schema history. Redis 7 is auxiliary infrastructure and must never be the sole holder of durable business data.

No business tables exist in this foundation. The initial Alembic revision establishes a migration boundary before domain schemas are introduced. Connection strings are runtime configuration. Production backups, encryption, point-in-time recovery, and retention policies must be defined before operational data is stored.

Alembic scripts ship alongside the backend container but are not part of the application Python distribution.

Unit tests use non-routable local connection strings solely to validate configuration and transport behavior; no test records are written without an explicit integration environment.

Database validation remains independent from frontend lint configuration.
