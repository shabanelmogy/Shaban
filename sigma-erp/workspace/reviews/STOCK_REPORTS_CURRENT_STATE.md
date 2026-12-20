| Field | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Latest review | 2026-12-19 · return reference only |

# Stock reports current state

The eight Stock reports share StockReportPage and StockReportsService. The latest cross-module audit is [Stock from data entry to close](STOCK_MENU_FULL_STACK_REVIEW.md). It identified a mixed-currency amount total in the two purchasing reports, a branch/time ambiguity in the return report's inferred issue reference and the effect of later voids on historical period quantities. The current contract uses posted opening cost for valuation, positive outstanding PO quantities for pending receipts and gross issues for parts movement.

The [report domain/API contract](STOCK_REPORTS_DOMAIN_API_CONTRACT_FREEZE.md) owns filters, projections, complete output, report opening behaviour and known valuation proxies. The [branch-balance contract](STOCK_BRANCH_BALANCE_CONTRACT_FREEZE.md) and [report access contract](Authorization/STOCK_REPORTS_ACCESS_ADOPTION_CONTRACT_FREEZE.md) cover branch movements and report access. The [full report history](STOCK_REPORTS_FEATURE_REVIEW.md) contains the ordered column reconciliation, November reference comparison, cache and loading evidence, and the Parts Moving filter follow-up.

The [authorized correction](STOCK_MENU_CORRECTIONS_CONTRACT_FREEZE.md) adds per-currency purchase totals, restricts inferred return references to matching branch and effective time, and represents dated stock voids in the reversal period. The [implementation reconciliation](STOCK_MENU_FULL_STACK_REVIEW.md#authorized-corrections--2026-12-06) records the verification boundary. Owner acceptance includes two branches, two document currencies, print/Excel output and a prior-period rerun after a later void.

The [phase-four period check](SystemAudit/PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#opening-cutoff) limits the Detailed report’s opening cost to posted, nonvoid journals dated through the last selected day. A later journal date cannot reprice an earlier period. A journal posted later with a date inside the period can still affect it. Summary and undated requests use all eligible openings. The report still uses opening cost pending D26.

The [phase-four return check](SystemAudit/PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#workshop-return-source) also excludes zero or negative issue quantities and issue documents dated after the return day. Effective time still determines which eligible issue appears first and which returns are in the reporting period. The inferred document number cannot identify the [cost allocation](SystemAudit/PHASE_FOUR_MOVING_AVERAGE_DESIGN.md#return-source). Only this slice received local SQL checks in Z4-21. Hosted and owner acceptance remain pending.
