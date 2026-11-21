# Limo Daily Revenue Report

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |

## Scope and evidence

2026-11-20. The request “راجع التقرير وظبط المطلوب” and evidence 1.PNG cover one report. New screen implementation is tier L, UI shape 07 and backend pattern 5. The reference is a populated English LTR desktop report showing 20/11/2026 as its filter. Capture date, role and version are unknown. In Sigma, the translated sidebar entry goes to /Location. There is no report route, API or guide topic for it.

| Explicit evidence in 1.PNG | Speed evidence and decision |
|---|---|
| Date and Customer | R0519 and C0971 declare asOfDate and optional customer selected from active customers. Sigma uses a required local calendar date defaulting to today and an optional active, readable partner ID. Clearing the filter includes all eligible rows. |
| Customer, Limo Daily, Limo Month-to-Date, Rental/Lease Daily, Rental/Lease Month-to-Date | C0971 confirms the four returned amount fields. One row per saved customer ID, ordered by name and ID. Unassigned finished trips have their own localized group. Use base-currency precision and exact decimal strings. |
| Total and Grand Total | C0971 and C0972 sum the four measures and define Grand Total as Limo MTD plus Rental/Lease MTD. Sigma computes both on the server for the complete filter result. |
| Refresh, Report, Export to Excel | Refresh applies the current filters. Report uses the shared print session. Excel and print reread the complete dataset under the applied filter and their respective access checks. |

The local Speed guide dated 2026-10-27, chapter 13 and original explanation S123 describe the trip lifecycle and corporate invoicing. The 2026-10-28 Reports screen 52, route R0519 and controllers C0971/C0972 (raw/application.js 263748–264178) give the filter and totals evidence. The SaleReport read and export proxies (raw/service-proxies-angular.js 39824 and 39832) do not expose server calculations. The pinned Odoo 19 sales/rental.rst explains rental pricing and invoicing but has no reconciliation formula for these four daily/MTD columns.

## Frozen decisions

- Reviewer decision (owner standing rule): use the saved finished date and net trip charges before tax (Charges minus Discount). TripBookingService.FinishCoreAsync writes FinishedAt and final Charges, while Tax is stored separately. Exclude cancelled, no-show and unfinished bookings. Invoice date and posted journals would measure a different lifecycle event. Trip booking amounts are validated with the base money policy. The report is an operational estimate with no accounting writes.
- Reviewer decision (owner standing rule): use DailyRevenueReportService for rental and lease attribution before tax, including its stored rates, calendar overlap, discount allocation and exclusions. Apply the optional customer to the underlying query before it is bounded. Carry partial-data counts into screen, print and Excel. Today is the initial date and the user explicitly refreshes. MTD includes the first day through the selected day. Daily is the subset for the selected day.
- Existing permission-catalog pattern from DailyRevenueReports: independent report Read, Print and Export operations. Print/Export require Read. No role grants or changes to branch membership. Use QueryReport and current read branches, including customer names and filtering.
- GET LimoDailyRevenueReports/Options returns Result of an array of {id,name}. GET Read/Print/Export accepts asOfDate and optional customerId. Result entity contains criteria, currencyCode, decimalPlaces, rows, totals, grandTotal and excludedSourceCount. Rows are customerId, customerName, limoDaily, limoMonthToDate, rentalLeaseDaily and rentalLeaseMonthToDate. The totals object contains the four amount fields. Money is serialized as decimal strings.
- UI20/21: use ReportPage, ReportActions, DataTable with backend footer rows, StatementOfAccount report conventions and createReportReadState. Scope options and results to the current access context. Use shared date parsing, table money formatting and Excel output. There are no editors, state transitions, AutoMapper mappings, schema changes or reference module edits.

## Implementation and verification plan

