# Stack profile: other
Use when no other profile fits. Replaces the Go, Kubernetes operator and DynamoDB sections of your agent definition. Scope, reporting and Safety rules still apply.

## Commands
Find build, lint and test commands in the README, Makefile and CI config. If there are none, tell the lead. Never invent a passing check.

## Standards
- Follow the repo's existing patterns. Smallest change that meets the criteria.
- Handle errors, set timeouts on external calls, validate external input.
- No new dependency without the lead's approval.

## Tests and review
- Cover error paths and boundary input with the repo's test tooling.
- Review for correctness, concurrency, security and compatibility.
