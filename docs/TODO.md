# Work Queue

Before product work: define tenancy and authorization policy; establish audit-event, retention, backup, recovery, and monitoring standards; choose background-job semantics; and ratify API versioning/error conventions.

Foundation maintenance: keep dependencies patched, review container/runtime versions quarterly, and add integration coverage for every infrastructure adapter.

Validation must use isolated environments rather than machine-wide Python package locations.

Keep generated Python build artifacts excluded from source analysis and version control.

Keep all automated validation commands non-interactive.
