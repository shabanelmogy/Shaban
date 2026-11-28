# Direct Registration Plan Eligibility Reconciliation

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Contract | SUBSCRIPTION_DIRECT_PLAN_ELIGIBILITY_CONTRACT_FREEZE.md |

| Concern | Verified outcome |
|---|---|
| Workflow boundary | SubscriptionTerms owns the query used by the protected Angular and MVC selectors and new tenant and quote-linked registration. It admits published free plans with a supported interval. Direct POST rejects a disallowed plan before reserving a company or calling identity and ERP. The commercial discovery predicate retains its existing scope. |
| Recovery | An unfinished registration keeps its plan and recorded term. The service checks the existing plan before acquiring the provisioning lease. The portal uses the same reserved-plan business check to hide the direct resume action for an ineligible request. A completed request remains replay-safe. |
| View-model and mapping | RegistrationPlanVM contains Id, Name and BillingPeriod. Both protected GETs use a no-tracking projection and no price or feature collections. MVC consumes the service-authenticated route through TenantRegistrationClient. Its saved-request form presents the existing plan ID and label. No AutoMapper changes. |
| First start and guide | The existing opt-in empty-catalogue seed adds Fleet Evaluation. Existing catalogues continue to use their configured plans. Angular guide and controls are updated in both languages, with corresponding MVC guidance. |
| Performance and data | The picker reads one ordered query. The tracker includes the saved plan in its projection. Before external activation, the orchestrator checks the saved plan in one query. No change to physical schema, live data or monetary calculations. No create/edit/delete feature beyond the existing registration write. |

This slice reapplies the existing direct registration and catalogue contracts rather than adding an activation mode. The previous Speed billing and pinned Odoo settlement reference review remains applicable to the established separation. No screenshot was supplied. Phases 0, 1, 3, 5 and 6 apply.

| Check | Result |
|---|---|
| Regression evidence | Before correction, each fee case passed the initial selection and reached later initialization/provisioning logic. The regression fixture expected refusal before any row was reserved. |
| Scoped backend build and tests | dotnet test tests/SiGma.Platform.Tests/SiGma.Platform.Tests.csproj --artifacts-path ../.codex-build/portal-specs with RegistrationPlanEligibilityTests, PortalOnboardingQueueTests, PortalTenantRegistrationControllerTests, CatalogueStructureTests, SubscriptionLifecycleTests, LegacyFinancialRoutesTests and QuoteWorkflowTests built the affected backend projects, including MVC, and passed 31 tests. Isolated SQLite exercised seeding, plan selection, activation and idempotent recovery with fixture Security and ERP responses. |
| Portal build and tests | npm run build succeeded without warnings. npm test -- --watch=false scoped to registration service, registration queue routes and operator entry passed 17 tests. ESLint passed on changed Angular files. |
| Source | The backend and documentation diffs were reviewed in their repositories. Portal source was reviewed directly because the sibling project has no Git root. Eight recipe packets passed the drift check. |

Runtime verification remains pending for production SQL Server, connected Security and ERP, and the browser. An already seeded environment needs a configured eligible free plan for direct activation. Issuer, settlement, paid activation and quotas remain separate open platform deliverables. No subagents, full suites, browser execution, live database changes, commits, pushes or deployment were used.

Suggested backend commit message: `Share direct activation plan eligibility across registration clients`.

Suggested portal message if placed under version control: `Show eligible plans in company registration`.

Suggested documentation commit message: `Record the direct activation eligibility boundary`.
