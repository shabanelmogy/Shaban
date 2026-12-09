| Field | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Latest review | 2026-12-07 |

# Reports menu from entry through close

[Final reconciliation](REPORTS_MENU_ENTRY_TO_CLOSE_CORRECTIONS_FINAL_RECONCILIATION.md) and the [frozen corrections contract](REPORTS_MENU_ENTRY_TO_CLOSE_CORRECTIONS_CONTRACT_FREEZE.md) cover the implementation. The [full review](REPORTS_MENU_ENTRY_TO_CLOSE_FULL_STACK_REVIEW.md) includes the route and HTTP inventory for 67 business menu leaves, 59 report screens, the upstream document flow, and the month and year close owners.

- The branch profit/loss query now excludes the annual closing journal and retains signed operating reversals for the applied dates. The bilingual guide documents the rule.
- Experimental subscription 1007 has two historically closed years with no posted annual closing journal. All twelve 2025 period rows belong to FY 2024. The FY 2026 sample has AED 17,205 of revenue without either line or journal branch. Keep that company-to-branch scope difference separate from the closing-journal defect.
- Download Description is now one of eight Soon leaves. Its former link to the chart of accounts is removed. The [fines integration plan](FINES_TOLLS_INTEGRATION_MAINTENANCE_EVOLUTION_PLAN.md) covers delivery of the separate operation.
- Ten Angular report screens bind to shared state directly. The receipt and refund report variants call their shared selectors directly. Hosted application checks, SQL Server timings and live output acceptance remain pending.
