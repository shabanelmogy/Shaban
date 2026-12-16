| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |

# Journal Vouchers current state

[December 13](JVS_END_TO_END_FULL_STACK_REVIEW.md#implementation-verification) covered the register, editor, decisions and settlement. Bill reservations reduce both capacities. JV refreshes balances, retains decimal text and asks before using a held deposit to create a receipt and post a journal. The shared allocation header respects document rules. Generic openings work both ways with the staff restriction. The owner still needs to reconcile the older opening rule.

API build passed with 13 unrelated warnings. Angular build, scoped lint, 90 Angular and 14 JV backend tests passed. An isolated build excluded RequiredExecutionBranchMigrationTests.cs because the standard test project cannot resolve `updateauth`. Live SQL, concurrency, role walkthroughs and visual output remain pending. No schema or history changes. October evidence remains historical.

The December 7 [group review](JOURNALS_AND_ADJUSTMENTS_FULL_STACK_REVIEW.md#stored-data-reconciliation) traced the register, editor, manual decisions, source-owned journals, allocations and downstream report selection. All 66 live experimental headers in subscription 1007 had lines and balanced debits/credits. Twenty-three non-void posted headers still carry Pending. Trace source and decision history before any correction. No code or data changes.

The [domain contract](JVS_DOMAIN_API_CONTRACT_FREEZE.md), [access contract](Authorization/JOURNAL_ACCESS_ADOPTION_CONTRACT_FREEZE.md) and [exact-money reads](CURRENCY_JOURNAL_READS_CONTRACT_FREEZE.md) remain in force. See [implementation reconciliation](JVS_IMPLEMENTATION_FINAL_RECONCILIATION.md) for the earlier editor and journal dialog work and [group coverage](JOURNALS_AND_ADJUSTMENTS_FULL_STACK_REVIEW.md#journey-contracts-and-review-coverage) for current verification boundaries.

The [current currency editor contract](CURRENCY_JOURNAL_DRAFT_CONTRACT_FREEZE.md#owner-correction--one-voucher-date-2026-12-08) explains the single Date field and the automatic rate lookup.

| Register filter | UI reference and shared owner | Requested presentation |
|---|---|---|
| Date range and branch | UI4 main tracks and UI17 range picker, Workshop Job list with FilterPanel and appDatePicker | Use a 220px date track for both dates and Clear on wide panels. Give the optional branch 1.5 shares of the flexible space. |
| Posting group | UI4 advanced projection, Workshop Job list with FilterPanel | Move the existing control into More filters and include it in the active filter count. |
| Voided only | UI4 check fields, FilterPanel mixed-grid control alignment | Use the native checkbox and its associated label so the shared styles center both beside the other advanced controls. |

## Create New JV line layout

| Request | Reference and shared owner | Decision |
|---|---|---|
| Widen Account in Create only | UI14 and UI16, Workshop Job editor template, `EditableCollectionTableColumn.width` | In `details.component.ts`, allocate 22% to Account, 13% to Sub Lookup, 12% to Job and 13% to Branch. Keep Description at 14% and Debit and Credit at 13% each. Retain the shared table's stacked layout and the existing Edit and View widths. |
| Show longer account names in the open Create list | UI14 and UI16, Workshop Job item selector, PrimeNG Select `panelStyle` | Give the body-appended Account panel a 480px minimum, capped at the viewport width minus 24px. Keep the closed field sized by the column and preserve Edit and View. |
| Show the cost center for a default or a requirement | UI14 and UI16, JV `centerPicker`, `AccountService.GetPostingSelectAsync` and `JournalVoucherResolver` | In Create, show the line picker for either condition. Select an available default, allow another center and require a selection only when the account requires it. Clear the previous choice when switching accounts. Apply the same rule to CSV rows. |
