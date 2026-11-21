# Debitor Reconciliation Report — review and reconciliation

| Status | Implemented — source-only |
| --- | --- |
| Owner verification pending | yes |

## Manifest

| Item | Evidence and result |
| --- | --- |
| Request and screenshot | On 2026-11-21 the owner asked “راجع التقرير وظبط المطلوب” and supplied `b.PNG` (B1). The image identifies the Reports screen, a calendar range, Search/Refresh, Excel, Print, both balance lines, the debit and credit groups and their totals. It shows a single-day empty-movement example and does not show populated group labels. A role, build and source database cannot be established from the image. |
| Speed guide and explanation | The dated `2026-10-27/Speed_Analysis_Guide.md` section 16 covers screen/search/report concepts and contains no exact report explanation. The dated sidebar report screen 63 identifies the menu, field and declared service. |
| Speed code cycle | The 2026-10-28 R0529 route and C0989 controller expose the range, inclusive local-day endpoints, direct POST service proxy, rendering at two decimal places and full table export. The retained template evidence identifies the date range. A direct capture returned 403, and no report server formula or populated groups were available. |
| Odoo complement | Pinned Odoo 19 customer-invoices documentation, Reporting → Partner Ledger, supports a ledger view of customer balances. No report-specific group taxonomy or matching Speed calculation was found. |
| Original gap | The Sigma sidebar link pointed to `/Account`. The source contained no dedicated report route, screen or API. |
| Adopted shapes | UI 07 with the Statement of Account and Trial Balance report owners. BE pattern 5 with existing receivables selection, effect-read journal branches and the Financial Number Policy. |
| Decisions in force | [Implementation plan](DEBITOR_RECONCILIATION_MAINTENANCE_EVOLUTION_PLAN.md) · [Frozen report contract](DEBITOR_RECONCILIATION_FULL_STACK_CONTRACT_FREEZE.md). The current-month default comes from UI17. Voucher-type grouping is a reviewer decision under the owner's standing rule. |
| Scope and phases | Discovery, domain/API, read/grid and outputs, integration, reconciliation. Detail writes and domain transitions are inapplicable. The existing in-app guide reader consumes the bilingual Reports topic. |

## Source reconciliation

| Concern | Source evidence and disposition |
| --- | --- |
| Navigation and access | The sidebar and `reports.routes.ts` now point to `/Reports/DebitorReconciliation`. RouteAccessPolicy maps Read and can select the route for a report-only user. The API action catalog publishes Read, Print and Export, and prerequisites pair each output with Read. The branch filter uses ReportEffects for all three reads and preserves the journal-line branch boundary. No grants were assigned. |
| Search and applied context | The current month is prefilled in the shared range picker. Required, complete, ordered dates are validated before Search. Single-day queries include both calendar endpoints. Dates and currency from the response label the applied output. Edits and access revision changes invalidate published results and pending outputs through the shared report state. |
| UI owners | ReportPage, FeatureTitle, ReportActions, DatePickerDirective and one report document frame. The typed grid columns are `label` and `amount`. Two complete in-period groups use shared table footers. Shared summary cards show the ledger balance magnitude and Dr/Cr direction. A placeholder grid keeps the columns mounted before Search and during errors. |
| Ledger and exact amounts | QueryReport covers groups, account links, currency, partner, voucher and detail. Opening uses pre-period posted non-void customer receivable lines. Voucher groups use posted base amounts through the end date. Separate totals and closing are calculated by the backend. Response converters preserve money as exact decimal text, including zero and large values. No mapper, CRUD ListVM, persistence, or accounting write is involved. |
| Cache and loading | No option lookups or reference cache. The only screen network operation is the requested fresh Read, Print or Export. `createReportReadState` owns the page loader and covers failed envelopes, HTTP errors, access/session changes and in-flight cancellation. The tables have no independent spinner. |
| Printing and Excel | Shared print session rechecks the output grant and renders the whole prepared document. Excel uses the same applied query and exports both balance amounts, the complete debit/credit groups, totals and criteria. |
| Performance | Each run has one bounded currency lookup, one existence check for customer receivable account mappings and one aggregate query over visible ledger rows. The result groups pre-period movement once and in-period movements by the enum. Existing journal-detail foreign keys support joins. No measured latency or SQL execution plan is available, so no new index was introduced. |
| User Guide | `debitor-reconciliation-topic.ts` is registered in `reports-guide.ts` and opens through `/UserGuide/reports`. Both locales cover navigation, dates, opening and closing balances, voucher groups, zero activity, outputs and access. |

## Verification

- Packet drift and documentation references passed (`Generate-SigmaRecipes.ps1 -Check`, `Check-BookReferences.ps1`).
- Scoped source diffs reviewed in the frontend, backend and documentation repositories. The focused independent source audit found no material issue. PrimeNG metadata accepted the DatePicker inputs. The app-owned `appDatePicker` directive is validated by Angular compilation.
- `dotnet build SiGma.ServerAPI/SiGma.ServerAPI.csproj --artifacts-path <isolated-output> --no-restore --verbosity quiet` succeeded with zero errors and 15 warnings in out-of-scope files. The isolated output avoids DLLs held by the running API process.
- `npm run build -- --configuration=development --source-map=false --output-path=../.codex-build/debitor-angular` succeeded. The report template also passed `ngc -p ../.codex-build/debitor/tsconfig.angular-spec.json --noEmit`.
- The scoped Angular suite passed 3 of 3 transport cases with `ng test --watch=false --browsers=ChromeHeadless --ts-config=../.codex-build/debitor/tsconfig.angular-spec.json --include=src/app/modules/Reports/DebitorReconciliation/*.spec.ts`. ESLint passed all 12 changed TypeScript and HTML files.
- The ordinary targeted test commands reached unrelated compilation errors. The backend error referenced `ReadMonthEndAsync` in `AgreementOutstandingInvoiceReportTests.cs`; the Angular spec configuration included unrelated invalid fixtures in Accounts, Assets, Equipment Rental and Vouchers. Temporary build configuration under `.codex-build/debitor` scopes the retries without editing project test configuration or unrelated specs.
- The scoped backend suite passed 9 of 9 with `dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj --artifacts-path <isolated-output> --no-restore -m:1 -p:BuildProjectReferences=false -p:CustomAfterMicrosoftCommonTargets=<isolated-output>/ScopedTests.targets --filter FullyQualifiedName~DebitorReconciliationReportTests`. The calculation fixture binds the same `Admin` role as the production current-access owner. The eight authorization cases exercise the real permission filter; the accounting case uses EF InMemory for persisted fixtures.

## Owner acceptance

In an authorized representative tenant, run a day with both debits and credits, including a same-day late entry. Compare opening and closing with the customer receivable ledger for the same visible branches. Run a quiet day and verify both balances and zero totals. Check the template, print preview and Excel in both locales. Verify a restricted-branch user and measure the grouped SQL query on representative history. The accounting implementation uses current customer-group account links as the existing statement does.

Suggested commits:

- Frontend: `Add Debitor Reconciliation report screen`
- Backend: `Add Debitor Reconciliation ledger report API`
- Documentation: `Document Debitor Reconciliation report contract and verification`
