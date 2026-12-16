| Field | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Latest round | 2026-12-15 · Cutoff and mobile statement verified locally, independent review pending |

# Suppliers current state

The module contains Supplier profile (UI01 / BE13), Statement, Balances Summary and Payable Age Analysis (UI07 / BE17). See the [full-stack review](SUPPLIERS_DOCUMENTATION_REVIEW_FULL_STACK_REVIEW.md), [frozen corrections](SUPPLIERS_CONFIRMED_FIXES_CONTRACT_FREEZE.md) and [implementation reconciliation](SUPPLIERS_CONFIRMED_FIXES_FINAL_RECONCILIATION.md). Runtime acceptance is pending.

[Cycle 10](SystemAudit/PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-10) · The overview scrolls above the statement tabs. Local touch, Excel and print media checks passed.

## Contracts in force

- [Suppliers frontend/backend freeze](SUPPLIERS_FRONTEND_BACKEND_CONTRACT_FREEZE.md), with its dated amendments. Default UI paging is 15. Current balance uses eligible postings through the server's current accounting date, independently of the selected period.
- [Supplier balances signed range](SUPPLIER_BALANCES_SUMMARY_RANGE_CONTRACT_FREEZE.md). Both UI bounds are required in range mode and apply inclusively to signed period balances. An older caller that omits both bounds retains the frozen nonzero behavior.

## Latest findings and next evidence

- Profile uses the existing View/Create/Update/Delete operations and the actual modal lookup permissions.
- Payable report reads use the exact current Supplier slot. Historical inclusion after mapping replacement or deactivation remains an owner policy decision.
- Aging groups lines once. [Statement retest](SystemAudit/PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-07) · Outstanding shows unpaid items through the end date, including earlier bills and advance tax invoices. Ledger rows and movement totals retain both bounds.
- Redundant frontend forwarding methods were removed. The backend write overrides retain their domain behavior. The duplicated group existence check remains.
- SQL rehearsal, apply and fresh verification corrected 15 invalid supplier groups in experimental subscription 1007. All 35 live suppliers now have valid groups.
- Earlier interceptor, statement viewer and save loading findings were reconciled in current source. For historical context see [the October full-stack audit](SUPPLIERS_FULL_STACK_REVIEW.md).

Read **Method dispositions**, **Experimental data correction**, and **Verification and owner handoff** in the reconciliation for evidence and pending runtime checks.

For the earlier paging amendment see [the feature review](SUPPLIERS_FEATURE_REVIEW.md#later-owner-paging-amendment--2026-10-03).
Use the current contracts above for effective behavior.
