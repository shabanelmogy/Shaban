# Subscription Portal Dashboard Loading Reconciliation

| Item | Value |
| --- | --- |
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Contract | [Dashboard loading](SUBSCRIPTION_PORTAL_DASHBOARD_LOADING_CONTRACT_FREEZE.md) |

| Concern | Result |
| --- | --- |
| Loading owner | The guarded /admin/overview route loads OperationsOverviewComponent. Its existing OperationsOverviewService.read call remains direct and uncached. The local switchMap state shows the KPI and section structure immediately with decorative PendingMotion marks. aria-busy, disabled refresh and retry use the actual request state. Cancelling or leaving the dashboard unsubscribes the read. The pending marks respect reduced motion and forced colors. |
| Refresh and error | Initial failure shows an error and retry. Explicit refresh keeps the last successful snapshot in the mounted component and shows one compact marker on its disabled refresh control. After a failure the error text identifies retained figures and retry stays available. |
| Layout and navigation | The existing six KPI cards highlight available worklist links. Active, Trial and PastDue link to the existing subscription status parameter. Interrupted links to the existing registration queue filter. Companies and quotes use their existing worklists. Each link checks the same permission as its destination. Subscription status receives more room at wide widths. Theme values, Arabic and English, zero-state guidance and exact status counts remain in the existing owners. |
| Fields and data | The plan table remains Plan, Active and Trial, sourced from name, active and trial, using id as its row key. No API, new queries, SQL, persistence, mapper, financial calculation or schema changes. The guide at /admin/guide describes refresh and navigation. |

The production build passed without warnings. The routed operator-entry specification passed all 17 tests, including initial pending marks, KPI paths, retained values during refresh and the failed-refresh action. Scoped ESLint passed for six changed TypeScript and template files. All eight recipe packets passed drift validation. Source was checked directly in the standalone portal workspace. Browser appearance and network timing remain pending. No deployment, commit, database command or subagent was used.

Suggested portal change message: `Improve platform dashboard navigation and progressive loading`.
