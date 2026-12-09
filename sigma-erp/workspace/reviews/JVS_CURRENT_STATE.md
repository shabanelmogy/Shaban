| Item | Value |
|---|---|
| Status | Draft |
| Owner verification pending | yes |

# Journal Vouchers current state

The December 7 [group review](JOURNALS_AND_ADJUSTMENTS_FULL_STACK_REVIEW.md#stored-data-reconciliation) traced the register, editor, manual decisions, source-owned journals, allocations and downstream report selection. All 66 live experimental headers in subscription 1007 had lines and balanced debits/credits. Twenty-three non-void posted headers still carry Pending. Trace source and decision history before any correction. No application or data change was made.

The [domain contract](JVS_DOMAIN_API_CONTRACT_FREEZE.md), [access contract](Authorization/JOURNAL_ACCESS_ADOPTION_CONTRACT_FREEZE.md) and [exact-money reads](CURRENCY_JOURNAL_READS_CONTRACT_FREEZE.md) remain in force. See [implementation reconciliation](JVS_IMPLEMENTATION_FINAL_RECONCILIATION.md) for the earlier editor and journal dialog work and [group coverage](JOURNALS_AND_ADJUSTMENTS_FULL_STACK_REVIEW.md#journey-contracts-and-review-coverage) for current verification boundaries.

The [current currency editor contract](CURRENCY_JOURNAL_DRAFT_CONTRACT_FREEZE.md#owner-correction--one-voucher-date-2026-12-08) explains the single Date field and the automatic rate lookup.
