# Revenue by Branch feature review

| Status | Owner verification pending |
|---|---|
| Implemented — source-only | yes |

## Manifest and evidence

| Item | Result |
|---|---|
| Scope and workflow | Tier L, one new read-only report. Plan, discovery, contract freeze, read/grid, integration and reconciliation apply. No detail/write or state-transition phase applies. |
| Existing path | The Reports menu entry pointed to `/Account`; an exact-name source search found no route, controller, service or guide topic before implementation. |
| Reference | Evidence RB-01 (`123.PNG`) and Speed Reports screen 54 (2026-10-28). See [the contract freeze](REVENUE_BY_BRANCH_FULL_STACK_CONTRACT_FREEZE.md) for source IDs, fallback to current Sigma data, and the Odoo gap. All seven visible columns, both filters, three actions and the footer are mapped there. Screenshot sample values and external page styling serve as reference only. |
| Decisions | [Maintenance / Evolution Plan](REVENUE_BY_BRANCH_MAINTENANCE_EVOLUTION_PLAN.md) and [full-stack contract freeze](REVENUE_BY_BRANCH_FULL_STACK_CONTRACT_FREEZE.md). The source model has no historical branch on the rental. The assigned vehicle's current branch and the existing daily estimated-rent basis are documented reviewer decisions. |
| Controls and dates | Date range defaults to today and rejects a missing, incomplete, reversed or unrepresentable range. `dateRange` is serialized to `fromDate` and `toDate` (`DateOnly`). `branchId` is a nullable integer and is validated within authorized branches. |
| Grid shape and transport | No ListVM. `RevenueByBranchRowVm` carries identity `branchId` plus `branchName`, `revenue`, `rentalDays`, `billedDays`, `rentals`, `lor` and `rpd`. `RevenueByBranchAmountsVm` carries the six total values. The grid gets complete bounded rows and the API total with no server or local paginator. |
| Persistence | No new entity, mapper, migration, schema, accounting posting or database changes. |

## Reconciliation and evidence gates

| Concern | Owner / reference | Target and source result |
|---|---|---|
| Layout, filters and results | UI20/21/6, the Customer Statement report and the shared report shell | `RevenueByBranchComponent` uses `appReportPage`, FeatureTitle, ReportActions, DataTable and footer rows. Shared layout owns responsive, RTL, theme and result scroll rules. PrimeNG DatePicker/Select inputs checked against generated metadata. `appDatePicker` is a local Sigma directive. |
| Loading, busy and stale responses | UI22/28 and `createReportReadState` | Options, Search, Print and Export each use the page loader. Grid loader is suppressed. Options and read failures through both channels have inline feedback. The form is disabled during requests, changing filters clears output, and access or session revisions cancel requests and pending print. |
| Branch options | UI2/16 and `RevenueByBranchReportService.OptionsAsync` | Direct scoped lookup with no reference-cache opt-in. Current access or context changes reload it. Includes readable live branches without requiring separate master-data permissions. |
| Access | UI26, BE9, `currentAccessGuard`, `ApiPermissionCatalog`, `BranchScopeRegistry` | One protected report route and three actions. Options and Read require Read. Output requires Read and its own grant. Agreement, assigned vehicle, branch and invoice sources use branch and tenant filters. A restricted reader never receives a partial billed-day count when related invoice periods are hidden. |
| Calendar coverage | BE17, rental agreement dates and `RentalInvoiceSourceService` | Non-void overlapping rentals are counted once under assigned branch. The service clips the window, unions invoice-day coverage per rental and rejects over-limit reads. It ignores separately invoiced charges. |
| Money and ratios | BE18/UI19, `DailyRevenueReportService` and `FinancialNumberPolicy` | Net estimated rental revenue is aggregated in the tenant's base currency. Monetary strings are preserved through the grid/export formatter. Missing pricing is indicated without losing day and rental counts. Total ratios are computed by the backend over the underlying sums. |
| Print and Excel | UI8/21 and `createReportReadState` | Dedicated operations with the last applied filters and full results. Print prepares the full grid and footer, then restores the normal state. XLSX includes complete results and separate filter context. Each operation reads the latest data available for those filters. |
| In-app guide | Master7 and `/UserGuide/reports` | `revenue-by-branch-topic.ts` is wired into the Reports screen catalog for both languages. It explains scope, estimates, distinct days, totals and output permissions. |

## Query and verification scope

- Branch options use one ordered projection. Search uses bounded agreement and invoice-period projections, an optional branch validation query and existing batched daily revenue reads. Restricted reads add one scalar check for hidden invoice periods. There are no SQL queries inside grouping loops. Invoice period configuration has tenant/agreement keys. The query plan, transaction lock duration and elapsed time were not measured against the live development SQL provider, so no index or migration is proposed in this change.
- The root agent owned contracts, implementation, verification and integration. One bounded reviewer using the inherited session model inspected backend aggregation and authorization while verification ran. It identified a false-denial race between visible and complete invoice-period reads. The root resolved it by using a serializable read transaction for the restricted relational source reads, following `DriverTimeSheetReportService`. The transaction ends before branch aggregation.
- Shared request, print, layout, grid and financial owners were adopted. Calendar-day union is local to the report to avoid changing the separately edited sibling services. SQL timing, live data comparison, responsive layout, RTL/theme, print preview and the downloaded workbook remain owner acceptance items.
- Owner acceptance can use a known date range with two visible branches, a repeated invoice period, and one restricted user. Verify all-branch and single-branch results, output with separate Print/Export grants, and that editing filters clears the previous output.

## Executed verification

| Check | Evidence |
|---|---|
| Source reconciliation | Reviewed the report's files and its accompanying changes in the Angular, backend and documentation repositories. Checked the permission and route keys, translations, localized resources, generated recipe drift and scoped Git diff whitespace. |
| API build | `dotnet build SigmaBackend/SiGma.ServerAPI/SiGma.ServerAPI.csproj --artifacts-path .codex-build/revenue-by-branch-dotnet --no-restore -m:1 -v:q` passed. |
| Angular build | `npm run ng -- build --configuration development --output-path ../.codex-build/revenue-by-branch-web` passed and generated the lazy report chunk. The scoped `ngc` compile passed as well. |
| Backend tests | `dotnet test SigmaBackend/tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj --filter FullyQualifiedName~RevenueByBranch` with the same isolated artifact directory passed 13 of 13. Cases cover clipping, invoice-day union, weighted totals, missing pricing, restricted branches and the action grant matrix. |
| Angular test | `npm run ng -- test --watch=false --browsers=ChromeHeadless --include=src/app/modules/Reports/RevenueByBranch/revenue-by-branch-route.spec.ts --ts-config=../.codex-build/revenue-by-branch-angular-spec.json` passed 1 of 1. The first attempt using the default test tsconfig reached 57 TypeScript diagnostics in unrelated specs before test execution. The isolated tsconfig compiled and ran the report route test. |
| Changed-file lint | `node node_modules/eslint/bin/eslint.js` passed on the 12 Angular source, template and spec files in scope. |
| Owner verification | Pending for live SQL, visual behavior, print and workbook content. The executed browser process was the scoped Karma test runner. No application browser run, data mutation, full test suite, commit, push or deployment occurred. |

## Suggested commits

| Repository | Message |
|---|---|
| Angular | `feat(reports): add revenue by branch report` |
| Backend | `feat(reports): aggregate estimated rental revenue by branch` |
| Documentation | `docs(reports): record branch revenue contract and verification` |
