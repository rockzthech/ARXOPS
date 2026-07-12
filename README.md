# ARXOPS

ARXOPS is an AI-powered ISP Operations Platform. This repository currently provides its production-oriented engineering foundation: service boundaries, configuration, observability-ready logging, persistence infrastructure, delivery automation, and quality gates. Product capabilities are intentionally not implemented yet.

## Repository layout

| Path | Purpose |
| --- | --- |
| `apps/backend` | FastAPI service, SQLAlchemy/Alembic infrastructure, and backend tests |
| `apps/frontend` | Next.js operational web application |
| `docs` | Architecture, interface, database, decisions, roadmap, work queue, and release history |
| `.github/workflows` | Continuous integration checks |

## Run locally

1. Copy `.env.example` to `.env` and set a strong `POSTGRES_PASSWORD`.
2. Run `make up` (GNU Make) or `docker compose up --build -d`.
3. Apply the migration baseline with `make migrate`.
4. Open `http://localhost:3000`; API docs are at `http://localhost:8000/docs`.

The platform starts PostgreSQL, Redis, the backend, and the frontend. Docker named volumes retain local database and Redis data across restarts.

## Quality checks

Run `make lint`, `make format-check`, and `make test` before submitting a change. CI also executes backend linting, backend tests, frontend linting, frontend tests, and a production frontend build.

## Configuration

All settings are supplied through environment variables. `.env.example` documents local development values; never commit a real `.env`. The backend validates its environment at startup and emits structured JSON logs to standard output.

## Documentation

See [architecture](docs/ARCHITECTURE.md), [database](docs/DATABASE.md), [API](docs/API.md), and [roadmap](docs/ROADMAP.md) for the current platform contract.

## License

Licensed under the [MIT License](LICENSE).
