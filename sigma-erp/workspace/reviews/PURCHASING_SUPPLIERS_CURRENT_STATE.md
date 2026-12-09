| Field | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Latest round | 2026-12-07, implementation of the five confirmed purchasing findings |

# Purchasing and Suppliers current state

Start with the [December findings and transition tables](PURCHASING_SUPPLIERS_FULL_STACK_REVIEW.md#2026-12-07-end-to-end-review), the [frozen correction contract](PURCHASING_SUPPLIERS_FINDINGS_CONTRACT_FREEZE.md) and the [implementation reconciliation](PURCHASING_SUPPLIERS_FULL_STACK_REVIEW.md#2026-12-07-confirmed-findings-implementation). Application and SQL performance acceptance remain pending.

- The approval save accepts the native Bill writer's two posting outputs on the matching saved line. Source totals, quantities and other reviewed inputs remain guarded. Verify a new positive and zero-total bill in an open period.
- The approval workspace reports Voided for canceled Bills, receipts and returns. Return list exposes the void flag separately, sends the selected sort before paging, and retries failed filter lookups via the shared cache.
- The return source reader groups capacity once, with narrower create, edit and approval queries. The bilingual Return topic describes list sorting, source lookup retry and the void flag.
- Enabled purchasing policies gate a separate native decision. Native approval, human approval levels, receiving, billing and settlement have distinct writers and readers. The five types include Bill in finance and the other four in procurement.
- Read-only evidence for experimental tenant 1007 includes a live PO policy, three completed PO runs, no GRN-linked bill line and no goods-return line. The review records count and currency-snapshot limits per screen. No posted effect was exercised.

Use the [unified lifecycle](PURCHASING_UNIFIED_APPROVAL_DOMAIN_API_CONTRACT_FREEZE.md), [partial GRN billing](PURCHASING_PARTIAL_GRN_BILLING_DOMAIN_API_CONTRACT_FREEZE.md), [goods return and credit](PURCHASE_RETURN_GOODS_CONTRACT_FREEZE.md), and [currency selection](CURRENCY_PURCHASING_SELECTION_CONTRACT_FREEZE.md) contracts with the current approval engine and the latest applicable amendments. The [Supplier master and reports](SUPPLIERS_CURRENT_STATE.md) have their own review.
