| Status | Owner verification pending |
|---|---|
| Implemented — source-only | yes |

# Revenue Analysis report

The Reports → Sales & Revenue → Revenue Analysis entry previously opened the Accounts screen. It now points to `/Reports/RevenueAnalysis`. The new Angular report and API are reconciled against the [frozen feature contract](REVENUE_ANALYSIS_CONTRACT_FREEZE.md). Discovery and freeze covered the screenshot, Speed Chapter 16 and explanation catalog, Speed 2026-10-28 screen 55 (R0523, C1043, template field bindings), and the pinned Odoo rental and invoice concepts.

| Area | Source reconciliation |
|---|---|
| Shape and ownership | Tier L, UI07 and BE17. Reused Statement of Account / Trial Balance report conventions through shared ReportPage, ReportActions, DataTable footer, report read/print state and workbook formatter. No independent grid, loader, cache or print owner. |
| Filters and outputs | Three screenshot filters, current-month default per UI17/UI20, explicit validated Search, complete result with local presentation paging, complete Print and Excel using the applied filter snapshot. The screen uses a wide shared grid. Print uses the shared flow grid without fixed column widths. |
| Column and DTO parity | Vehicle type (`vehicleTypeName`), server-declared ordered money columns (`chargeKeys` mapped to `amounts[key]`), and `total`. The English and Arabic column dictionaries follow the backend keys. The fixed total uses server-provided exact values through the same columns. Fine principal appears when sourced. |
| Calculation | Uses nonvoid rental contract charge values and logged toll/fine amounts before tax and discount. Start date scopes contractual charges, event occurrence scopes tolls and fines. Excludes included charges, fuel, complimentary contract charges and duplicated deferred fine/toll placeholders. The server checks base currency and returns a localized failure for foreign/unavailable billing context. Speed server amount and date calculations remain unverified. |
| Access and request lifetime | Report-read route plus API catalogue Read, Print and Export operations. Options uses Read, and Print and Export require Read as a prerequisite. The server uses branch visibility and tenant/deletion filters. Request state cancels stale responses and output on filter/session/access change. Filter lookups are direct, scoped to the current report context. |
| Backend | Explicit GET controller, isolated service/interface and typed response projections. No AutoMapper, mutations, schema change, or data backfill. Source data is aggregated by type and charge in two set-based queries. Success always contains the complete report. The group guard fails with a localized result on excessive results. The existing event index orders by tenant, agreement and invoice ahead of occurrence. Check the execution plan before considering a date-led index and its write/storage cost. |
| Guide | `UserGuide/content/revenue-analysis-topic.ts` is registered under the existing Reports guide at `/UserGuide/reports`. It covers permissions, filters, displayed amounts, date attribution, and Print/Excel. English and Arabic are present. |

Discovery, contract, read grid, route integration and source reconciliation apply. Detail/write and domain-action phases are outside this read-only document workflow. No agents were delegated before or after freeze. Scoped changes in shared registries are limited to this report alongside parallel work on other reports.

## Source owners

- Angular: `Reports/RevenueAnalysis/`, `reports.routes.ts`, sidebar and route access registries, `tsconfig.app.json`, both vocabularies, and the Reports guide registration.
- API: `RevenueAnalysisReportService`, `IRevenueAnalysisReportService`, `RevenueAnalysisReportsController`, report ViewModels, branch operations and prerequisites, bilingual API messages and scoped report/permission tests.

## Owner verification

Open the report with a role granted Read and test rows that include selected contract charges, Salik, Darb and fines. Confirm date cutoffs and visible branches, reconcile every charge column and the grand total, then compare screen, print preview and workbook with the same applied filters. Confirm keyboard traversal, right-to-left layout, light/dark themes and the wide table's print legibility. Capture a SQL plan and measure a representative date range on the development database.

## Executed verification

- Source: reviewed scoped frontend, backend and documentation diffs. The bilingual charge keys matched the 26 API keys in order. Both API messages were present once in each resource. Packet drift check passed all eight packets.
- Angular: `ngc -p .codex-build/revenue-analysis-ui-check/tsconfig.json` compiled the report, template and guide with no errors. ESLint passed the 11 affected Angular source and template files. The supplementary whole-application bundle was stopped after the scoped compilation passed.
- Backend: `dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj --filter FullyQualifiedName~RevenueAnalysis` built the API and test project in an isolated output directory and passed all 13 cases. Three cases cover calculation, filters, branch visibility and zero amounts. Ten cases cover the permission catalogue and operation prerequisites. The run reported existing warnings outside the changed files.
- PrimeNG component metadata could not be fetched because the MCP server timed out during startup. The installed Angular component usage and the established report controls were checked through the scoped compiler.

## Suggested commit messages

- Angular: `feat(reports): add the revenue analysis charge matrix`
- Backend: `feat(reports): aggregate rental charges for revenue analysis`
- Documentation: `docs(reports): record the revenue analysis contract and reconciliation`

## Follow-up on the report layout

The owner's `123.PNG` showed a large gap above the populated grid and the literal currency code `string` on screen. A direct child of the report's column flex panel used the filter strip's `flex: 1 1 320px` context class, which gave that paragraph a share of the grid's height. UI20's report-shell rules place the charge scope in the shared title subtitle. The Angular template now uses that subtitle on screen. Print and Excel still include the server-supplied currency and charge basis in their criteria. The screenshot does not establish a replacement currency code for the company.

The scoped template check failed before the change and passed after it. The scoped Angular compiler and ESLint for the changed template passed. The change affects layout only. Browser acceptance checks that the grid starts immediately below the filters after Search.

## Follow-up on column filters

The report explicitly disabled filtering on every column. The owner's follow-up asked about the missing menus. Removing the opt-outs adopts the shared UI6 column menus with text filtering for vehicle type and exact numeric filtering for each charge and the row total. The shared table filters the complete report locally before paging. The footer, print and Excel retain the full result for the top-level search criteria, as specified by UI6. The bilingual guide explains both scopes.

The scoped source check failed before the fix and passed afterward. The report and guide compiled with the scoped Angular compiler. Owner visual acceptance covers opening a header menu, applying and clearing a rule, and checking the report total and complete outputs.

Suggested follow-up commits

- Angular: `fix(reports): enable revenue analysis column filters`
- Documentation: `docs(reports): record revenue analysis column filtering`
