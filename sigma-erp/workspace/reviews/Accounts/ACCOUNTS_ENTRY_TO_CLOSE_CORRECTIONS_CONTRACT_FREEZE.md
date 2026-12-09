# Accounts entry-to-close corrections

| Field | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Date | 2026-12-06 |

The owner requires monthly close before annual close, authorizes the corrections from the [review](ACCOUNTS_ENTRY_TO_CLOSE_FULL_STACK_REVIEW.md), and chooses whole-month fiscal year boundaries. I2 in the journal decision sheet governs the annual earnings transfer. Existing screen shapes, routes, payloads and permissions apply.

| Workstream | Frozen behavior |
|---|---|
| Opening balances | The shared server period owner guards generated-journal replacements including empty replacements. Validate the batch date and any existing journal period before changes, and check original and destination when batch sync re-dates an existing journal. Include period closure among server state locks and display the reason in both languages. Preserve existing version, transaction, allocation and reset policy. |
| Fiscal year dates and action | The writer accepts first day through last day of calendar months, within the month-close service's existing 1900–2100 range, and keeps the no-overlap rule. Date defaults and editor feedback use the same rule. List Close candidate uses the company-wide oldest completed open year regardless of the grid filter. Keep the action available to inspect blockers. Preflight and final eligibility require one live Closed record under the selected year for every month it covers, with a localized failure and the number of missing or open months. The final check stays in the serializable close transaction. Reading the months of a closed year shows the saved state. |
| Earnings journal | In that transaction, close the residual base-currency ledger balances on income and expense accounts into the configured analytical retained earnings account. Use live posted nonvoid journal lines of the same tenant and year through the fiscal dates. Carry effective branch and cost-center dimensions through both sides. A year with no residual lines can close without a zero journal. Use the existing generated ClosingJV type and number owner. The programmatic year-end entry is restricted to annual close on the final fiscal date after monthly closure. Persist the journal and Closed transition atomically. Repeated requests cannot add another journal. |
| Reporting | Include all instants of the selected end day in the five dated reports; month report endpoints include the whole final day. Use exact fiscal bounds and the selected fiscal year for Budget Variance actuals. Earnings reports and Budget Variance exclude ClosingJV from operating results. Ledger and Trial Balance include the journal. Balance sheets retain posted-plus-residual earnings and cash flow retains its ClosingJV exclusion. Preserve filters, dimensions, effective-state rules and outputs. |
| Month accrual | Keep the existing eligible agreement, invoice and run selection and advance-billing behavior. Require continuous interval coverage over the earned interval when no approved run exists. Merge the coverage logically using sorted starts, overlaps and adjacent endpoints. |
| Shared owners | Simplify the four duplicate opening editor access checks and remove the eight redundant opening-list overrides after checking inherited route/permission metadata. Retain specialised payload and authorization overrides. Synchronize the Accounts guide. |
| Data | Preserve closed historical years and recorded month state. The development tax advance posted with an unapproved journal requires source/history evidence before any stored-state repair. Do not bulk approve or retroactively mark months Closed. No model change is required for the calendar-window decision or the existing ClosingJV subtype. |

Close must fail atomically on a missing retained earnings link with nonzero residual balances, invalid accounting inputs, or unresolved monthly readiness. Test negative and positive transitions, stale preflight after month reopening, final-day reports, and report treatment of closing movements. Browser and full-suite acceptance require a separate request.
