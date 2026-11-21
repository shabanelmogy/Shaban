# Point In Time Sales Performance Report — implementation and reconciliation

| Field | Value |
| --- | --- |
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Date | 2026-11-21 |
| Contract | [Full-stack freeze](POINT_IN_TIME_SALES_PERFORMANCE_FULL_STACK_CONTRACT_FREEZE.md) |

## Result

The Point In Time entry under Reports → Sales & Revenue now opens its own lazy, authorized report. The linked entry previously opened the account page. The report selects the current local date on entry and starts its first search when authorized options arrive. Subsequent date or salesperson changes clear the applied result and require Search. A new request follows any change to active access. Search, Print and Export handle their own authorized full-result reads and use the same filter, grouping and footer contract.

The displayed grid is `salesPerson`, `agreementType`, `agreementCount`, `averageRentPerDay`, `averageAdditionalPerDay`, `averageTotalPerDay`, `rentPerDay`, `additionalPerDay`, `totalPerDay`, in that order. The backend returns `SalesPerson`, `AgreementType` and the seven matching fields under `Amounts`. The only extra row field, `Key`, is the stable grid identity. The first two fields render as text, the agreement count is an integer and the remaining six fields use the exact-money formatter. The backend returns the same numeric shape for the footer.

## Reconciliation

| Gate | Final evidence |
| --- | --- |
| Evidence and decisions | E1, Speed R0528/C1034, guide §16 and Odoo pickup/return context are recorded in the freeze. Search, print, export, filters and all nine bindings are covered. Speed's server-side price derivation and the LeaseToOwn source remain unavailable. The documented Sigma equivalent uses saved recurring gross amounts, with weekly and monthly divisors of 7 and 30. |
| Population, dates and amounts | The day is a half-open interval. Open agreements use scheduled end. Closed agreements need the latest readable actual return. Group averages divide by group agreement count. The footer sums the underlying group values before rounding, with unavailable measures preserved as blanks. |
| Loading, cache and outputs | The lazy route uses the page loader through `createReportReadState`. Options are contextual reads. The selected filters invalidate obsolete rows, and the shared authorization-aware print session and Excel workflow consume the complete typed array and footer. SQL Server timing, layout and the printed/exported artifact await owner verification. |
| Authorization | Branch-scoped `QueryReport<T>`, visible assigned staff, dedicated report grants and independent Print/Export prerequisites. A hidden latest return excludes its agreement. The feature reads existing tables with direct scalar projections and leaves the schema and ledger untouched. |
| Query cost | The date and staff predicates prequalify authorized candidates in SQL before the bounded projection. The return identity probe is limited to authorized closed candidates. The selected-charge read uses a single batch, followed by in-memory decimal grouping within the frozen limits. Existing keys and collection-movement indexes support the reads. An additional index would need a representative execution plan. |
| UI and guide | Shared ReportPage, ReportActions, FieldError, DataTable footer, DatePickerDirective and workbook formatter own presentation. The bilingual topic in `UserGuide/content/point-in-time-sales-performance-topic.ts` is registered in Reports → User Guide (`/UserGuide/reports`). It covers search, date overlap, group averages, unavailable values and complete outputs. |

Discovery, contract freeze, grid/output, route integration and reconciliation apply. Editor, write and domain transition phases do not apply to the read-only response. Dedicated service and response types keep this report separate from the existing detail report. Shared report components and the existing return helper cover the common behavior. The feature was implemented in one workstream.

## Verification

- Source review covered the scoped Angular, backend and documentation diffs, the nine column-to-response bindings, 34 matching bilingual keys, application compilation entries, and file whitespace. All eight recipe fingerprints and the book reference check passed.
- Angular's compiler passed for the feature component, its template, feature vocabulary and guide using `node --max-old-space-size=1024 node_modules/@angular/compiler-cli/bundles/src/bin/ngc.js -p ../.codex-build/point-in-time-sales-performance.ngc.json`. The first development build was stopped during host memory pressure. The retry `node node_modules/@angular/cli/bin/ng.js build sigma --configuration development --output-path '../.codex-build/point-in-time-sales-performance-web-verified' --progress=false` completed with exit 1. It reported NG8008 (required DataTable `value`) and TS2322 (`section` is not a key of `AmountRow`) in `Reports/DebitorReconciliation`. The full development bundle remains blocked by those errors.
- ESLint passed on 11 changed TypeScript/HTML files using the repository rule configuration with `--parser-options '{"project":false}'`. The [DatePicker metadata](https://primeng.dev/datepicker) and [Select metadata](https://primeng.dev/select) accepted the PrimeNG-owned bindings. Angular's compiler checked the separate Sigma date directive and mask.
- The Release Server API and Business projects compiled through `dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj -c Release --no-restore --filter 'FullyQualifiedName~SalesPerformanceReportTests' -m:1 -p:BuildInParallel=false -v minimal`. Shared test-project compilation then encountered concurrent work in `AgreementOutstandingInvoiceReportTests.cs` and `DebitorReconciliationReportTests.cs`. The isolated run uses the same scope fixture and compiled production dependencies. The new staff fixture explicitly supplies both required names.
- The two new specs passed after compiling the scoped sources with Roslyn and running `dotnet vstest .codex-build/point-in-time-sales-performance-test-run/SiGma.BranchAccess.Tests.dll /TestCaseFilter:FullyQualifiedName~PointInTimeSalesPerformanceReportTests`. The report tests exercise calendar boundaries, staff selection, grouping, unit conversion, footer totals, branch visibility, unavailable rates and the latest actual return rule. The 11 existing detail-report tests also passed in the earlier isolated regression run. The branch test sets the HTTP context in the calling scope and asserts the enforced branch snapshot before reading.

## Owner acceptance

Open the report with a report-only account. Check the default day and a historical day containing open, returned, monthly and lease agreements. Apply and clear a salesperson filter. Compare the count, six measures and footer to known contract rates across both languages. Verify that Print and Excel include the applied filter context, all groups and the footer, and measure SQL Server timing with a representative branch scope.

## Suggested commits

- Angular: `feat(reports): add point-in-time sales performance page`
- Backend: `feat(reports): calculate scoped point-in-time sales performance`
- Documentation: `docs(reports): record point-in-time sales performance contract`
