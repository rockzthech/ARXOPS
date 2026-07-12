# API

OpenAPI documentation is available at `/docs` and the machine-readable contract at `/openapi.json`. Future APIs will use versioned prefixes such as `/api/v1`, explicit schemas, documented errors, and compatibility-aware deprecation.

| Method | Path | Purpose |
| --- | --- | --- |
| GET | `/health/live` | Confirms the API process accepts requests. |
| GET | `/health/ready` | Confirms PostgreSQL and Redis are reachable; returns 503 on dependency failure. |

These operational endpoints contain no customer or network data and require no authentication in the foundation stage.

API test execution is part of the backend validation gate.

The liveness endpoint is covered without requiring database or Redis connectivity; readiness is reserved for dependency-backed integration validation.

API documentation builds do not require interactive frontend tooling setup.
