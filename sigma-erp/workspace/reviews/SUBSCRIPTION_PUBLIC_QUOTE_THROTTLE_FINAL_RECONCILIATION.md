# Public Quote Intake Throttle Reconciliation

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Contract | SUBSCRIPTION_PUBLIC_QUOTE_THROTTLE_CONTRACT_FREEZE.md |

| Concern | Verified source outcome |
|---|---|
| Scope | An endpoint policy applies to POST api/subscription/quotes/submit. The ASP.NET Core middleware runs after route selection and rejects before model binding and persistence. Existing public reads and authenticated actions use their established routes. |
| Configuration | Fixed one-minute windows, 60 attempts per connection address per API instance by default. QuoteIntake:RequestsPerMinute overrides the count. Over-limit requests return HTTP 429, Retry-After and no-store. There is no request queue or automatic retry. |
| Transport boundary | The connection address comes from ASP.NET Core. The policy introduces no parsing of forwarding headers. Unidentified clients share one partition. Ingress topology determines whether multiple clients share a connection address and quota. |
| Angular and MVC | Angular shows the bilingual retry alert and keeps the current form. CustomerMVC reads the HTTP status before deserializing the response and renders Index with the same model values on 429. The status and no-store remain on the rendered response. |
| Domain and view shape | The existing public landing and feedback owner are reused. Quote validation, successful receipts, persistence, estimates and permissions remain controlled by the established implementations. No new fields, mapping, calculation, schema, report or query layer. |

The existing Security anonymous login limiter is the local reference for fixed windows. Microsoft's framework and proxy documentation establish endpoint order, retry metadata and the trusted forwarding boundary. [Rate limiting](https://learn.microsoft.com/en-us/aspnet/core/performance/rate-limit?view=aspnetcore-10.0) [Proxy configuration](https://learn.microsoft.com/en-us/aspnet/core/host-and-deploy/proxy-load-balancer?view=aspnetcore-10.0)

| Check | Result |
|---|---|
| Regression | Before implementation, the third tested request submitted again and Angular treated HTTP 429 as an unconfirmed result. |
| Scoped backend tests and build | dotnet test tests/SiGma.Platform.Tests/SiGma.Platform.Tests.csproj --artifacts-path ../.codex-build/portal-specs filtered to MvcQuoteIntakeTests, QuoteRequestServiceTests, QuoteWorkflowTests, PortalInputValidationTests, LegacySubscriptionServiceAccessTests and QuoteHistoryAuditTests passed 15. TestServer verified 429, Retry-After and that the rejected request added no row. The MVC fixture supplied an HTML 429 and verified the original values, no-store and one POST. |
| MVC build | dotnet build SiGma.CustomerMVC/SiGma.CustomerMVC.csproj --artifacts-path ../.codex-build/portal-mvc succeeded with zero warnings and errors. |
| Portal build and tests | npm run build succeeded without warnings. npm test -- --watch=false scoped to quote form, landing quote and public subscription service passed 8 tests. ESLint passed on changed files. |
| Source | Reviewed the backend diff, companion docs and the sibling portal directly. The portal has no Git root. All eight recipe packets passed drift check. |

The public form states the recovery action in both languages and the portal README documents the operational setting. In an authorized environment, verify the rendered error state and the actual reverse proxy's address and header handling. Production forwarding, shared ingress limits, live browser acceptance and deployment remain pending. No subagents, full suites, live data writes, migrations, commits or pushes were used.

Suggested backend commit message: `Throttle public quote submissions and preserve throttled MVC forms`.

Suggested portal message if placed under version control: `Show quote intake retry guidance without clearing the form`.

Suggested documentation commit message: `Record public quote throttling and deployment boundaries`.
