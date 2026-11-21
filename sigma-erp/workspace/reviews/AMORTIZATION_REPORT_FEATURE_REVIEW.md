| Status | Implemented — source-only |
|---|---|
| Owner verification pending | yes |

# Amortization Report review and reconciliation

The [implementation plan](AMORTIZATION_REPORT_MAINTENANCE_EVOLUTION_PLAN.md) records the screenshot and reference review. The [frozen read contract](AMORTIZATION_REPORT_READ_CONTRACT_FREEZE.md) records the requested and inferred behavior. The standalone report fills the date, prepaid-account, Search, Summary, Detail and Excel gaps while leaving the voucher workspace as the posting owner. Fiscal-year reporting and posting operations are outside the captured report.

## Source reconciliation

| Area | Final disposition |
|---|---|
| Route and guide | `/Reports/AmortizationReport` loads the standalone screen. The Finance & Expenses menu and bilingual reporting guide link to it. |
| Filters and states | Current-month default, inclusive range, optional scoped prepaid account, explicit Search, separate incomplete-input, empty, not-run and error states. Shared request owner clears results when filters, access or session context change. |
| Grid and export contract | Summary columns are account, principal, prior, period and pending. Detail adds source voucher number, voucher date, vehicle, coverage start and coverage end. Transport IDs support stable rendering. The workbook uses those columns and the complete arrays from the same read contract and records the applied criteria. |
| Data and amounts | `AmortizationReportService` reads live tenant-scoped schedules, chart and posting state. It buckets posted amounts by accounting date in the database. Summary is grouped from the complete bounded detail snapshot. Amounts use the shared exact decimal transport and money formatter. The read has no AutoMapper or schema changes. |
| Permissions | The three authenticated endpoints participate in the existing whole-document branch rules and the permission catalogue. Options maps to Read. Export requires both Read and Export. An inaccessible prior reserved movement blocks the result instead of reducing the reported amortized amount. |
| Shared owners | `appReportPage`, `appReportActions`, `app-data-table`, `createReportReadState`, date helpers and workbook export are reused. No new shared wrapper was required. |
| Load and query | Options is a context-owned direct read. The report and export use direct uncached financial reads. The detail query aggregates actual movements per schedule in SQL, uses a 2,001-row probe for the 2,000-row limit, and creates the summary from the projected details. Account validation and base currency are bounded scalar reads. Existing schedule and run-line indexes are retained. SQL Server plan and timing evidence are pending. |

## Verification evidence

- Source review covered the backend, Angular and documentation diffs. The CRLF-aware Git whitespace check, bilingual label check, recipe drift check and book reference check passed.
- Build of `SiGma.Business` and `SiGma.ServerAPI` succeeded as dependencies of the scoped test invocation. Existing compiler warnings remain. The Angular development application bundle succeeded in 168 seconds with a single build worker and source maps disabled. The focused Angular compiler invocation also passed for the component and template.
- The standard .NET test command compiled application dependencies but could not compile an unrelated Sales Performance report spec due to its reference to `SalesPerformanceRowVm.EndDate`. A temporary MSBuild target in the build artifacts excluded that spec from test compilation. No repository test was edited. The isolated InMemory report scenario passed, 1 of 1, covering account deduplication, tenant isolation, exact period bucketing, draft/void exclusions, account selection and invalid dates.
- The standard Angular test config included unrelated broken specs. A temporary TypeScript config listed the test bootstrap and the report route spec. ChromeHeadless passed 1 of 1, covering reader access, denial of export-only access and the first-allowed-route fallback.
- Changed-file ESLint passed, 12 source files and no diagnostics.