1. Cover month boundaries, completed trip eligibility and customer isolation in the scoped backend test.
2. Compose the existing agreement calculation with one SQL-grouped trip read, then add the report controller, access metadata and the Angular route, outputs, translations and in-app guide.
3. Verify scoped tests, builds, changed-file lint and per-repository diff. Leave interactive and SQL plan acceptance to the owner.

## Source reconciliation

| Concern | Delivered evidence |
|---|---|
| Discovery, contract and report read | Phases 0, 1 and 2 trace the legacy sidebar placeholder, freeze the four measures and deliver the customer summary. Phases 3 and 4 do not apply to this read-only report. |
| Integration | Phase 5 replaces the location placeholder with the lazy Reports route and fallback navigation. The scope-aware report Read grants route and customer options. Print and Export each require Read plus the operation grant. |
| Columns and data | Customer maps to customerName and the four amount columns map to limoDaily, limoMonthToDate, rentalLeaseDaily and rentalLeaseMonthToDate. The grid uses customerId for row identity, including a reserved key for unassigned trips. Totals are backend-owned and span all available rows. |
| Access and lifetime | Only individual/company partners can supply customer names or appear in options. The optional filter validates an active accessible customer. Shared report read state owns loading, stale-response cancellation and output. Customer options are an access-context read of id/name pairs. Operational results are fetched directly. |
| Performance | Trip amounts use one grouped, date-bounded query. Agreement estimates reuse existing bounded reads. The existing trip index leads by tenant, status and StartedAt. FinishedAt is included but is not a range key. Measure actual plans and duration before adding an index on tenant, status and FinishedAt. |
| Output and guide | The complete dataset and both footer rows feed print and Excel. Excel contains an extra sheet for applied filters, base currency and exclusions. The Reports guide includes a bilingual topic for filters, calculation, outputs and partial data. |

Phase 6 owner acceptance: open Reports → Sales and Revenue → Limo Daily Revenue Report, refresh a known day with an authorized account, compare the same customer across the day and month-to-date columns, then verify printed and exported totals, language and empty states. Use known completed trips and agreements for the comparison. SQL plan/timing acceptance is pending.

### Executed verification

- Isolated API build: `dotnet build SiGma.ServerAPI/SiGma.ServerAPI.csproj --artifacts-path ../.codex-build/limo-daily-revenue --no-restore --verbosity quiet` passed with 0 warnings and 0 errors.
- Backend specifications: `dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj --artifacts-path ../.codex-build/limo-daily-revenue --no-restore --filter FullyQualifiedName~DailyRevenueReportTests --verbosity quiet` passed 40/40. The new cases cover customer identity, calendar boundaries, branch visibility, customer type, exact JSON amounts and the two output prerequisites. Fixtures use EF InMemory.
- Targeted Angular compiler: `ngc -p ../.codex-build/limo-daily-revenue-ngc.json` passed with template and type checking. The earlier complete development bundle found the required guide notes field. That field is fixed and included in the passing compiler scope. A complete bundle rerun is pending.
- Route tests: the Jasmine route-access-policy specification executed through Node and esbuild with 119 passing and two failures in master-agreement and sales-quotation policy. A virtual run excluding the new report route, fallback and test reproduced those same two failures (118 passing). The new route test passed. The Karma attempt was stopped to release memory and was superseded by the Node execution of the same specification.
- ESLint passed on 12 changed Angular source, template and specification files. The source check matched 23 bilingual keys, four controller routes and two backend limit-message resources. The scoped diff check passed in both application repositories with CRLF recognized.
- PrimeNG Select and DatePicker component inputs validated against the plugin metadata. The Sigma appDatePicker directive was checked separately by the Angular compiler.
- One independent reviewer audited the report source for financial and authorization conformance. The root corrected the customer-type lookup, form validation and report-limit feedback, then reviewed integration and verification.

Suggested commits:

- Frontend: `feat(reports): add limo daily revenue report`
- Backend: `feat(reports): aggregate daily and month-to-date limo revenue`
- Documentation: `docs(reports): reconcile limo daily revenue report`
