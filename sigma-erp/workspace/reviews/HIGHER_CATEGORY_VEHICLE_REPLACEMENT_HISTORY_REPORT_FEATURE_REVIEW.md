# Higher Category Vehicle Replacement History Report

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Scope | One report. UI screen 07 and backend pattern 5. |
| Request | 2026-11-21, “راجع التقرير وظبط المطلوب”, with `u.PNG`. |

## Discovery and scope

The existing Sigma menu entry has a bilingual title and points to `/Vehicle`. No report route, query, controller, or guide topic backed that entry. The work covers the report read, row grid, filter, outputs, access wiring and guide. Write and domain-action phases are inapplicable. Preserve concurrent edits in the integration files.

Speed guide **Managing the agreement during operation**, original S095, explains saving a replacement on an open rental agreement. The 2026-10-28 report cycle (screen 68, R0536, C1015, `documentsEmail.HigherGroupReplacement`) proves a date filter submitted by Refresh, a result array and Excel output. The screenshot supplies Print and the ordered columns. The captured controller does not include the server's ranking predicate, branch policy or historical storage. The pinned Odoo 19.0 Fleet *Adding vehicles* page and comparison matrix were checked for that gap and provide no equivalent group-ranking report rule.

| Evidence ID | Classification | Contract |
|---|---|---|
| U1, date range and Refresh | Explicit | One required user-editable range and an explicit read. Start with the current month under UI17. Filter by the recorded local departure calendar day, including both selected dates. |
| U1, Excel and Print | Explicit | Both use all authorized matching rows for the applied filter, with the grid column order and labels. |
| U1, table header | Explicit | Eight columns in the order below. The sample is evidence of the meaning of the fields. |
| U1, example Group 1 → Group 2 | Reviewer decision (owner standing rule) | Compare positive configured `VehicleType.GroupNo` values. Given group must be numerically greater than the agreement group. Zero is the catalog's unassigned editor value. Equal, lower and unknown groups do not establish an upgrade. Speed's server predicate is unavailable. |
| Speed S095 through C1015 | Partial | Refresh reads history including completed, non-void agreements. No extra agreement or vehicle filter is evidenced. |

## Frozen report contract

Read explicitly saved rental `DeliveryMovement` rows of type `ReplacementDelivery` and the native `LeaseAgreementVehicleReplacement` history. Rental baseline is `RentalAgreement.SelectedVehicleTypeId`; the given type comes from the vehicle linked to that delivery. For lease history the first recorded swap's incoming vehicle is the original assigned vehicle. Compare later events against that same baseline, even outside the selected period. Current agreement vehicle and immediate prior replacement are both unsuitable as a baseline. Lease replacement is the owner for lease events, so its paired delivery is read only once. Both sources use current vehicle type and group definitions. The source does not persist event-time copies of those definitions. Voided agreements and deleted or out-of-scope source rows are excluded by the relevant owners.

| Grid label | Angular property | Response property | Representation |
|---|---|---|---|
| Replacement No | `replacementNo` | `ReplacementNo` | Stored number as text |
| Agreement No | `agreementNo` | `AgreementNo` | Agreement number as text |
| Vehicle Type (Agreement) | `agreementVehicleType` | `AgreementVehicleType` | Type name with positive `AgreementGroupNo` |
| Vehicle Type (Given) | `givenVehicleType` | `GivenVehicleType` | Type name with positive `GivenGroupNo` |
| Vehicle | `vehicle` | `Vehicle` | Plate as text |
| Date Time Out | `dateTimeOut` | `DateTimeOut` | Stored departure wall-clock date/time |
| Mileage Out | `mileageOut` | `MileageOut` | Numeric stored odometer, nullable when unavailable |
| Branch Out | `branchOut` | `BranchOut` | Recorded authorized departure branch |

The row key identifies the source and event ID. This is a report row contract with direct projection, without CRUD DTOs or AutoMapper. Sort by departure descending and deterministic source/event identity. The `dateRange` control serializes `fromDate` and `toDate` as required `yyyy-MM-dd` values. Reject incomplete, reversed or unrepresentable bounds. Query from local start midnight up to the next midnight following the end date. Use a complete bounded result, with explicit failure over 50,000 rows and local grid pagination only.

| Concern | Owner and approved reference | Intended conformance |
|---|---|---|
| Layout and table | UI1/3/6/20, `shared/components/report-page`, `Customers/StatementOfAccount/components/list`, `Accounts/TrailBalance/components/list` for panel/table geometry | Shared title, single form, action toolbar and typed bounded grid. |
| Dates and output | UI17/20/21, `appDatePicker`, `ReportPrintSession`, `dataTableExportRows` | Two-month range picker, applied filter in print, complete workbook and print grid. |
| Requests and cache | UI2/22/28, `createReportReadState` and `noReportOptions` | One operational read per Refresh/Print/Export, using the global loader and shared cancellation/inline feedback. No server lookup or report cache. |
| Access | BE9/UI26, `PermissionEndpointResolver`, `PermissionPrerequisites`, `BranchOperationRules` and `QueryReport<T>` | Dedicated assignable Read, Print and Export operations. Output requires Read. Keep whole-document branch scope, scoped event/branch/vehicle/agreement reads, and existing tenant/live rules. |
| Query | BE17/18, `RentalServiceReplacementReportService` for the native replacement owner and `DeliveryMovementService` for rental departures | Filter before returning data, project only requested fields, no per-row calls and no schema or financial changes. |

