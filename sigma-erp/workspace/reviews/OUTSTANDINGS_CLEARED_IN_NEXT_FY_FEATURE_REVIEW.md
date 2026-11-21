# Outstandings cleared in next fiscal year — feature review

| Status | Owner verification pending |
| --- | --- |
| Implemented — source-only | yes |

## Manifest

- Owner request and source evidence: two screenshots, one of the report filter and detail columns (666.PNG), one of the footer and final detail rows (777.PNG). The selected fiscal year, Search/refresh, Excel, ten columns and Allocated Amount footer are visible. The screenshot totals and allocations are sample values.
- Canonical shape: UI07 read-only report and BE pattern 5. See the [contract](OUTSTANDINGS_CLEARED_IN_NEXT_FY_CONTRACT_FREEZE.md) and [implementation plan](OUTSTANDINGS_CLEARED_IN_NEXT_FY_MAINTENANCE_EVOLUTION_PLAN.md) for approved references, decisions and data fields.
- Applied phases: discovery, contract freeze, report read/grid/output, route and permission integration, and source reconciliation. Editor, domain action and migration phases do not apply.

## Reconciliation

| Concern | Source evidence | Result |
| --- | --- | --- |
| Entry and access | `sidebar-menu-data.ts` now points to `reports.routes.ts` lazy entry for `OutstandingsClearedComponent`. `route-access-policy.ts` requires report Read and the existing Fiscal Year select grant. The API action catalog, export prerequisite and WholeDocument mode apply at the server. | Matched in source |
| Reference coverage | Speed report entry 59, controller C1027 and route R0418 establish FY selection, explicit run, the row totals and Excel. The captured client includes signs on historical amounts and lacks the server computation. Sigma reads the positive paired amounts its posting owners write. | Matched user actions and display fields. Historical negative-amount semantics unresolved in Speed evidence. |
| Dataset and amounts | `OutstandingsClearedReportService.ReadAsync` resolves the two fiscal periods and base currency before a SQL-shaped join of tenant- and branch-visible allocations, posted receipts, vouchers, ledger lines and customers. The result is complete and ordered, with one row for each matching effective allocation. `OutstandingsClearedRowVm` contains precisely the ten grid fields described in the contract, and the report owns the decimal footer total. | Matched in source |
| Filter, loading and cancellation | A required reactive fiscal-year ID uses the existing Fiscal Year select data. `createReportReadState` owns applied-filter lifetime, request cancellation, access changes, initial option and report loading, and failure recovery. The lookup uses the existing service's direct read path, and financial output is queried afresh. | Matched in source |
| Grid, translation and output | ReportPage, FeatureTitle, ReportActions and DataTable own the screen layout. Rows and footer use exact money and aligned numeric columns. Header-only, empty, loading and failure states are separate. Export fetches the complete applied dataset across local pages, includes the footer, and embeds the fiscal periods and currency in a Criteria worksheet. | Matched in source |
| Shared reuse | The report state treats Print as an optional operation. Existing consumers that declare the requirement retain their current Print path. | Shared owner used in place |
| In-app guide | `outstandings-cleared-topic.ts` in the Reports guide covers the year choice, inclusion of partial receipts, full-results total, Excel access, and missing following year. | English and Arabic source present |
| Persistence | Existing journal and receipt models supply the data directly. | No AutoMapper profile, migration, or write operation |

Voucher-number source reconciliation found that the generated journal receives its own sequence from `JournalVoucherResolver`. The row shows the corresponding invoice or payment number when that visible document can be resolved by journal, customer and date. An effective journal supplies its own number when the document has no visible number. The voucher and receipt dates retain the posting-document basis in the frozen contract.

## Verification

| Check | Outcome |
| --- | --- |
| Source | Reviewed the scoped Angular, server and documentation diffs. Checked new files for trailing whitespace and conflict markers. |
| Angular build | The development bundle command was interrupted under workstation memory pressure. The report entry and imported templates passed `ngc -p <temporary scoped configuration>` using project settings. |
| Angular test | The Karma invocation was interrupted under the same memory pressure. The added report route case passed in the project's Jasmine 5 core using a Node/esbuild bundle of the original spec. |
| Angular lint and controls | `node ./node_modules/eslint/bin/eslint.js <13 scoped TypeScript and HTML files>` passed. PrimeNG validated the Select bindings used in the report template. |
| Workspace .NET | The initial filtered test build failed with three compiler errors in the separate, untracked `AmortizationReportService.cs`. An archive of the committed backend plus the report's scoped edits provides the isolated build and test environment. |
| Isolated .NET | The test build compiled `SiGma.ServerAPI` and its project references successfully, with existing warnings outside the report. The filtered `dotnet test` for `SiGma.BranchAccess.Tests` passed eight cases. Six are the new report dataset and endpoint authorization cases. Two are existing relational tests covering whole-journal branch scope and tenant isolation. The report data case uses an in-memory administrator fixture because the provider does not materialize raw SQL branch ownership projections. |

The server command was `dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj --no-restore --filter "FullyQualifiedName~OutstandingsClearedReportTests|FullyQualifiedName~Whole_journal_checks_unfiltered_children_and_direct_child_reads_cannot_reveal_a_partial_document|FullyQualifiedName~Tenant_admin_can_read_all_company_branches_but_no_other_company" --verbosity minimal -m:1 -p:UseSharedCompilation=false -p:RunAnalyzers=false`.

## Pending acceptance

The report uses the current company base currency. The selected fiscal year's posted invoice and payment dates determine the original vouchers, and the next configured year's receipt dates determine the settlement window. The selected tenant's real results and agreement with expected business data still need owner verification.

Capture representative SQL duration and result counts after a realistic fiscal-year search. The query filters both periods in the database, uses existing allocation and line foreign keys and materializes one DTO per matching allocation without a query per row. No index or migration is proposed without a measured plan.

From Reports, open the report, select a year with known receipts and compare the results and Excel footer across local pages. Verify the missing-following-year message and a report reader without the Export grant. Check the fiscal year control and horizontal scrolling in both languages and at narrow widths.

## Suggested commit messages

| Repository | Message |
| --- | --- |
| SiGmaAngularFrontEnd | `feat(reports): add next-fiscal-year settlement report` |
| SigmaBackend | `feat(reports): query cross-year receipt allocations` |
| sigma-erp | `docs(reports): freeze next-fiscal-year settlement contract` |

The root agent implemented and reconciled the report directly, applying the same contract to the server and Angular slices. Work stayed within scoped source, builds, linters and tests.
