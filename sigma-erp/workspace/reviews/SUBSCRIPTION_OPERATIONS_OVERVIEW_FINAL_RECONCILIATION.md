# Subscription Operations Overview Reconciliation

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Contract | SUBSCRIPTION_OPERATIONS_OVERVIEW_CONTRACT_FREEZE.md |

| Concern | Result |
|---|---|
| Populations | `SubscriptionReportService` groups companies, registrations, subscriptions and quotes by their saved status, with explicit zeros for unrepresented states. Registration reporting and the worklist now consume one query, including live parent checks and the UTC lease cutoff. The subscription worklist and report share the live-company predicate. The company and quote groups use their unfiltered live sets. Each result is a count, with no customer metadata. |
| Authorization | The existing Security Administrator branch receives `platform-operations.read`. An operator combining narrower roles still cannot read it. The endpoint, router, navigation, guide and exact GET proxy agree. Authentication is revalidated by the existing session flow. The endpoint rejects query parameters and marks its response no-store. |
| Presentation | `/admin/overview` lazy-loads the bilingual view. It adopts the dashboard operational status-list pattern and the sibling portal's shared title, panel and response wrapper. Each heading links to its existing worklist. The report has one internal scroll area, an initial load and a refresh/retry action. The guide section at `/admin/guide` describes the counts and links. |
| Pattern and persistence | The read-only BE17 shape has `status` and `count` rows for each group, with no CRUD ListVM. The named report service was separated into its own file. All legacy report method bodies match Git HEAD. There are no changes to calculation policy, AutoMapper, schema, stored rows or jobs. |
| Cost | Four sequential EF group queries project bounded status/count sets. The company and quote groups use single tables. The registration group joins both visible parents, and subscription grouping requires a live company. These are independent operational populations. The lease classification captures one UTC instant. SQL Server execution plans and latency remain pending. No index is proposed from fixture performance. |

Phases 0, 1, 2, 5 and 6 apply. Editor, transaction and output phases do not apply to the view. No screenshot or subagent was used. The reviewed Speed and Odoo references inform status grouping and links; Sigma worklist source determines record membership.

| Verification | Result |
|---|---|
| Backend build and tests | `dotnet test tests/SiGma.Platform.Tests/SiGma.Platform.Tests.csproj --artifacts-path ../.codex-build/portal-specs --no-restore` filtered to PortalOperationsOverviewTests, PlatformPortalSessionTests, PortalOnboardingQueueTests, RegistrationPlanEligibilityTests, SubscriptionLifecycleTests, LegacyFinancialRoutesTests, CompanyDirectoryTests, QuoteWorkflowTests and PortalAuthorizationTests. Security, SubscriptionAPI and CustomerMVC built. All 36 selected tests passed. The report HTTP test uses SQLite, controlled time and a stub Identity server. The Security test exercises its real grant resolver. |
| Angular build and tests | `npm run build` succeeded without warnings. `npm test -- --watch=false` filtered to operator entry, session, registration queue routes and subscription operations service passed 21 tests. Tests cover navigation, forbidden workspaces, zero counts and the worklist links through Angular's router harness. |
| Lint, proxy and source | Changed TypeScript and templates passed ESLint. `node --test proxy.conf.spec.cjs` passed 15 checks. The backend and documentation diffs and the sibling portal source were inspected. All eight recipe packets passed the read-only drift check. |

Live acceptance remains pending for browser appearance, RTL, keyboard navigation, configured ingress and counts against the approved SQL Server environment. Compare the overview with each unfiltered worklist by status, including a registration at lease expiry, then sign in as an onboarding-only operator and check denial. No full suites, live browser or application runs, database writes, deployment, commits or pushes were used.

Suggested backend commit message: `Expose worklist-aligned platform operations counts`.

Suggested portal message if placed under version control: `Add the administrator operations overview`.

Suggested documentation commit message: `Record the operations overview contract and verification`.
