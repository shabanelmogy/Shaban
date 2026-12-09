# Rental current state

| Field | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Latest round | 2026-12-06, actual-return validation and odometer correction |

Read the [entry-to-close review](Rental/RENTAL_ENTRY_TO_CLOSE_FULL_STACK_REVIEW.md) alongside the [close corrections reconciliation](Rental/RENTAL_CLOSE_CORRECTIONS_FINAL_RECONCILIATION.md). Closing now rejects future actual returns. Reopening restores the saved pre-return odometer when the canceled return still owns the reading. The bilingual guide reflects the approved master price and the saved timesheet overtime behavior. The accounting policy for reversal after settlement, the vehicle-assignment gate and the independent collection handoff await owner decisions.

Start with the [corrections contract](Rental/RENTAL_TO_INVOICE_CORRECTIONS_CONTRACT_FREEZE.md) and [end-to-end review](Rental/RENTAL_TO_INVOICE_FULL_STACK_REVIEW.md). The agreement editor retains pending booking prefill across a failed load and applies it on the first successful response. The bilingual guide describes posting after final invoice approval.

The owner adopted the three pricing and settlement recommendations. The confirmed booking supplies the short-duration rate. The signing snapshot captures effective regular rate bands. Return settlement keeps customer and driver balances, invoices and credits separate, with explicit amounts for manual review. See [signed pricing and payer settlement](Rental/RENTAL_PRICE_AND_PAYER_SETTLEMENT_CONTRACT_FREEZE.md) for the implementation and verification.

The quotation-based workflow starts by approving the quotation, then creating and approving its Master Agreement. Open the rental agreement from the intended Master Agreement item. The rental editor also supports standalone creation and attachment to an approved Master Agreement. Only Master-linked agreements carry a quotation item as the pricing source. The editor and server lock the source and the approved unit rent. Attachment through the rental editor requires a unique matching item. Multiple matches require opening from the intended item. Price history remains deferred. See the [Master Agreement pricing contract](Rental/RENTAL_MASTER_PRICE_LOCK_CONTRACT_FREEZE.md).

Use the [core UI contract](RENTAL_CORE_UI_CONTRACT_FREEZE.md), [tariff pricing reconciliation](RENTAL_TARIFF_PRICING_FINAL_RECONCILIATION.md), [master opening and payer split](Rental/MASTER_AGREEMENT_RENTAL_OPENING_FEATURE_REVIEW.md), [settlement work](Rental/RENTAL_SETTLEMENT_MAINTENANCE_EVOLUTION_PLAN.md) and [current invoice state](RENTAL_INVOICE_CURRENT_STATE.md). The historical [feature review](RENTAL_FEATURE_REVIEW.md) retains its earlier phased findings. Compare actual source and the December 3 approval decision when older text describes immediate posting. Acceptance scenarios are recorded in the end-to-end review.