The new protected route is `/Reports/HigherCategoryVehicleReplacementHistoryReport`. The three GET actions under `/HigherCategoryVehicleReplacementHistoryReports` share the same date contract. Register a bilingual topic in the existing `/UserGuide/reports` guide. Actual visual and production-provider acceptance are pending.

## Source reconciliation

The menu, lazy route, session policy and allowed landing route resolve the report. Both application vocabularies expose its messages and the existing title. The `higher-category-replacement-report-topic.ts` guide topic is registered under Reports → User Guide (`/UserGuide/reports`) and links to the operational report. It covers the date selection, both comparison groups, branch and date fields, action permissions, and the shorter-period limit.

`HigherCategoryVehicleReplacementHistoryReportsController` declares each assignable operation through `PermissionCatalogAction`. `PermissionPrerequisites` requires Read for both outputs. `BranchOperationRules` selects the whole-document read mode. `HigherCategoryReplacementReportService` reads the authorized agreements, matching scoped movements and vehicles, departure branches, and positive tenant vehicle-type groups. It returns `Result<IReadOnlyList<HigherCategoryReplacementRowVm>>` to the same projection for the three actions. There are no database writes or schema, entity, mapping, or accounting changes.

The shared table uses the exact column order above. Read, Print and Export issue one request each through `createReportReadState`. The synthetic `noReportOptions` value issues no network request. The report reads operational data directly. `LoadingService` owns the request indicator, the filter is disabled during busy state, and both unsuccessful result envelopes and HTTP errors surface inline with Refresh available. The same shared owner cancels on an invalidating filter/access/session change. Print uses the applied range and temporarily releases the grid pager. Excel uses the shared column formatter and workbook writer with the entire output array, keeping identifier text and numeric mileage. Existing shared shell, table, date, output and request owners covered these requirements without additional shared code.

Each action queries at most two projected row sets, one per persisted event owner. Both apply the date/rank predicates in the provider. The lease query resolves the first event inside its query, so it issues no per-row network reads. Both queries share the 50,000-row guard, which fails the whole request when exceeded. The delivery indexes cover tenant/branch/date and tenant/agreement/date. The lease index starts with tenant/agreement but lacks a departure-date suffix. Measure plans for the two queries on representative branch access and reporting periods before considering a new lease index, which would add write cost. There is no comparable prior-report latency because the original menu item loaded the vehicle list.

Owner acceptance is pending in the running application for the report menu and denied routes, date-boundary examples, dark/RTL/narrow rendering, the actual print dialogue, and SQL Server data/timing. Confirm a known higher-group event and its agreement baseline, verify equal/lower/unranked events are absent, and compare a multi-page grid with the print preview and workbook. No subagents were needed for this single report and its shared integration points.

Suggested commit messages:

- Angular: `feat(reports): add higher category vehicle replacement history`
- API: `feat(reports): query higher category replacement departures`
- Documentation: `docs(reports): record higher category replacement report contract`

## Verification evidence

- Source reconciliation checked the scoped Angular, API, and documentation diffs with CRLF-aware whitespace validation. The generated recipe check passed all eight packets, and `Check-BookReferences.ps1` resolved all checked references.
- PrimeNG DatePicker metadata and its range example matched the library bindings. `validate_usage` accepted those bindings. Angular compiled the Sigma-owned `appDatePicker` directive in the feature test. The official reference is [PrimeNG DatePicker](https://primeng.dev/datepicker).
- Angular `ng test --watch=false --browsers=ChromeHeadless --ts-config=../.codex-build/higher-category-feature.spec.json --include=src/app/modules/Reports/HigherCategoryVehicleReplacementHistoryReport/higher-category-replacement-report.component.spec.ts` passed both tests. The tests exercised the report-only landing route, invalid range, dates sent to all three endpoints, complete Excel workbook with identifier text and numeric mileage, complete print preparation, and stale output invalidation. A broader route spec run had 123 passes and two failures in the existing lease master agreement and quotation access cases outside this report.
- ESLint passed on the 12 scoped TypeScript and HTML files using `node ./node_modules/eslint/bin/eslint.js` with those changed paths.
- `dotnet build SiGma.ServerAPI/SiGma.ServerAPI.csproj -c Release --no-restore` passed with isolated build artifacts. The first branch test compilation was blocked by `MonthlyInvoicingReportTests.cs` initializing an unsupported rental agreement property.
- `dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj -c Release --no-restore --filter FullyQualifiedName~HigherCategoryReplacementReportTests` passed all 11 cases with an isolated MSBuild target excluding only the unrelated monthly-invoicing fixture. The cases exercise agreement and event branch scope, tenant/type filtering, date boundaries, lease history, duplicate prevention, input validation, and the three permission grants. The fixture provider was EF InMemory.
- `ng build sigma --configuration=development --source-map=false` and `ngc -p tsconfig.app.json --noEmit` both reported TS2741 for an unrelated `GuideTopic` missing `notes` in `permanent-vehicles-ready-to-go-report-topic.ts`. The feature's scoped Angular test build passed. No browser application session, SQL Server connection, migration, commit, push, or deployment was used.
