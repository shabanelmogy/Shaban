| Field | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Date | 2026-12-07 |

# Reports entry-to-close corrections reconciliation

The [frozen corrections contract](REPORTS_MENU_ENTRY_TO_CLOSE_CORRECTIONS_CONTRACT_FREEZE.md) follows the [source and data review](REPORTS_MENU_ENTRY_TO_CLOSE_FULL_STACK_REVIEW.md). Discovery reused the reference comparison from that review. Implementation followed the report read path, menu integration and final reconciliation. Report editing and domain transitions were outside the implementation slice.

| Concern | Final source |
|---|---|
| Report period and operational result | BusinessReportsService filters ClosingJV out of the posted, nonvoid journal source before joining revenue and expense lines. Operating journals, including reversals, contribute with their saved sign under the existing half-open calendar-day range. This follows AccountReportHelper.BuildIncomeJournalQuery while retaining the report's scoped journal source. |
| Output and grants | The existing API returns BranchId, Branch, Revenue, Expense and ProfitLoss with the applied period, currency, precision and summary. BranchId remains the row key. The table, print and Excel consume the accepted result in the existing report. Read permission and tenant/branch scope continue through the existing endpoint, route access policy and QueryReport. |
| Navigation | Download Description is a disabled Soon entry with no route or shortcut. The actual Chart of Accounts remains under Accounts. MenuCatalogService uses the same eligibility path as Surcharge Variance. The standalone fines action stays in its deferred integration plan. |
| Shared owners | Thirty Angular template bindings now call the shared report-state operations directly. Removed those thirty one-call methods and two unused loadOptions wrappers across ten components. Five component specs follow the revised callers. Replaced four private server adapters with direct calls to the existing CollectionReportSourceQueries in both data and options paths. Test coverage uses the shared payment selector. No new component, API, DTO, mapper, schema, migration or index. |
| In-app guide | /UserGuide/reports in reports-guide.ts explains disabled entries. Its branch-profit-loss-topic.ts explains the closing transfer and ordinary reversals in both languages. |
| Data decisions | Preserved the reviewed experimental history for FY 2024 and FY 2025. Their recorded flags cannot establish approval and posting history. Read-only checks on the previously verified experimental catalog, subscription 1007, traced the AED 17,205 difference. Four rental and six limousine journals carry AED 15,495 and AED 302 respectively and have no live linked invoice. Six miscellaneous invoice journals carry AED 1,408 and their linked invoices also lack a branch. This evidence supplies no valid branch assignment. No stored rows were written. |
| Read performance | The closing subtype predicate remains in the grouped SQL read. The flow still retrieves the currency and one grouped P&L result. Collection selectors use the same queries and scope. Create, edit and delete performance does not apply to these reports. SQL Server plan and latency measurements are pending. |

## Owner acceptance

Run the same full-year and last-month branch P&L immediately before and after a successful nonzero annual close in a prepared test company. Compare grid, print and Excel with the same dates and session. Reconcile an ordinary reversal and a branch-limited role. Verify that Download Description displays Soon in its permitted group and that the Accounts entry opens the chart of accounts.

## Verification

- Source: reviewed the scoped Angular, .NET and documentation diffs. Checked all thirty changed template calls against the prior bindings. The menu has one Chart of Accounts destination and Download Description has no URL. Verified document links and whitespace. The packet check passed for all eight packets. Review and integration were performed in this chat.
- Builds: `dotnet build SiGma.Business/SiGma.Business.csproj --no-restore -m:1 --verbosity quiet` passed with zero warnings and zero errors. Angular AOT passed with `ngc --noEmit -p tsconfig.codex-reports-menu-build.json` using 15 explicit compilation roots and a temporary config extending tsconfig.app.json.
- Angular tests and lint: `ng test --watch=false --browsers=ChromeHeadless --ts-config=tsconfig.codex-reports-menu-verification.json` with explicit affected report and menu includes passed all 64 tests. The menu regression failed before the fix because the button still linked to Accounts. ESLint passed for all 29 changed TypeScript and HTML files. Both temporary configurations were removed.
- .NET regression: the branch P&L test returned zero revenue after a posted closing transfer before the fix, where 90 was expected. After the fix it preserved the annual operating result and the December reversal. The separate SQLite fiscal-close specification produced one posted annual transfer with the effective branch and cost center.
- .NET scoped run: `dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj --no-restore -m:1 --filter <affected tests>` covered 28 unique cases across BranchProfitLossTests, CollectionReportTests, CollectionRefundReportTests, CollectionRefundDetailReportTests, CustomerCollectionReportTests and the fiscal-close transfer case. Across targeted retries, 26 passed. Report fixtures now attach the persisted request, provide required account and method codes and populate the approval actor. The SQLite close fixture includes the empty asset source required by the current close checks.
- Restricted collection acceptance: `Companywide_structural_probes_do_not_remove_the_published_receipt_or_payment_branch_scope` and `Restricted_branch_rows_and_options_exclude_hidden_financial_vouchers` still return an empty set under EF InMemory. Their restricted queries require JournalVoucherBranchOwnershipEdge, a keyless ToSqlQuery projection executed by the relational provider. The separate SQLite case `Report_effects_preserve_permitted_lines_from_mixed_journals_without_including_other_tenants` passed. It covers the shared journal scope. The two report-specific scenarios still require a relational fixture or an authorized application check.
- Hosted data: used read-only SQL on `SQL5106.site4now.net / db_a82a9c_sigmaoperations1` for subscription 1007. The selection used live 2026 posted revenue legs without either branch, then matched live invoice and branch rows by the saved journal link. Application acceptance remains pending. No migrations, external mail, full-suite run, commit or deployment were executed.

Suggested commits by repository:

- Backend: `fix(reports): preserve branch operating profit after fiscal close`
- Angular: `fix(reports): disable the pending fines description entry`
- Documentation: `docs(reports): reconcile entry-to-close corrections`
