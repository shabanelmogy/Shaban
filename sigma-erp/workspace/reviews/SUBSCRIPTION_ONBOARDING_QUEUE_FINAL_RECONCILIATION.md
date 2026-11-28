# Subscription Onboarding Worklist Reconciliation

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Contract | SUBSCRIPTION_ONBOARDING_QUEUE_CONTRACT_FREEZE.md |

| Concern | Verified source outcome |
|---|---|
| Worklist and DTO | Company → Company, Company address → Subdomain, Registration reference → RegistrationId, Setup status → Status, Setup started → StartedAt. RegistrationId also identifies the tracker route. The record contains no contact data, fingerprint, lease ID or message. |
| Search and status | Trimmed company or address substring, or exact complete GUID. A defined state filters the same visible scope used for count and projection. A single UTC reference time per request distinguishes current from interrupted attempts. Display uses the saved provisioning start and 20-row pages ordered by decreasing unique tenant ID. |
| Access and recovery | The guarded worklist and tracker use the established onboarding read grant. A matching visible quote ID is projected only to callers with quote permission. Any reservation, including one from a deleted quote, suppresses direct recovery. A current lease suppresses direct recovery. Angular checks the existing resume and create grants for displayed actions. The original writers govern mutations and remain unchanged. |
| Read path | TenantRegistrationService.Reads owns the typed worklist and tracker reads. The tracker retains DTO fields and the plan label, removes its unused provisioning-step Include, and adds recovery information on the portal route. Legacy status skips the recovery projection and retains its JSON shape. No AutoMapper, schema, data migration or financial change. |
| Query budget | Worklist issues one filtered count and one bounded no-tracking projection. The tracker issues one scalar-parent read and one GUID reservation read limited to two matches. Existing tenant, subscription and registration indexes support joins. Substring search and quote lookup may scan. Production SQL Server plans and timing remain pending. |
| UI conformance | Screen 01 list pattern with the existing routed tracker. Shares the portal FeatureTitle, pager, current-role navigation, feedback and response wrapper. There is one bounded scroll region per new or changed screen and obsolete route reads cancel. Returning from the tracker keeps the URL page and filters. The bilingual /admin/guide covers the queue and direct or quote-bound recovery. |

Speed's analysis guide and the dated R0037 tenant route inform company search. The pinned Odoo Rental Orders dashboard informs the status-oriented worklist. The Workshop Job list informs title and filter placement. These references do not define Sigma provisioning. No screenshots were supplied. Phases 0, 1, 2, read-only 3, 5 and 6 apply. Phase 4 adds no business command. There are no new edit, delete, posting or export operations.

| Check | Result |
|---|---|
| Backend and focused tests | dotnet test tests/SiGma.Platform.Tests/SiGma.Platform.Tests.csproj --artifacts-path ../.codex-build/portal-specs filtered to PortalOnboardingQueueTests, PortalTenantRegistrationControllerTests, CompanyDirectoryTests and QuoteWorkflowTests. Built affected backend projects and passed all 17 tests. The queue used ASP.NET TestServer and in-memory SQLite. |
| Legacy MVC | dotnet build SiGma.CustomerMVC/SiGma.CustomerMVC.csproj --artifacts-path ../.codex-build/portal-mvc succeeded with zero warnings and errors. |
| Portal build and lint | npm run build succeeded without warnings. ESLint passed on changed Angular sources. |
| UI route tests | npm test -- --watch=false scoped to registration queue, operator entry, registration service and tenant-directory service specs passed 20 tests. The new tests cover links, retained filters, quote recovery, read-only visibility and direct recovery while a lease is present or absent. |
| Ingress | node --test --test-name-pattern for onboarding queue and operator login passed 2 tests. Exact GET only, write method rejection and existing login/registration routing checked. |
| Source | Reviewed the scoped backend and documentation diff and the Angular source directly because the new portal has no Git root. All eight recipe packets passed the drift check. |

In an authorized environment, search a saved request by company and reference. Select Interrupted, open a request and return to the same page. Compare an onboarding-only session with an operator allowed to open the linked quote. Verify that a live lease has no direct resume action. Live services, browser layout, SQL Server timing and deployment remain pending. No subagents, full suites, database changes, commits or pushes were used.

Suggested backend commit message: `Expose guarded onboarding worklist and recovery state`.

Suggested portal message if placed under version control: `Track company registrations and route recovery by source`.

Suggested documentation commit message: `Record onboarding queue and recovery evidence`.
