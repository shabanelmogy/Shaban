# Mileage Exception Report

| Field | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Scope | One read-only report, UI screen 07 and backend pattern 5 |
| Decision source | 2026-11-20 owner request “راجع التقرير وظبط المطلوب” and screenshot 888.PNG |

## Discovery and evidence

| Evidence | Confirmed coverage | Sigma gap and decision |
|---|---|---|
| S1, screenshot | Date Range with a toggle, optional Vehicle, Search, Print, Export to Excel | The existing sidebar leaf opens `/Vehicle`. Bind a dedicated lazy report at `/Reports/MileageExceptionReport`. |
| S2, screenshot | Plate No, Vehicle Type, Last Movement and Next Movement (each with Movement Type, Movement No and their respective KM In / KM Out), Difference | Render the nine fields in this order via the shared grid. Add opt-in column grouping to the grid. Use qualified unique workbook headers for the two sets of movement fields. |
| S3, screenshot | Signed differences include -1, +3 and much larger magnitudes. One KM In is blank. | Reviewer decision (owner standing rule): use next KM Out minus last KM In and show every nonzero difference. Include an incomplete adjacent pair with its recorded readings and null difference. Treat neither a missing reading nor a missing movement as zero. |
| Speed explanation 2026-10-27 | Guide and original-source catalog searched for this report and odometer terminology | No report-specific explanation found in the pinned guide/catalog. |
| Speed code 2026-10-28 | Reports / screen 60, R0526, C1021 lines 33–53 and 169–200, template binding digest `e838421e933df8c43e310d019bc6765a7f4b2306ee2db893b18c4a0b436b07b6` | Confirms optional date filtering, vehicle, initial search and export. The supplied `varianceThreshold: 30` appears in the request, with server behavior unverified and no threshold control in the capture. S3 includes values below 30. The Sigma default date range uses the current month per UI17. |
| Odoo pinned 2026-11-02, Fleet `odometers.rst` | Odometer audit uses historical recorded readings | No cross-movement pairing contract. Sigma `VehicleStatus` stores status and timestamp, and `Vehicle.KMs` is the current snapshot. The Status Change example lacks a source for the corresponding historical mileage in Sigma. Independent recorded movements remain in scope. |

## Frozen read and authorization contract

- `Options` returns branch-visible vehicle IDs and plate labels through a direct context-bound operational lookup. `Read`, `Print`, and `Export` consume the same `fromDate`, `toDate`, `vehicleId` filter and return one complete Result array. Day range is optional, both endpoints required together (inclusive on the next movement calendar date). The nearest predecessor can precede the range. A result beyond the report's bounded event population fails visibly and asks for a narrower filter.
- `plateNo`, `vehicleType`, `lastMovementType`, `lastMovementNo`, `kmIn`, `nextMovementType`, `nextMovementNo`, `kmOut`, `difference` are the nine result columns. `key` exists only for stable row identity. Kilometer values are nullable nonmonetary decimals, validated with the shared quantity precision before subtraction. No totals, CRUD ListVM, persisted values, migration or AutoMapper.
- Reviewer decision (owner standing rule): physical collection rows supply KM In; deliveries, agreement openings, NRM and workshop movement rows supply KM Out per the saved sources used by `CollectionMovementService` and the Daily Business report. Agreement-linked ordinary collections and deliveries use the agreement number when its scoped record is available. An ordinary delivery supersedes its linked opening snapshot. Lease replacement writes mutate the agreement snapshot, so replacement flows use their saved collection/delivery events. When the first replacement is the only source of the original vehicle's departure, retain its timestamp and agreement number. Leave KM Out blank for that snapshot because the replacement writer can substitute the vehicle's latest reading or zero. NRM collections use their own movement number and NRM grouping even when linked to an agreement. A consecutive departure never reuses an earlier collection. Sort events by timestamp, operation direction (in before out at equal time), source, then ID. Sort output by plate, next movement time, source and ID.
- Both legs must be branch-readable. Timeline continuity probes use tenant-only row identity and time and cannot publish inaccessible readings or labels. Publication uses branch-scoped `QueryReport`; the report uses the same ERP catalog shape as the adjacent vehicle reports: `MileageExceptionReports.Read` for route, read and options, and `Print`/`Export` plus the read prerequisite for the corresponding output. No existing grants or seeded data are modified.
- Print and Excel use the applied filters and a full authorized read; a local paginator only changes on-screen presentation. No writes or transitions apply.

