# Tenant Registration Submission Recovery

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Contract | SUBSCRIPTION_ONBOARDING_LEASE_CONTRACT_FREEZE.md and SUBSCRIPTION_ONBOARDING_QUEUE_CONTRACT_FREEZE.md |

The routed registration wizard previously sent the operator away from its form after any write failure. When no request had been saved, the status page could only show the missing reference while the draft values had already been lost. The wizard now offers an explicit status check using the existing protected read for the submitted reference. It continues to clear password values when the write ends.

| Result of the status check | Operator workflow |
|---|---|
| Saved request | Open the tracker, preserving existing worklist filters for direct resume. A quote-backed registration opens the quote to continue or reconcile through its existing workflow. |
| Confirmed missing, new attempt | Reopen the current wizard at step one with non-password fields retained in memory. Review them and enter the password again. Any new submit uses the original reference and remains subject to the server rules. |
| Confirmed missing, previously saved request | Show the existing missing-reference state and worklist link. A resume route never becomes a create route. |
| Unavailable or invalid response | Keep the form closed and offer another status check. Only a confirmed 404 is treated as missing. |

This follows the UI12 wizard owner's manual submission behavior and UI22 error and retry states. No automatic submission, new storage, contract, permission, backend change or migration is involved. The operator guide and portal README describe the action. The status lookup runs only when explicitly requested and the existing saved tracker refreshes on entry. No deployed service latency was measured.

| Check | Result |
|---|---|
| Build | `npm run build:iis` passed with example HTTPS upstreams. |
| Scoped tests | `npm test -- --watch=false` filtered to registration queue, registration service, quote history and operator entry passed 33 tests. The draft-recovery regression failed before implementation at the absent status action. It now covers an uncertain POST, a failing status check, confirmed absence and same-reference manual retry with a re-entered password. The test also covers discovering a saved request after a rejected envelope. A separate case verifies that an existing resume which later returns 404 cannot become a new request. |
| Lint and source | ESLint passed on five changed Angular source and test files. The source and README were inspected directly because the standalone portal has no Git root. |

Owner runtime acceptance remains pending for interruption between browser, IIS, SubscriptionAPI, Security and ERP, including quote-backed recovery. No live service, browser, deployment, database mutation or Git mutation was used.

Suggested portal commit message if placed under version control `Recover unsaved company registration drafts after checking their status`.

Suggested documentation commit message `Record registration submission recovery and test evidence`.
