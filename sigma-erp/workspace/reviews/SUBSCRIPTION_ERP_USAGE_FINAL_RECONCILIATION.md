# Tenant ERP Usage Measurement Reconciliation

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Contract | SUBSCRIPTION_ERP_USAGE_CONTRACT_FREEZE.md |

## Reconciliation

| Concern | Source result |
|---|---|
| Population and tenancy | InternalTenantUsageController checks the saved ERP owner, identity subscription and registration reference in one query. The four aggregate subqueries use that same tenant ID and exclude deleted and explicitly inactive rows. Users also require User.Active. The ERP owner record is used only for scope proof. |
| Boundary | Company usage requires the existing onboarding read permission. SubscriptionAPI obtains the link from completed onboarding. The server-to-server endpoint requires the existing service credential, and its client uses configured HTTPS with redirects disabled. Only the exact portal GET is allowed through browser ingress. |
| Report shape | Company Details presents a bounded table with metric, active-record count and plan limit. It shows the ERP observation time. Operational zero, unavailable ERP, incomplete linking, no unique current plan and an unlimited plan limit remain distinct. The sibling app's Company Details shell, table styles, translated actions and direct request states are reused. |
| Comparison | The company needs a single current Active or Trial subscription for limits. The plan joins and projections are backend owned. The protected legacy advisory check consumes fresh counts and supports only the same four integer metrics. Legacy calculate calls observe live data without persisting counters. MVC stored counters are labeled historical and protected as read-only. |
| Data and mapping | The transport uses typed projections and requires all four count fields. Unused legacy usage write maps were removed. No database migration, stored observation, quota mutation or background job is introduced. |

The Speed dated vehicle list and pinned Odoo Fleet help cover operational records. The Sigma ERP entity flags and its existing onboarding link govern the metric predicates. The report reference informed presentation and no financial approval or screenshot evidence applies.

The request performs one bounded linkage projection, one ERP HTTP request with one query containing four aggregates, and one current-plan projection returning at most two rows. The ERP owner primary key and existing onboarding tenant index support their lookups. No query timings or new indexes were claimed. SQL Server execution and latency remain pending.

## Verification

| Check | Scope and result |
|---|---|
| Platform build and tests | dotnet test tests/SiGma.Platform.Tests/SiGma.Platform.Tests.csproj with ErpTenantUsageClientTests, LiveTenantUsageTests, CompanyDirectoryTests, LegacyFinancialRoutesTests and PortalAuthorizationTests. 15 passed. |
| ERP build and tests | dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj filtered to InternalTenantUsageTests. Both cases passed with the production EF model on a temporary SQLite schema, including cross-tenant and inactive/deleted cases. The build reported existing warnings in unrelated files. |
| MVC build | dotnet build SiGma.CustomerMVC/SiGma.CustomerMVC.csproj. Passed with zero warnings and errors. |
| Portal build and lint | npm run build and npm run lint passed. Changed specification lint also passed. |
| Portal focused tests | npm test -- --watch=false with tenant-directory.service.spec.ts and registration.service.spec.ts. 9 passed. |
| Proxy | node --test proxy.conf.spec.cjs. 8 passed, including the exact protected read path and the blocked internal route. |
| Source review | Reviewed the scoped backend diff and the standalone portal and documentation file contents. The Angular workspace has no Git root. All eight recipe packets passed the drift check. |

The in-app guide at /admin/guide describes opening Company Details and measuring ERP usage. Acceptance requires a linked company in an approved environment, a reachable internally configured ERP and a comparison against the operational counts available to the owner. No local running application, live database, browser, production, deployment, commit, push or subagent was used.

Suggested backend commit message `Measure company usage from verified ERP records`.

Suggested documentation commit message `Record tenant usage measurement and release evidence`.

Suggested portal message if placed under source control `Show current ERP usage in company details`.

Billing and settlement, remaining catalogue features, broader metrics, enforceable entitlement rules and platform release acceptance remain open.