## Conformance before implementation

| Concern | Owner | Reference, reused owner and target |
|---|---|---|
| Report shell, filters, feedback, date range | UI1/3/17/20/22/23/25/27/28 | `Customers/StatementOfAccount/components/list`, shared title/report shell/action toolbar, `appDatePicker`, `currentMonthRange`, `createReportReadState`, `StateMessage` and `FieldError`. |
| Read, grid, print, export | BE17, UI6/8/20/21 | Shared grid, typed columns, complete report, opt-in group header row and existing print session and workbook formatter. No feature-local table or print code. |
| Access and lookup lifetime | BE9, UI2/26/28 | Branch scope registry, nearest vehicle report controller pattern, catalog prerequisites and route access. Operational options follow the shared report state and reset on context change. |
| Precision and performance | BE18, BE2/17, Master5 | Quantity precision, narrow set-based projections, bounded time window and prior neighbor per vehicle, no query per row. SQL Server plans and timings remain pending. |

## Reconciliation

| Area | Result |
|---|---|
| Discovery, read model, grid, integration and guide | Implemented in the dedicated backend service and controller and the lazy Angular report. `mileage-exception-report-topic.ts` registers bilingual instructions in the Reports guide. Backend read methods share one calculation and dataset contract. The opt-in grid group heading also qualifies Excel headers. |
| State transitions and persistence | Read-only workflow. Editor, domain-action, schema and migration phases do not apply. |
| Performance | One options request per active route context. Each report read uses bounded set queries for the roster, chronological keys, readable movement rows and eligible agreement numbers. The dated timeline uses the last prior event timestamp per vehicle. Existing delivery/collection date indexes support portions of the read. Representative SQL Server plans, timings and any index changes remain owner verification. |
| Source review | Reviewed the scoped changes across the Angular, API and documentation repositories. A bounded read-only backend review caught the typed NRM and lease replacement cases and both were addressed. |
| API build and specs | `SiGma.ServerAPI` and its dependencies compiled during `dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj --filter FullyQualifiedName~MileageExceptionReportTests --no-restore`. Compilation of the ordinary test project stopped at `SalesPerformanceReportTests.cs` referencing the missing `EndDate` member. A temporary MSBuild target excluded that unrelated spec for the isolated check. After correcting the request-context binding in the fixture, all five report tests passed with `-p:BuildProjectReferences=false`. These cover signed/zero/missing reads, historical bounds, branch isolation, typed NRM, replacement evidence and SQL Server translation without a connection. |
| Angular app build | `npm run ng -- build --configuration=development --output-path=../.codex-build/mileage-exception-web` passed on the current tree. An earlier attempt stopped at unrelated `AmortizationFy` and `AmortizationReport` compiler errors that were resolved in parallel. A focused Angular compiler run with `ngc -p <temporary report app tsconfig>` also passed. |
| Angular specs | `npm run ng -- test --watch=false --browsers=ChromeHeadless --ts-config=<temporary scoped config> --include=<report, footer, and local paging specs>` ran 13 tests, with 11 passing including the report spec. The two failures in the independent shared offset-preservation scenarios also reproduce in a temporary copy with the Mileage Exception grouped-header changes removed. The default test compiler includes unrelated specs with existing type errors. |
| Lint | `node ./node_modules/eslint/bin/eslint.js <changed TS and HTML files>` passed for 15 files. |
| Live acceptance | Verify the menu, current-month and all-date filters, grouping, scrolling, print and workbook against development data using a restricted role and a report administrator. Check first and next local pages and compare at least one positive, one negative and one incomplete recorded pair. Visual acceptance and SQL Server execution remain pending. |

Verification scope was source checks, scoped builds and scoped automated specs. The route, calculation and output are read-only. No migration, data repair, full suite, live app verification, commit, push or deployment was used.

Suggested commits:

- Angular: `feat(reports): add mileage exception report`
- API: `feat(reports): add mileage exception read endpoints`
- Documentation: `docs(reports): freeze mileage exception report contract`
