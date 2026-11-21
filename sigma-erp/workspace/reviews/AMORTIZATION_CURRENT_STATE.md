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
