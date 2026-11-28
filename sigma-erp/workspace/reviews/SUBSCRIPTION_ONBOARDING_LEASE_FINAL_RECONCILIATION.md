# Subscription Onboarding Lease Reconciliation

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Contract | SUBSCRIPTION_ONBOARDING_LEASE_CONTRACT_FREEZE.md |

| Concern | Source and verification |
|---|---|
| Registration ownership | TenantRegistrationService renews the two-minute reservation at each verified provisioning step. The identity and ERP checkpoint writes also extend it. Subsequent updates require the exact current lease and a strictly later expiry. Queue and detail reads treat the deadline itself as expired. The final registration, tenant and subscription transition remains transactional. |
| Link validation and recovery | SubscriptionAPI checks Security's subscription, administrator, ERP user and code against the original registration before activation. An expired attempt loses authority to move to the next step. Recovery uses the saved registration reference and retains the same company, subscription and first activation date. |
| Consumer budgets | The Angular POST and the MVC POST allow three minutes. MVC keeps its configured timeout for reads. Angular continues waiting after 70 seconds in the transport test. The portal and SubscriptionAPI READMEs document the common eligibility rule, ingress configuration and how to check the original reference after an interruption. |
| Data and performance | Renewal adds two conditional updates to the successful path, after the identity link and after Security activation. Two other renewals piggyback on existing checkpoints. The HTTP calls run outside the final database transaction. There are no schema, mapping, pricing, or UI field changes. Production query timing is pending. |

This slice applies implementation, wiring, regression verification and reconciliation to the existing step form and status tracker. It retains the already reviewed registration screen, guide and typed read/write contracts. No screenshots or subagents were used.

| Check | Result |
|---|---|
| Scoped backend build and tests | `dotnet test tests/SiGma.Platform.Tests/SiGma.Platform.Tests.csproj --artifacts-path ../.codex-build/portal-specs` with RegistrationPlanEligibilityTests, MvcRegistrationTimeoutTests, PortalOnboardingQueueTests, PortalTenantRegistrationControllerTests and QuoteWorkflowTests built SubscriptionAPI, Security and CustomerMVC. All 22 selected tests passed. The regression cases exercise 125 simulated seconds of successful progress, expiry at exactly two minutes, a mismatched link and recovery. The service tests use isolated SQLite and fake Security and ERP responses. The MVC transport uses a fake HTTP handler. |
| Scoped Angular build, tests and lint | `npm run build` succeeded without warnings. `npm test -- --watch=false` with the registration service, queue routes and operator-entry specs passed 18 tests. ESLint passed for the changed transport and spec. |
| Proxy routing | `node --test proxy.conf.spec.cjs` passed 13 checks covering the allowed portal routes and methods, including login, registration, quote handling and finance reads. This checks the configuration, with ingress still pending. |
| Source and packets | Reviewed the scoped backend and documentation diff and the portal files directly. The portal has no Git root. All eight generated packets passed the drift check. |

Owner acceptance should exercise a slow registration and recovery under the configured ingress timeout against approved Security, ERP and SQL Server, checking that the same reference returns one company and one linked administrator. Browser, live services and database verification remain pending. There were no full suites, live database writes, commits, pushes or deployments.

Suggested backend commit message: `Renew tenant registration leases at provisioning checkpoints`.

Suggested portal message if placed under version control: `Allow registration requests to complete within the provisioning budget`.

Suggested documentation commit message: `Record registration lease and client timeout verification`.
