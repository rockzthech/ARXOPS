# Architecture

ARXOPS is a modular monorepo. Next.js provides the browser presentation layer, FastAPI owns HTTP contracts and application orchestration, PostgreSQL is the durable system of record, and Redis provides ephemeral cache and coordination. Services run as separate containers and communicate on the private Compose network.

Backend layers are deliberately separated: `app/api` is transport, `app/core` contains cross-cutting settings and logging, and `app/db` owns persistence connectivity. Future business modules must remain independent from FastAPI and SQLAlchemy adapters. The foundation implements no domain behavior.

The API exposes separate liveness and readiness checks. Configuration is injected through environment variables, logs are JSON on standard output, and CORS is an explicit allowlist.

Backend packaging explicitly publishes only the `app` namespace; Alembic scripts remain deployment artifacts rather than importable application packages.

Backend tests bootstrap only required connection-string settings before application import; they do not connect to external services unless a readiness integration test is explicitly invoked.

The frontend uses the Next.js Core Web Vitals ESLint policy as its non-interactive CI quality baseline.
