# Monthly Invoicing Report — implementation and reconciliation

| Item | Value |
| --- | --- |
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Date | 2026-11-21 |

## Scope and disposition

The screenshot-backed review found the Reports sidebar item linked to Bills. The existing title now leads to `/Reports/MonthlyInvoicingReport`, a read-only Report 07 with backend Pattern 5. Discovery, contract freeze, report read, integration and reconciliation apply. Detail/write and domain-action phases have no entry points. See the [plan](MONTHLY_INVOICING_MAINTENANCE_EVOLUTION_PLAN.md) and [contract](MONTHLY_INVOICING_REPORT_CONTRACT_FREEZE.md) for the screenshot evidence, Speed 2026-10-27 guide and explanations, Speed 2026-10-28 route/controller, Odoo 19.0 source excerpts, choices and remaining reference limitations. The packet drift check reported eight current packets.

| Path and owning references | Source reconciliation |
| --- | --- |
| Reports menu and lazy route → `MonthlyInvoicingComponent` (UI1/3/20) | Existing title, dedicated destination and template use the shared ReportPage, FeatureTitle and ReportActions. The report uses the route fill class and the shared grid scroll owner. No feature styles or page-loader host were added. |
| `MonthlyInvoicingService.options` → controller `Options` (UI2/16/22/28) | Current-scope branches and assigned salespeople load directly through the authenticated HttpClient. Both lookups depend on report scope and share its one page-loader request. Static customer and agreement choices require no request. Direct report data uses no cache. Revision/session changes cancel the request and clear results/options. |
| Month and optional filters → `MonthlyInvoicingFilterVm` (UI17/20, BE9) | `parseMonthValue` normalizes the month. Search is explicit and the API independently validates date/IDs/enum domain. Optional nulls are omitted, including no mistaken omission of the numeric Individual enum value `0`. `Options`, `Read`, `Print` and `Export` use the active tenant and branch-access context. |
| `MonthlyInvoicingReportService.ReadAsync` → grid/print/Excel (UI6/8/20/21, BE17) | All 11 display columns match the report DTO. `CustomerId` is the row key. The backend computes authoritative totals. Presentation paging slices the complete array. Print disables paging through the shared `ReportPrintSession`. Excel builds the complete translated rows and footer and a criteria sheet using the same report contract. Both output endpoints recheck grants and reuse the applied criteria. |
| `createReportReadState` → page indicator (UI22/28) | The inherited layout loader is active for this route. Options bootstrap and data/output reads start and finalize through the same owner, with busy flags gating duplicate requests. Business errors and transport errors show inline. Empty and not-run messages stay in the grid. Angular report/source progress has no feature-specific spinner. |
| Route registry, `PermissionAuthorizationFilter` and `BranchOperationRules` (UI26, BE9) | `MonthlyInvoicingReports.Read` enables navigation, options and data. Print and Export have separate assignable actions with Read prerequisites. Read-only report effects restrict journal rows to the actor's branch scope and the service explicitly checks partner/staff visibility. Existing Bills permissions and menu paths remain in force. |
| `InvoiceAccountingService` and `RentalInvoicePostingPolicy` (BE17) | Customer opening/closing comes from posted base receivables. Existing posting categories classify saved billed rent, fine and toll net values. The signed remainder reconciles VAT and other movement. Source inconsistencies are surfaced; no estimated classifications, allocations, writes, AutoMapper or migration were added. |
| Reports guide (Master7, UI23/25/27) | The existing `/UserGuide/reports` entry includes `monthly-invoicing-topic.ts` in both languages. It documents filters, balance meaning, use of current assignments and applicable branches, prerequisites and authorized complete outputs. The screen reuses shared LTR numeric formatting, translated Dr/Cr labels, field labels and overlay controls. |

## Query and performance evidence

The read performs bounded optional-filter and setup checks, a grouped ledger query and bounded monthly invoice/item projections. There are no queries per customer or per invoice. `JournalVoucherDetail` and `InvoiceBase` declare their journal FKs, and `RentalInvoiceItem` declares the invoice FK. The supplemental item evidence only reads in-scope current-month posted invoice data. The service rejects over-limit results rather than returning partial data as complete. There is no agreed representative plan or latency baseline for this new report. Measure SQL Server query plans and the first and repeated reads on representative branch and full-scope ranges before making any index change.

## Executed checks

- `ngc -p .codex-build/monthly-invoicing-angular/angular-scope.json` compiled the report component, template, HTTP service, vocabulary and guide topic. Project-wide `ngc -p tsconfig.app.json --noEmit` was blocked by the unrelated `GuideTopic.notes` error in `permanent-vehicles-ready-to-go-report-topic.ts`.
- `ng test --watch=false --browsers=ChromeHeadless --include=src/app/layout/components/sidebar/sidebar-menu/menu-catalog-access.spec.ts` with the focused spec config passed all 5 tests. Changed-file ESLint passed for 12 Angular files. PrimeNG validated the library bindings. Angular compilation checked the Sigma-owned `appDatePicker` and `dateInputMask` bindings. [DatePicker API](https://primeng.dev/datepicker) · [Select API](https://primeng.dev/select)
- `dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj --filter FullyQualifiedName~MonthlyInvoicingReportTests --artifacts-path "F:/My Work/Sigma/.codex-build/monthly-invoicing-dotnet" --no-restore -m:1 -v minimal` built `SiGma.ServerAPI` and the test project, then passed all 11 cases with 0 failures and 0 skips. The existing warnings were in unrelated files. The financial scenario and 10 grant combinations also passed the isolated EF InMemory run. SQL Server translation and real-data totals remain owner checks.
- Reviewed the scoped frontend, backend and documentation repository diffs. Tracked-file whitespace checks allowed the repositories' Windows line endings. All new files passed whitespace/merge-marker checks, and both language vocabularies cover the explicit report keys.

## Owner acceptance

Run a month with known opening entries, rent/lease, tolls, fines, receipts and credit notes. Reconcile the closing balance against the customer statement for the same enabled branches. Check the Sales Person and Agreement Type cohort rules, full Excel and print content beyond the first grid page, and loss of output grants. Check English/Arabic, light/dark modes and print wrapping. Speed's server calculation remains unavailable. The implemented Sigma interpretation uses its posted ledger and saved invoice sources, and it is recorded in the contract and guide.

No application browser acceptance, live database verification, committing or deployment was performed. No subagents were needed for the single shared financial and report contract.

### Suggested commits

- Frontend `feat(reports): add monthly invoicing report screen`
- Backend `feat(reports): add monthly customer receivables roll-forward`
- Documentation `docs(reports): record monthly invoicing rules and verification`
