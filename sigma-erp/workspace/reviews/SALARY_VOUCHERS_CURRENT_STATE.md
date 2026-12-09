| Item | Value |
|---|---|
| Status | Draft |
| Owner verification pending | yes |

# Salary Vouchers current state

The main route reuses the HR payroll-run list for Payroll, Leave Salary and Final Settlement. The historical manual register is read-only, with creation redirected and service mutation overrides rejecting writes. The [earlier contract](SALARY_VOUCHERS_DOMAIN_API_CONTRACT_FREEZE.md) describes historical CRUD before this restriction. The [feature review](SALARY_VOUCHERS_FEATURE_REVIEW.md) records the C1/C2 payout recovery implementation.

The December 7 [group review](JOURNALS_AND_ADJUSTMENTS_FULL_STACK_REVIEW.md#stored-data-reconciliation) found two live unpaid payroll runs and three distinct historical references in experimental subscription 1007. Neither current revision had an accounting journal. Positive partial payment, repeat payment, void, branch denial and visual acceptance remain pending. No payroll records or code changed.
