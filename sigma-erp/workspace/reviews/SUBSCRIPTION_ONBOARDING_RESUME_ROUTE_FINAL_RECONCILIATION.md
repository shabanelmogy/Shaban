# Tenant Registration Resume Route Reconciliation

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Contract | SUBSCRIPTION_ONBOARDING_QUEUE_CONTRACT_FREEZE.md |

The explicit resume route used the same 404 fallback as a new attempt. A missing resume reference therefore requested the plan list and could show a new registration form. An existing record with no direct recovery action could also open the form from a stale link. The resume route now displays the missing-reference state or links to the saved details unless the current protected response permits direct recovery. An active result still opens its tracker. A new attempt whose retained reference has not yet reached the server can still use the create form, and quote-backed setup keeps its existing route and separate authorization.

The resume link, active resume route, result and back link preserve worklist filters and page. A resume POST sends the same reference and saved company and administrator fields to the existing protected endpoint. The UI uses the existing UI12 stepper and UI22 status states. The operator guide and README describe the recovery actions in context. Direct eligibility comes from the server-owned recovery flags. No new reads or writes, endpoint, permission, mapper, entity or migration are needed. Missing resumes avoid the unnecessary plan list read.

| Check | Result |
|---|---|
| Build | `npm run build:iis` passed with example HTTPS upstreams. |
| Scoped tests | `npm test -- --watch=false` with registration queue, registration service, quote history and operator entry specifications passed 30 tests. The original missing and blocked route cases failed before the correction. Covered live, quote-backed and ineligible records, missing references, a new unsaved attempt, and a successful resume using the same reference with worklist navigation retained. |
| Lint and source | ESLint passed on the six changed Angular source and test files. The standalone portal files and README were inspected directly because the portal has no Git root. |

Browser, IIS and live service acceptance still need the authorized environment. Check a resume from a filtered worklist, a stale or missing resume link, and a request that completes while a prior link is open. No live hosts, Sigma database, migrations, deployments or Git mutations were used. No subagents were used.

Suggested portal commit message if placed under version control `Keep registration resume on the saved request and retain worklist filters`.

Suggested documentation commit message `Record onboarding resume route reconciliation`.
