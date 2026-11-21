# Incremental Sales

| Item | Value |
| --- | --- |
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Date | 2026-11-20 |

## Outcome

The Reports sidebar previously sent Incremental Sales to the chart of accounts. The new read-only report is at `/Reports/IncrementalSales`. The comparison uses the explicitly linked booking and the current saved agreement. It attributes the change to the agreement salesperson and displays increases, decreases and unchanged totals. The exact scope, reference evidence, decision on the report output and comparison formula are in the [full-stack contract](INCREMENTAL_SALES_FULL_STACK_CONTRACT_FREEZE.md).

| Contract | Reconciled implementation |
| --- | --- |
| Search | Optional inclusive booking pickup dates and an optional scoped pickup branch. The complete result uses presentation paging through the shared grid. |
| Results | Salesperson, booking number, agreement number, booking total, agreement total, difference and percentage change match the row DTO's fields. Totals and change are derived by the server from the same response population. |
| Scope | Existing tenant/live and whole-document branch scopes apply to booking pickup and drop-off and to the agreement's vehicle branch. The options and report endpoints use Read; Print and Export apply independent output grants with Read as a prerequisite. |
| Outputs | Shared report state and print session prepare the complete result using the successful search's filters. The workbook includes the results and criteria. Money uses the shared exact grid formatting in the workbook. |
| Guide | `incremental-sales-topic.ts` is connected to the Reports guide at `/UserGuide/reports`, with the filter controls, amount basis, linkage, permission-dependent output and report limit in both languages. |
| Data and mappings | The query projects existing values directly. There are no AutoMapper, persisted-field, migration or data changes. |
| Speed and layout | One bounded joined read plus base currency and selected-branch validation. The existing unique source-booking index supports the join. Branch options use a scoped direct read. SQL plans and timings remain pending. Existing shared components own layout, loading, lifecycle and output. |

Discovery, contract, report read, route integration and reconciliation apply. CRUD and mutation phases do not apply. Speed's charge-specific calculation and employee grouping rules were not supplied by the retained server evidence. The Sigma report lists agreements ordered by salesperson and shows the total difference for the result set.

## Verification

Source compared across the frontend, backend and documents in their owning repositories. The recipe drift check passed before use.

- Angular development build completed with `ng build --configuration development --output-path ../.codex-build/incremental-sales-web`. Scoped `ngc --noEmit` via the task's compiler configuration passed on the final report template, authorization registry, guide and locales.
- The Server API compiled in Release as a project reference of `dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj -c Release --no-restore --filter FullyQualifiedName~IncrementalSalesReportTests -v quiet`. The targeted run passed 11 of 11 cases. It checks inclusive boundaries, missing or reversed dates, signed exact amounts, the zero baseline, weighted totals, booking pickup and drop-off and agreement branch scope, and the Read/Print/Export grants.
- ESLint passed on the 12 changed frontend TypeScript and HTML files. The PrimeNG metadata validator accepted the DatePicker, Checkbox and Select inputs. The app-owned DatePicker directive was checked by Angular compilation. [DatePicker](https://primeng.dev/datepicker) · [Checkbox](https://primeng.dev/checkbox) · [Select](https://primeng.dev/select)
- The Incremental Sales route policy case passed in isolated Jasmine using the repository's installed bundler and Angular compiler. The CLI invocation with a single spec include widened TypeScript compilation to unrelated specs and failed before running a test. The first errors came from the Balance Sheet and Depreciation fixtures (`statement` and `depreciationEntryId`).

Pending owner acceptance: search with a populated linked booking and agreement under a restricted role, compare the displayed and exported totals, preview multi-page print in Arabic and English, and measure the query on the experimental SQL Server. No browser/application verification or database writes were performed. No subagents were used for this single shared-contract implementation.

## Suggested commits

- Angular: `feat(reports): add incremental sales screen and outputs`
- Backend: `feat(reports): compare source bookings with rental agreement sales`
- Documentation: `docs(reports): record incremental sales decisions and verification`
