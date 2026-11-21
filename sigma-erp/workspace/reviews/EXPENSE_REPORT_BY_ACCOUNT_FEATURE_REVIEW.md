# Expense Report By Account — implementation review

| Field | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |

## Finding and scope

The Finance & Expenses menu item used the correct bilingual title but navigated to /Account, the chart of accounts. No exact report screen or endpoint was present. The supplied image identified the report and the visible requirements. The maintenance plan and report freeze record the evidence, decisions, and exclusions.

Discovery, contract freeze, backend read, report UI, route integration and source reconciliation apply. Editor, document actions and migrations are inapplicable because the report reads existing records and cannot mutate them. No AutoMapper profile is needed for explicit aggregate projections.

## Reconciliation

| Requirement | Result |
|---|---|
| Date Range and Supplier | Current month runs on initialization. One inclusive date range and an optional searchable supplier. Options contain suppliers with visible documents, including inactive suppliers. Options and results reload in the current access context. |
| Supplier, Total Bills, Bills Amount, Total Payments, Payments Amount | Typed grid matches SupplierName, BillCount, BillsAmount, PaymentCount, PaymentsAmount in that order, with SupplierId as the row key. The backend uses posted, non-void source journals and counts approved zero bills using saved approval and total when such bills have no journal. |
| Complete totals | Server sends exact money strings and integer counts. The shared table uses one footer row. Amounts are shown in base currency without client arithmetic. |
| Search, Print and Excel | All three operations use the same full report query; Print and Export require their own grants plus Read. The grid and print session show all matching suppliers. The Excel export uses shared column formatting and includes one total row. |
| Layout, state and guide | Shared report shell, title, table, action strip, date directive, page loader, in-app guide and related context cleanup. Bilingual topic in the existing Reports guide. Empty, not-run and failed reads have distinct feedback. No shared component changes. |
| Access and cancellation | Lazy Reports route and sidebar current-access policy use the report Read key. MVC attributes enforce report permissions and Read prerequisites. QueryReport and existing EF filters apply tenant, soft-delete and branch scope. The shared report state retires results on filter/session/access changes and prepares authorized print output. |
| Query and performance | At most one supplier-existence validation, one base-currency read and two database-grouped activity reads. No per-supplier reads, pagination calls, raw entry payload or reference-cache opt-in. Existing journal and document mappings are reused. Query plan, index sufficiency and timings are pending on a verified database. No index or schema change proposed without measured evidence. |

## Verification

| Target | Evidence |
|---|---|
| Angular compilation | `ngc -p ../.codex-build/expense-report-by-account.tsconfig.app.json` completed successfully for the report component, template, and dependencies. The broader development bundle job was stopped when concurrent builds exhausted available memory. |
| Angular tests | Four report service cases passed under Karma/ChromeHeadless with the isolated `expense-report-by-account.tsconfig.spec.json` and a file-specific `--include`. The default spec configuration type-checked unrelated fixtures with existing errors, including BalanceSheet and Assets. |
| .NET build | The filtered test build compiled `SiGma.ServerAPI`, its dependencies and `SiGma.BranchAccess.Tests` in isolated artifacts. The existing server process held the default output files open. |
| .NET tests | `dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj --no-restore --artifacts-path ../.codex-build/expense-report-by-account --filter FullyQualifiedName~ExpenseReportByAccount --logger "console;verbosity=normal" -p:RunAnalyzers=false` passed 13 out of 13. Four cover report logic and supplier lookup scope. Nine cover endpoint authorization. In-memory amount tests use administrator scope because journal branch ownership is provided by a SQL view. |
| Lint / PrimeNG | ESLint completed for the 12 changed TypeScript and HTML paths. The PrimeNG metadata validator accepted the Select and DatePicker bindings. Angular compilation covers Sigma's application-specific date-picker directive. |
| Source | Reviewed the scoped Angular, .NET and documentation changes. `git -c core.whitespace=cr-at-eol diff --check` and equivalent untracked-file checks found no whitespace errors in the scoped files. The recipe drift check passed for all eight packets. |
| Owner checks | Live database query behavior and timings, installed route access, responsive layout and actual print/workbook acceptance remain pending. |

The implementation reused the existing read state, table, print and authorization owners. The root agent handled all changes and reconciliation. Verification used local scoped builds and tests with isolated outputs.

## Owner acceptance

From Reports → Finance & Expenses, open Expense Report By Account with the required grant. Run a period ending on a day with activity, test one supplier and clear the filter, compare bills/payments and the footer with the underlying documents, then check Print and Excel in Arabic and English. Compare a read-only branch assignment with a broader permitted assignment. Verify (if relevant) a payment containing loan interest and an approved zero-total bill. Confirm the workbook opens and the printed output includes the last row and footer.

## Suggested commit messages

- Angular: `feat(reports): add expense report by account`
- .NET: `feat(reports): aggregate supplier bills and payments by period`
- Documentation: `docs(reviews): record expense report by account contract and verification`
