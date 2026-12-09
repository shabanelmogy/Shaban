| Field | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Date | 2026-12-07 |

# Reports entry-to-close corrections

Implementation follows the owner's request to apply the confirmed findings of the [full review](REPORTS_MENU_ENTRY_TO_CLOSE_FULL_STACK_REVIEW.md). Speed chapter 16 and dated section 23 provided the reference journey in that review. Screen 38 identifies the fines operation behind Download Description. Sigma's fiscal-year writer and operating income query own the closing rule. The pinned Odoo material covers rental pickup and return.

| Concern | Contract and conformance evidence |
|---|---|
| Operating profit/loss | Screen 07, UI20/21, BE17. Follow the annual-transfer rule in AccountReportHelper.BuildIncomeJournalQuery within the existing ReportEffects journal query. Exclude ClosingJV from both revenue and expense. Keep ordinary reversals, inclusive effective dates, line-or-header branch ownership, authorized zero-activity branches, exact currencies, and backend totals. |
| Grid and output | The existing branch/revenue/expense/profit-loss columns map to Branch/Revenue/Expense/ProfitLoss in ProfitLossBranchesReportRowVm. BranchId is the row key. Dates, currency, precision and summary travel in the same response. Use the existing authorized snapshot for both output actions. The bilingual report topic explains the annual transfer and branch attribution. |
| Menu | UI1 sidebar and UI26 access. Mark Download Description with the same Soon metadata as Surcharge Variance under Finance & Expenses. Remove its link to Accounts. MenuCatalogService owns projection, visibility and shortcuts. The existing chart-of-accounts route retains its own menu entry and permissions. Delivering the fines operation requires the separately approved integration. |
| Angular report actions | Master5/03 and the direct bindings already used by MonthEndLeaseOutstanding. Bind the ten affected report templates directly to the existing state Search, Print and Excel commands. Delete unused loadOptions wrappers. Update component specs that called the forwarded methods. Preserve shared request, cancel, lookup, error and permission behavior. |
| Collection selectors | The four private adapters listed in the review forward directly to CollectionReportSourceQueries with the same unit of work and cancellation. Call those selectors directly and preserve all report predicates. No change to endpoint grants, route/API contracts, schema or AutoMapper. |
| Experimental data | Preserve the historic close records under the [Accounts reconciliation](Accounts/ACCOUNTS_ENTRY_TO_CLOSE_CORRECTIONS_FINAL_RECONCILIATION.md). Reassigning the 2025 records to the closed 2025 year still leaves eleven months without validated closure and cannot prove approval history. Existing unassigned ledger lines need source-document attribution to support a branch rewrite. Prepare validation scenarios in isolated test fixtures. No migration or hosted data write is required by these fixes. |

Verify the report before and after a last-day operating-account transfer, including the last month and an ordinary reversal. Check the menu's disabled state and shortcut exclusion, the routed report action callers, changed-file lint and affected builds. Verify the final diff against the known unrelated working-tree changes. Hosted application acceptance and SQL timing remain separate.
