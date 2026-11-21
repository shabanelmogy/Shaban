| Status | Frozen |
|---|---|
| Owner verification pending | yes |

# Amortization FY report

## Scope and evidence

Frozen under the owner's request “راجع التقرير وظبط المطلوب” (2026-11-20).
Screenshots 444 and 555 show fiscal-year and optional account filters, Search,
Excel, one row per qualifying source, account/vehicle/expense date/coverage,
principal, prior recognition, monthly recognition, pending and aligned totals.
The duplicate March header and the zero values in earlier months describe the
captured Speed output. Numeric acceptance uses the Sigma posting facts.

Speed's October 27 explanation catalogue covers amortization numbering but has
no separate FY report explanation. The October 28 report slice 58 and controller
C0969 confirm fiscal-year lookup, prepaid-account search, backend month data,
prior and pending amounts, and Excel. Speed's frontend does not establish the
recognition formula. The pinned Odoo 19.0 Deferred Expenses reporting note
supports the source accounting-date cutoff. Sigma's existing amortization
contract and run writer own recognition and source links.

Current root cause: the FY sidebar entry points at /Account and Sigma has no
FY route or read endpoint. The existing voucher workspace owns scheduling and
posting. The monthly report entry and voucher workspace are outside scope.

## Frozen read contract

- UI screen 07 and BE17. Routes /Reports/AmortizationFy and GET
  /AmortizationFyReports/{Options,Read,Export}. Options and Read use
  AmortizationFyReports.Read; Export additionally requires
  AmortizationFyReports.Export. Apply whole-document branch authorization.
- Options return actual tenant fiscal years ordered latest first and credit
  accounts represented by branch-visible schedules. Filter requires an existing
  fiscalYearId and accepts a nullable accountId from the same account scope.
- Read and Export share the same Result<T> payload. The report contains the
  effective fiscal year, ordered yyyy-MM keys, one row per eligible schedule,
  authoritative money totals, base currency and currency decimal places.
  Decimal strings preserve exact money values. The report limits the fiscal
  span to 120 calendar months and the candidate grid to 2,000 rows and 100,000
  month cells. Limits return errors. Excel uses the same column definitions,
  full rows, totals and applied filter context.
- Include live schedules (including custom) dated through fiscal end with an
  opening balance or in-year source. Expense date comes from the bill date or
  the opening-balance journal date. A custom schedule or an unavailable source
  date has a blank expense date and uses coverage start for eligibility. Use
  the schedule's credit account and vehicle snapshot. Schedules and recognized
  runs must be in the configured base currency.
- Bucket the expense from live approved, non-void runs with a live posted,
  non-void generated amortization journal. Use the journal accounting date:
  before the inclusive FY start goes to Previous, in the inclusive FY goes into
  that Gregorian month, later is excluded. Pending = principal minus Previous
  minus the FY months. A schedule fully recognized before the FY is omitted.
  No theoretical allocation or historical reconstruction is performed.
- Whole-document visibility may hide a mixed-branch run. Compare a count-only
  tenant/live completeness probe for already scoped schedules, and use the
  existing branch denial if recognition would otherwise be understated.
  No probe data is returned.
- Operational options and report values are direct reads. The shared report
  request owner governs loading, access/context invalidation and failures.
  No mutations, persistence or permission changes to the voucher workflow.
- Read one bounded set of candidate schedules, then one grouped recognition
  query. Branch-limited readers also perform the count probe. The existing
  tenant/schedule/month run-line index covers the schedule-led join. SQL Server
  plans and time under realistic volumes are pending.

| Concern | Owner | Reference and target |
|---|---|---|
| Screen and filters | UI20/22/28 | Shared report page/actions and report read state; typed fiscal and credit account selects |
| Grid and export | UI6/8/19/20 | Shared DataTable, exact money, footerRows and Excel workbook |
| Recognition | BE17 and Amortization contract | AmortizationSchedule and posted AmortizationRunLine, no duplicate calculation |
| Access | UI26 and BE9 | Reviewed report permission actions, existing branch-filtered QueryReport |

## Implementation reconciliation

| Screenshot evidence | Sigma implementation |
|---|---|
| Year and account, refresh | Typed selectors and Search, using the configured fiscal year and visible credit accounts |
| Account and vehicle number | Schedule credit account code and name, plus the saved vehicle number |
| Expense date and coverage | Bill or opening journal date and the schedule's saved coverage dates |
| Amount, prior, each month and pending | Backend decimal calculation and one typed grid column per year and month |
| Totals and Excel | Backend totals projected into the grid footer and the workbook with the same column definitions |

The route loads the standalone Angular report. The shared report state owns
loading, inline errors and cancellation. The Reports guide contains the Arabic
and English workflow. The controller accepts only a read filter; the DTOs are
explicit projections and the report needs no database schema changes.

Owner acceptance covers screen interaction, the exported workbook against a
representative fiscal year, and SQL Server query timings.

## Executed checks

- The Angular AOT and template check passed. The development application build
  passed with `ng build --configuration development --source-map=false` and
  produced a lazy chunk for the FY report.
- The isolated .NET build compiled `SiGma.Business` and `SiGma.ServerAPI`.
  The `dotnet test --filter FullyQualifiedName~AmortizationFyReportTests` run
  passed all three cases using the existing in-memory test fixture. It covers
  fiscal boundaries, posted recognition, year-qualified month keys, totals,
  account and tenant filtering, and denial of a partial branch balance.
- ESLint passed for the 11 changed Angular files. The PrimeNG API metadata
  validated both Select controls. Scoped diff checks and the packet drift
  check passed.

| Repository | Suggested commit message |
|---|---|
| SigmaBackend | `feat(reports): add fiscal-year amortization read model` |
| SiGmaAngularFrontEnd | `feat(reports): add fiscal-year amortization screen` |
| Shaban | `docs(reports): record fiscal-year amortization contract and checks` |
