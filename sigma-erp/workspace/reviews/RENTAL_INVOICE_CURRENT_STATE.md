# Rental invoice current state

| Field | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Latest round | 2026-12-16, rental void and rebilling decision |

[Owner decision and tests](SystemAudit/PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-03) supersede the earlier reservation wording. Eligible rental void releases the period and supplementary charges. Each source may appear on only one live invoice. Historical rows and the flagged journal remain. Unapproval keeps sources reserved. This decision does not override settlement or allocation locks.

Read [Rental to invoice](Rental/RENTAL_TO_INVOICE_FULL_STACK_REVIEW.md) for the currently wired paths, competing settlement and periodic sources, late supplementary charges, priority findings and owner checks. Regular generation saves a source-linked draft and reserves its rows. Final invoice approval posts. A positive return settlement also produces a draft, with the settlement remaining Approved until that invoice posts.

Contracts in force include [rental generation](RENTAL_INVOICE_GENERATION_API_CONTRACT_FREEZE.md), [customer billing](RENTAL_CUSTOMER_BILLING_POLICY_CONTRACT_FREEZE.md), [document currency selection](CURRENCY_DOCUMENT_SELECTION_CONTRACT_FREEZE.md) and the later implementation decisions in [unified approval](UNIFIED_INVOICE_APPROVAL_FEATURE_REVIEW.md). The source currency is base even if the partner has a different default. [Historical invoice review](RENTAL_INVOICE_FEATURE_REVIEW.md) and [generation reconciliation](RENTAL_INVOICE_GENERATION_FINAL_RECONCILIATION.md) retain dated evidence.

The source distinguishes both payer settlement invoices from periodic history. Supplementary events stay eligible after settlement and fully covered driver-only agreements no longer require an empty customer period. A two-invoice settlement resolves after both drafts are approved and posted. See the [first corrections](Rental/RENTAL_TO_INVOICE_CORRECTIONS_CONTRACT_FREEZE.md) and [signed pricing and payer settlement](Rental/RENTAL_PRICE_AND_PAYER_SETTLEMENT_CONTRACT_FREEZE.md).
