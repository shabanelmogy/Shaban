| Field | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Latest review | 2026-12-06 |

# Stock reports current state

The eight Stock reports share StockReportPage and StockReportsService. The latest cross-module audit is [Stock from data entry to close](STOCK_MENU_FULL_STACK_REVIEW.md). It identified a mixed-currency amount total in the two purchasing reports, a branch/time ambiguity in the return report's inferred issue reference and the effect of later voids on historical period quantities. The current contract uses posted opening cost for valuation, positive outstanding PO quantities for pending receipts and gross issues for parts movement.

The [report domain/API contract](STOCK_REPORTS_DOMAIN_API_CONTRACT_FREEZE.md) owns filters, projections, complete output, report opening behaviour and known valuation proxies. The [branch-balance contract](STOCK_BRANCH_BALANCE_CONTRACT_FREEZE.md) and [report access contract](Authorization/STOCK_REPORTS_ACCESS_ADOPTION_CONTRACT_FREEZE.md) cover branch movements and report access. The [full report history](STOCK_REPORTS_FEATURE_REVIEW.md) contains the ordered column reconciliation, November reference comparison, cache and loading evidence, and the Parts Moving filter follow-up.

The [authorized correction](STOCK_MENU_CORRECTIONS_CONTRACT_FREEZE.md) adds per-currency purchase totals, restricts inferred return references to matching branch and effective time, and represents dated stock voids in the reversal period. The [implementation reconciliation](STOCK_MENU_FULL_STACK_REVIEW.md#authorized-corrections--2026-12-06) records the verification boundary. Owner acceptance includes two branches, two document currencies, print/Excel output and a prior-period rerun after a later void.
