# Subscription Portal Dashboard Loading

| Item | Value |
| --- | --- |
| Status | Frozen |
| Owner verification pending | yes |
| Scope | Tier M, existing operational dashboard |

The owner requested an improved dashboard and a loading appearance that fits the existing theme. The ERPSYSTEM platform dashboard remains the layout reference. Business and state definitions follow the existing overview contract, whose Speed guide, dated source and Odoo evidence remain applicable.

| Concern | Decision |
| --- | --- |
| Route and read | The real /admin/overview route uses OperationsOverviewComponent and the direct, uncached OperationsOverviewService.read operation. Keep the existing API, cancellation, authentication and data definitions. |
| Initial read | Under UI22 and UI24 progressive loading, render permanent KPI labels and section headings, with decorative pending marks instead of fake counts. The component owns one request presentation and aria-busy. Reduced motion and print suppress animation. No timer, simulated delay or global overlay. |
| Explicit refresh | Retain the last successful snapshot in the mounted dashboard while an explicit refresh is pending. Use a compact marker on the disabled refresh action. A failure offers a retry and distinguishes the retained snapshot from current results. |
| Navigation | Link KPI cards to their existing available worklist. Active, Trial and PastDue use the subscription list's numeric status query. Interrupted uses the existing registration query. The New quotes card opens the existing quote worklist, which currently owns an in-page status filter. |
| Theme and data | Keep the approved portal palette, responsive card grid, permissions, zero-data onboarding state and all existing counts and plan columns. No additional requests, financial estimates or schema changes. |
