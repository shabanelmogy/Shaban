# Lease current state

| Item | Value |
|---|---|
| Status | Draft |
| Owner verification pending | yes |
| Latest cycle review | 2026-12-06 |
| Current implementation contract | [Lease close and billing corrections](Lease/LEASE_CLOSE_AND_BILLING_CORRECTIONS_CONTRACT_FREEZE.md) |
| Supplemental billing contract | [Supplemental lease invoices](Lease/LEASE_SUPPLEMENTAL_INVOICE_CONTRACT_FREEZE.md) |
| Entry-to-close corrections | [December 6 corrections](Lease/LEASE_ENTRY_TO_CLOSE_CORRECTIONS_CONTRACT_FREEZE.md) |

The [entry-to-close review](Lease/LEASE_ENTRY_TO_CLOSE_FULL_STACK_REVIEW.md) identified same-month closing amounts, required rent selection, extension coverage and linked quotation customer consistency. The December 6 contract records their source corrections. The voucher decision for late manual charges is open. The [December 4 review](Lease/LEASE_END_TO_END_FULL_STACK_REVIEW.md) records the preceding cycle and its later corrections.

The source supports standalone and master-linked opening, two quotation approval stages, periodic invoice generation and operational close. The correction round implements reason-scoped early-termination fees, the close preview, ThirtyDays proration, transactional standalone opening, and provenance for removing unbilled close fees on reopen. The supplemental invoice path creates a draft for late closing fees linked to a posted original. Billing History shows posted invoice receivables, drafts and pending supplemental fees separately. Negative adjustments follow existing finance approval. Both Lease migrations were applied and verified on the experimental ERP database on 2026-12-04.

Feature contracts remain under [LeaseAgreement](LeaseAgreement/LEASE_AGREEMENT_CONTRACT_FREEZE.md), [deposit](LEASE_AGREEMENT_DEPOSIT_CONTRACT_FREEZE.md), [agreement access](Authorization/LEASE_AGREEMENT_ACCESS_CONTRACT_FREEZE.md) and [quotation](LEASE_QUOTATION_FEATURE_REVIEW.md). The [October audit](LEASE_FULL_STACK_REVIEW.md) and [subsequent fixes](LEASE_CONFIRMED_FIXES_RECONCILIATION.md) record earlier evidence. Application runtime, financial reconciliation against actual documents and concurrent opening are pending.

For quotation-specific decisions start with [the quotation state](LEASE_QUOTATION_CURRENT_STATE.md).
