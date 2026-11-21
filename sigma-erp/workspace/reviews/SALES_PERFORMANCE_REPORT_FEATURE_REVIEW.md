# Sales Performance Report — implementation and reconciliation

| Field | Value |
| --- | --- |
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Date | 2026-11-20 |
| Contract | [Full-stack freeze](SALES_PERFORMANCE_REPORT_FULL_STACK_CONTRACT_FREEZE.md) |
| Plan | [Maintenance and evolution](SALES_PERFORMANCE_REPORT_MAINTENANCE_EVOLUTION_PLAN.md) |

## Result

The sidebar link opened `/Account`. It now opens the dedicated lazy `/Reports/SalesPerformance` route. The route guard and menu/landing registry require the report Read grant. The `SalesPerformanceReportsController` endpoints publish Options and Read under Read, and use independent Print and Export grants with a Read prerequisite. The published queries retain tenant and branch scope.

The Angular feature lives in `Reports/SalesPerformance`. It uses the shared report shell, action toolbar, two-month date range, typed select controls, request state, DataTable, and print session. The frontend guide is `UserGuide/content/sales-performance-topic.ts`, registered in `reports-guide.ts` and available from the report route. It explains filters, counts, rate units, empty rates, dates and output. Localized labels and errors are in `i18n/vocabs/sales-performance.ts` and its Arabic and English registrations.

## Output mapping

| Result columns | Response properties and rules |
| --- | --- |
| Salesperson, Agreement No., Open Date, Close / Expected End, Agreement Type, Status | `salesPerson`, `agreementNo`, `openDate`, `endDate`, `agreementType`, `isClosed`. Use scheduled end for open agreements and the authorized latest recorded return for closed agreements. |
| Duration (Days), Discount Amount, Discounted Rent Rate | `durationDays`, `discountAmount`, `discountedRent`. Calendar days have a one-day minimum for a valid pair. The exact saved discount is a document amount. The discounted rate is present only for a unique Rent rate and a contract without discounts or complimentary treatment. |
| Charge columns | `charges[ChargeTypes]`, each with exact `rate` and saved `unit`. Keep CDW, Mileage, Fuel, Delivery, Wi-Fi, PAI, GPS, Baby Seat, Damage, Driver, Driver Overtime, Collection, Roof Insurance, TP, Other, Tyre Insurance, Pre-Termination Penalty, Extra 2, Attachment, Fines Surcharge and Recovery in their screenshot order. Selected active duplicate or unavailable rates are blank. |
| Extra 1, Darb Tolls, Darb Tolls Surcharge, Extra 5 | These labeled cells stay blank pending an authoritative charge mapping. |
| Customer, Customer Agreements | `customer`, `customerAgreementCount`. Count the visible customer's non-void rental/lease agreements across dates within the caller's authorized scope. |
| Count and applied criteria | `count`, `criteria`, `currencyCode`, `decimalPlaces`. Count covers the full complete result. Local display paging never changes output scope. |

The screenshot and Speed's client confirm the workflow. Speed's backend formula and rate sources are unavailable. Percentage discount, discounted rent for discounted deals, four unmapped rate columns and the optional Chauffeur category are the unresolved evidence gaps. The contract records the supported Sigma equivalents and source conditions.

## Reconciliation

- Discovery and API freeze, grid and filters, output, route integration and reconciliation apply. Editor, write and state-transition phases are inapplicable to this report. There is no AutoMapper profile or persistence change. No schema or data action is pending.
- The service caps the row response at 10,000. It applies filters before materializing a bounded scalar projection and groups scoped customer counts and eligible charge types in SQL. The latest return probe reuses the existing helper with bounded authorized agreement IDs, followed by a normal filtered read. There are no per-row requests. Options are direct contextual reads. SQL Server plans, timings and index requirements need measurement on representative data.
- The screen and Excel share the column formatter. Print repeats agreement numbers across column groups and uses all rows from the authorized Print response. Missing charge values appear as blanks. Shared owners had the needed behavior.
- Scoped application diffs were reviewed separately in the Angular and .NET repositories. Documentation belongs to the Shaban repository. The unit and permission tests live in `tests/SiGma.BranchAccess.Tests/SalesPerformanceReportTests.cs`. This single report was kept in one workstream.
- Owner acceptance covers date/category/type changes, branch-scoped access, Arabic/RTL display, print pagination and headers, opening the full Excel workbook, and SQL Server timing. Use an authorized sample with open and closed agreements, duplicate or absent rates, and more than one presentation page.

## Verification

- The recipe drift check passed for all eight packets. The CRLF-aware whitespace check passed on the scoped tracked application files.
- The Angular development build completed with `node node_modules/@angular/cli/bin/ng.js build sigma --configuration development --output-path '../.codex-build/sales-performance-web' --progress=false`, using one build worker and a 3 GB Node old-space cap. The build checked the installed PrimeNG inputs and Angular templates. The PrimeNG MCP metadata handshake was unavailable.
- The Server API and related projects compiled in Release through `dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj -c Release --no-restore --filter 'FullyQualifiedName~SalesPerformanceReportTests' -m:1 -p:BuildInParallel=false -v quiet`. All 11 tests passed. They exercise the date boundary, scoped customer counts, duplicate and unselected charge handling, actual-return redaction, type validation and the independent output grants. The build emitted warnings in unrelated source files.
- `node --max-old-space-size=1024 node_modules/eslint/bin/eslint.js --parser-options '{"project":false}' <11 changed Angular TS/HTML files>` passed with zero findings. This run used the repository lint rules with project-wide TypeScript program creation disabled after the initial process exhausted host memory.

## Suggested commits

- Angular commit `feat(reports): add sales performance report page`
- Backend commit `feat(reports): expose scoped sales performance reads`
- Documentation commit `docs(reports): record sales performance contract and reconciliation`
