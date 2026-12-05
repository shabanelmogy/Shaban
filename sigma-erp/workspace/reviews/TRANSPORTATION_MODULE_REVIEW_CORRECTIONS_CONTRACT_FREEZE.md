# Transportation review corrections

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Date | 2026-12-04 |

The scheduled collection in agreement detail and its update is a full snapshot of scheduled rows. Extra rows retain their own Trip Sheet workflow and are outside reconciliation. Use BE14 tracked reconciliation and the existing agreement write lock.

The detail response exposes the same billing-term lock that protects Update. The shared dialog shows the verified start, customer and rates as read-only, and retains the saved payload values. No amendment state is introduced.

Speed C1140 serializes the agreement end through the close day's final instant. Sigma's existing saved effective date is used as the inclusive end in the shared scheduled-occurrence reader. Historical extra rows remain individually dated. The source does not settle rejection or special billing for recorded extras outside the contract.

Apply due-read narrowing by a completed billing month and exact agreement number before the size checks. Keep complete selection within the applied result and reuse calendar month input, shared FilterPanel and existing batch generation. Carry the invoice's posting status on visible existing due rows and successful generation outcomes. Use the saved journal rather than a client inference. Report posted extra trips from the saved charge identity and a live posted journal. An active draft remains a reservation.

Describe standalone transaction items according to their current screen. The editor stores the purchase-order GUID, unit price and tax. A required parent would need a separate decision about the transaction/order relationship.

Sequence: check representative agreement regressions, update the backend contracts and reads, update the existing Angular editors and generation template, then reconcile translations, guide, scoped builds and lint. The previous full-stack review owns the reference evidence. Zero-rate eligibility, billed treatment of recorded extras outside the agreement and required transaction-parent ownership remain open.
