| Status | Owner verification pending |
|---|---|
| Implemented — source-only | yes |

# Revenue by vehicle type

The original Reports menu entry opened /Vehicle. No report endpoint, report page or dedicated guide existed. The implemented flow is Reports → Revenue by Vehicle Type → Search → optional Print or Excel. See [the frozen decisions and screenshot evidence](REVENUE_BY_VEHICLE_TYPE_CONTRACT_FREEZE.md).

## Reconciliation

| Item | Implementation and evidence |
|---|---|
| Reference filters and actions | Date range (today initially), branch, vehicle type and tariff card. Search applies the draft. Print and Excel separately re-read the full authorized result. Print includes the applied criteria, Excel preserves criteria and currency on a separate sheet. |
| Grid and API | Vehicle type, revenue, rental days, billed days, number of rentals, LOR and RPD map to vehicleTypeName, revenue, rentalDays, billedDays, rentals, lor and rpd. vehicleTypeId is the grouping identity. No ListVM or write DTO. |
| Total and nulls | Complete server totals, with weighted ratios. The example total gives 43,931 / 158 = 278.04 and 9,568,994.26 / 47,395 = 201.90. Missing income keeps the affected amounts blank. A valid zero is distinct from a missing amount. |
| Source limits of comparison | Speed does not expose its server-side billed-day basis. The screenshot's “abc test” has one rental and 2,016 billed days within a 366-day search. On 2026-11-20 the owner explicitly chose invoice days inside the selected period for Sigma. This explains the intentional difference from that sample. |
| Access, loading and cache | Dedicated catalog actions, Read prerequisite for outputs, no grant assignments. QueryReport applies tenant and soft-delete filters; standard whole-document branch mode and invoice completeness check. Shared page loader and request lifetime, no grid spinner duplication. Scoped options are direct reads tied to access context; operational reads are fresh. |
| Integration and guide | Sidebar, lazy Reports child route, route policy, compiler entry, AR/EN vocab and Reports guide. The bilingual topic covers source dates, tariff, scope, ratio definitions and export. |
| Performance and persistence | Filtered contract query, batched invoice periods, bounded daily-revenue composition. No per-row query. Limits of 10,000 agreements, 100,000 periods and the daily owner's 100,000 rows. SQL Server timing and plan inspection pending. No evidenced need for a new index. No mapping profile, migration or writes. |

Discovery, contract freeze, read grid, integration and reconciliation apply. There are no detail, write or domain-action phases. Two independent implementation agents owned the report service/VM tests and feature UI/tests after freeze; the root owned integration and verification. Reused the existing daily revenue service, financial policy, report state, DataTable, print and workbook helpers.

## Read lifetimes

| URL and envelope | Source and cache decision | Consumer lifetime and feedback |
|---|---|---|
| GET /RevenueByVehicleTypeReports/Options, Result of branches, vehicleTypes and tariffCards | Report-specific composition of Branch, VehicleType and TariffCard through OptionsAsync. Direct scoped read. The approved standalone Branch selector is a different URL. No cache opt-in or notification subscription for this composition. | createReportReadState loads once per active access context, cancels when permissions or session change, and clears old options and selected IDs on that transition. It uses the shared page loader and supports Retry for unsuccessful responses and transport errors. |
| GET /RevenueByVehicleTypeReports/Read, /Print, /Export, Result of RevenueByVehicleTypeReportVm | ReadAsync projects authorized RentalAgreement, Vehicle and RentalInvoiceItem/Invoice records. DailyRevenueReportService owns the accrual. Operational read without cache or watch. | Search validates complete dates and selected IDs. The grid gets the whole grouped result. Output uses the last applied criteria. Changing filters or access invalidates report and output; lost access stops the in-flight request and cancels prepared print. |

## Owner acceptance

Compare an agreement and its invoice periods with the report using a branch and type filter. Check the current customer tariff and clipped invoice dates against their source records. Compare on-screen rows, totals, print preview and workbook in both languages. SQL Server timing and production-like data acceptance require a representative dataset.

## Changed source

- Angular: `Reports/RevenueByVehicleType` component, template, service and two specs. Integration in `reports.routes.ts`, `sidebar-menu-data.ts`, `route-access-policy.ts` and `tsconfig.app.json`. AR/EN registrations and `revenue-by-vehicle-type.ts` under the i18n vocabularies. Bilingual `revenue-by-vehicle-type-topic.ts` registered in the Reports guide.
- Backend: `RevenueByVehicleTypeReportsController`, `IRevenueByVehicleTypeReportService`, `RevenueByVehicleTypeReportService` and the `RevenueByVehicleType` view models. Branch read rules, permission prerequisites and both general resources. Service and authorization coverage in `SiGma.BranchAccess.Tests`.
- Documentation: feature review index, this reconciliation and the feature contract freeze.

## Verification

- `ngc -p <scoped temporary configuration> --noEmit` passed the report component, its template, the service and both guide/translation entries. The broader Angular bundle check was stopped while other builds shared the workspace.
- `ng test sigma --watch=false --browsers=ChromeHeadless --ts-config <scoped temporary configuration> --include='src/app/modules/Reports/RevenueByVehicleType/*.spec.ts' --progress=false` passed all seven report specs. The tests cover the filter transport, manual search, result invalidation, print reread and a complete Excel workbook.
- The isolated Debug build of ServerAPI and the affected test project succeeded through `dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj --no-restore --filter FullyQualifiedName~RevenueByVehicleType -m:2 -p:UseAppHost=false -p:OutDir=<temporary output> -p:CustomBeforeMicrosoftCommonTargets=<temporary import> -v:q`. All 14 selected cases passed. The usual output directory was locked by the live API. The isolated verification supplied a temporary namespace import for concurrent limousine report source, which subsequently gained its own import. The temporary import file was removed and no limousine source was changed in this task.
- ESLint with `--max-warnings 0` passed 13 changed TypeScript and template files. Source inspection matched 29 bilingual keys and both backend resource entries. Scoped Git diff whitespace checks, the eight recipe drift checks and the documentation reference check passed.

Visual and SQL Server acceptance are pending. No migration, live database action, browser application run, commit, push or deployment was performed for this report.

## Follow-up — table alignment

The owner reported incorrect text direction in the table. The numeric column definitions explicitly aligned content to the logical end, which is the left edge in Arabic. Use the shared DataTable header and cell classes with logical start for every column, as used in Vehicle Utilization and Revenue. This follows UI6 and UI25, so the table inherits the page direction and its headings, values and totals move together. The existing guide still describes the same report workflow.

The new regression failed on the old computed alignment and passed with the correction. The report's scoped headless Karma run passed all eight tests, including computed direction and alignment for the seven headers, body cells and totals in RTL and LTR. Scoped Angular AOT compilation and ESLint for the component and spec passed. Live application appearance remains pending.

Suggested commits: Angular `feat(reports): add revenue by vehicle type`, backend `feat(reports): aggregate rental revenue and billed days by vehicle type`, documentation `docs(reports): record vehicle type revenue contract and verification`.
