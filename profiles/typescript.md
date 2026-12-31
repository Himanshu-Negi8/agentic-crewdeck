# Stack profile: TypeScript / Node
Replaces the Go, Kubernetes operator and DynamoDB sections of your agent definition. Scope, reporting and Safety rules still apply.

## Commands
Use the scripts in package.json and the package manager the lockfile shows. Typical: build, lint, typecheck, test.

## Standards
- Keep `strict` type checking. No `any`, `@ts-ignore` or disabled lint rules to get a pass.
- Handle every rejected promise. Validate external input at the boundary.
- Timeouts and cancellation on network calls. No new dependency without the lead's approval.

## Tests and review
- Use the repo's test runner. Cover error paths, boundary input and concurrent calls.
- No real network or cloud calls; use fakes. Use fake timers, not sleeps.
- Review for unawaited promises, injection, XSS, secrets in client code and breaking API changes.
