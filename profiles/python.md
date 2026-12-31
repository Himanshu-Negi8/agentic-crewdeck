# Stack profile: Python
Replaces the Go, Kubernetes operator and DynamoDB sections of your agent definition. Scope, reporting and Safety rules still apply.

## Commands
Use what the repo declares (Makefile, pyproject.toml, tox.ini, CI config). Typical: `pytest`, `ruff check`, `ruff format --check`, `mypy`.

## Standards
- Follow the repo's Python version, package manager and layout. No new dependency without the lead's approval.
- Type hints on new public functions. No bare `except`; never swallow errors.
- No mutable default arguments or import-time side effects.
- Timeouts on every network call. Parameterised queries only.

## Tests and review
- Cover error paths, boundary input, retries and repeated calls.
- No real network or cloud calls; use fakes. No sleeps for synchronisation.
- Review for blocking calls in async code, resource leaks, unsafe deserialisation and injection.