```powershell
dotnet test SigmaBackend/tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj --filter FullyQualifiedName~AmortizationReportTests --artifacts-path .codex-build/amortization-report-dotnet --no-restore -m:1 -p:BuildProjectReferences=false "-p:CustomAfterMicrosoftCommonTargets=$isolatedTarget"
node --max-old-space-size=2200 SiGmaAngularFrontEnd/node_modules/@angular/compiler-cli/bundles/src/bin/ngc.js -p .codex-build/amortization-report-angular/tsconfig.json
node --max-old-space-size=3800 node_modules/@angular/cli/bin/ng.js build --configuration=development --no-progress --source-map=false --output-path=../.codex-build/amortization-report-web
node node_modules/@angular/cli/bin/ng.js test --watch=false --browsers=ChromeHeadless --ts-config=../.codex-build/amortization-report-angular/tsconfig.spec.json --include=src/app/modules/Reports/AmortizationReport/amortization-report-route.spec.ts
node node_modules/eslint/bin/eslint.js src/app/modules/Reports/AmortizationReport src/app/modules/UserGuide/content/amortization-report-topic.ts src/app/modules/UserGuide/content/reports-guide.ts src/app/modules/i18n/vocabs/amortization-report.ts src/app/modules/i18n/vocabs/en.ts src/app/modules/i18n/vocabs/ar.ts src/app/modules/Reports/reports.routes.ts src/app/modules/shared/authorization/route-access-policy.ts src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts
```

The isolated target is `.codex-build/amortization-report-dotnet/AmortizationReportTestScope.targets`. Run the Angular build, Karma and ESLint commands from the Angular repository. The successful Angular CLI invocations set `NG_BUILD_MAX_WORKERS=1`. The report has no schema delta. Independent implementation delegation was unnecessary after the linked reader, output and access contract was frozen.

| Repository | Suggested commit |
|---|---|
| Angular | `feat(reports): add the amortization report page` |
| Backend | `feat(reports): report posted prepaid amortization` |
| Documentation | `docs(reports): record the amortization report contract` |

## Owner acceptance

Open the report with a Read grant and run it against a month with two prepaid schedules on the same account. Confirm one summary row and both details. Compare prior and period amounts with their respective approved, posted journals; confirm void or draft runs do not count. Repeat with a single account and test Excel with both grants. For a branch-restricted user, test local and mixed-branch runs and confirm the whole-document boundary. Verify both languages, viewport scrolling and worksheet contents in the application.

## 2026-11-21 follow-up

The shared workspace tab component presents Summary first and keeps Detail
mounted. The selected tab labels its result panel, and the existing report
frame owns scrolling. Selecting a tab resets the frame without requesting
data again. The full-report Excel action names the output scope and continues
to include both sections and the applied filters.

The empty selector reproduced because its query required a visible saved
schedule. The report now also joins the prepaid expense configuration to
eligible posting accounts. A configured account with no matching schedule
is selectable and yields an empty report. The same query validates the chosen
account, and the existing schedule query still determines report membership.
The Speed controller declares a prepaid account lookup. Sigma's voucher
service and Link Accounts model establish the source and destination IDs.
The bilingual guide explains both changes.

UI20 topic `20/04` owns the rule for reports with distinct aggregate and
detail tables. Recipe regeneration kept the relevant packets in sync. The
shared tab pattern from Statement of Account supplies presentation; the
Amortization Report contract owns its complete workbook and configured
account choices.

The two scoped Karma specs passed with the temporary report-only TypeScript
configuration. The two `AmortizationReportTests` passed in the existing
isolated .NET test invocation. The new specs first reproduced the missing
tabs and missing configured account. The Angular development bundle passed
with the previous build flags and output path
`.codex-build/amortization-report-tabs-web`. The backend Business and
ServerAPI builds passed with existing warnings. Changed-file ESLint passed for the
report directory, vocabulary and guide. Browser acceptance for the running
ERP and SQL Server validation remain pending.

Suggested commits:

- Angular `refactor(reports): show amortization results in tabs`
- Backend `fix(reports): include linked prepaid accounts in amortization filters`
- Documentation `docs(reports): require distinct summary and detail tabs`
