| Status | Implemented — source-only |
|---|---|
| Owner verification pending | yes |

# Amortization current state

The voucher workspace owns monthly preparation, schedule management, draft run saving, approval and journal linkage. Its [domain/API contract](AMORTIZATION_DOMAIN_API_CONTRACT_FREEZE.md) and [access contract](Authorization/AMORTIZATION_ACCESS_ADOPTION_CONTRACT_FREEZE.md) remain in force.

The 2026-11-20 request for the screenshot-based Amortization Report adds a separate read-only surface under Reports → Finance & Expenses. See the [report review and owner checks](AMORTIZATION_REPORT_FEATURE_REVIEW.md) and [report contract](AMORTIZATION_REPORT_READ_CONTRACT_FREEZE.md) for the date/account filter, posted-amount formulas and Excel behavior.

The 2026-11-21 follow-up presents Summary and Detail as workspace tabs. The
account selector includes configured prepaid source accounts before any
schedule exists. The amended contract and follow-up review record these
decisions.

For the voucher workflow, open “Evidence of final producer and consumer” in [the full review](AMORTIZATION_FULL_STACK_REVIEW.md) using the actual heading “أدلة المنتج والمستهلك النهائية”. For report verification, start with “Owner acceptance” in the report review.

The [December 7 comparison of Speed custom plan vouchers and monthly execution](AMORTIZATION_FULL_STACK_REVIEW.md#speed-plan-vouchers-and-monthly-runs--2026-12-07) identifies the missing plan document and dated installments. Two pages under one Amortization menu group are recommended for decision. The existing contract still governs the delivered voucher workspace.

The owner subsequently approved implementation. The [custom plans contract](AMORTIZATION_CUSTOM_PLANS_DOMAIN_API_CONTRACT_FREEZE.md)
covers the new voucher register, plan editor, and dated installments used by
the monthly workspace. See the implementation reconciliation in the
[full review](AMORTIZATION_FULL_STACK_REVIEW.md#custom-plan-implementation).

The owner confirmed the separate custom plan page and requested only two
visible tabs on the first monthly page. See the contract's presentation
amendment for the Regular and Custom layout and its retained batch links.

The owner confirmed on December 7 that regular coverage starts on or after the funding document date. The [group corrections contract](JOURNALS_AND_ADJUSTMENTS_CORRECTIONS_CONTRACT_FREEZE.md) records that boundary, exact source amounts in the non-financial picker, the current-month register default, and the bilingual guide corrections. The experimental tenant had no live plans, schedules or runs at review. See the [implementation reconciliation](JOURNALS_AND_ADJUSTMENTS_FULL_STACK_REVIEW.md#implementation-reconciliation) for verification.
