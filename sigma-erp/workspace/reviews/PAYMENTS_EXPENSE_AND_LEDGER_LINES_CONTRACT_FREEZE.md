# Payments expense and ledger lines

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Date | 2026-12-04 |

The owner accepted the proposed petty-cash journal and decided that General and Staff Payment post the selected method as a credit equal to the difference between the entered debits and credits. The owner previously requested separate customer and supplier petty cash types.

## Owner amendment on the type selector

The latest screenshot specifies one Payment Type dropdown in the reference order. Petty Cash Expense Payment and Stock Purchase Payment (For Job) each appear once. After selecting either type, the Customer and Supplier radios choose the party role and the corresponding filtered lookup. Changing the role clears the selected party and dependent lines. The two structured petty-cash codes still preserve and validate the selected role in the backend. The stock choice exposes its party role and remains gated for saving until its movement owner is decided.

The owner subsequently specified Customer as the default whenever selecting a
payment type opens the Party Type radios. The operator still selects the actual
customer record. Opening a saved payment restores its recorded role. Cap the
voucher Date field at 10rem so the existing responsive grid can shrink it on
narrow screens.

Add PaymentPurpose numeric values PettyCashCustomer = 3, PettyCashSupplier = 4, GeneralPayment = 5, StaffPayment = 6. Keep the independent method family and the existing 1 and 2 codes. PettyCashCustomer uses a customer header, PettyCashSupplier a supplier, General has no header party, and Staff uses a Staff partner. The UI and server enforce these roles. Preserve the Pending/Approve/Unapprove/Void and original journal ownership rules. These four types use base currency.

New conditional full snapshot `postingLines` accepts a nullable line `id` (new or an owned saved line), `accountId`, optional `partnerId` for the account sub-lookup, optional `jobId`, and nullable `description`. Use `debit` and `credit` as exact JSON decimal strings for ledger lines. Each ledger line is one-sided and positive, and total debits must exceed total credits. Staff rows may have no sub-lookup selection as shown. General and Staff write a method credit for the exact positive difference.

Expense lines instead carry exact JSON decimal string `amount`, optional `supplierBillNo`, `supplierBillDate` and `taxSupplierId`. Positive net expenses debit their selected posting account. Tax follows the existing verified purchase supplier policy. Default the tax supplier from the supplier-purpose header. When paying a customer, the optional actual supplier identifies the VAT treatment, and absent supplier evidence gives zero tax. Require supporting bill number and date for positive input tax. Snapshot effective rate and allocated tax amount per row using the shared document tax owner. Debit Tax Paid and credit the payment method for the gross. Read returns persisted `taxAmount` and `taxRate` alongside the snapshot lines; the client never writes tax amounts or rates. Validate same-tenant accessible references and applicable posting account rules. Keep the reference's job, account sub-lookup and supporting bill fields.

The draft editor previews tax and gross using the existing `Supplier/TaxRate`
read and `allocateDocumentTaxTexts`. The preview uses the line supplier first,
then the supplier-only header fallback, and treats a missing supplier as a zero
rate. The `Supplier.GetTaxRate` grant governs the supplier-rate preview. The
editor explains unavailable previews and offers retry after failed reads.
View displays the stored amounts. Save remains the authoritative calculation.

For these four types the server maintains one dated, positive aggregate amount row equal to the gross or debit-credit difference so established cash/banking consumers retain their amount semantics. Client sends `paymentDetails: []` and `postingLines` when creating/editing them. Customer and Supplier ordinary drafts continue sending positive dated amount rows and no posting lines. Detail returns the positive aggregate amount row and the ledger or expense rows. Validate full snapshots, preserve saved line IDs, clear former child lines when switching type, and use existing aggregate locks. Journal action guards must recognize all approved shapes and still reject shared, posted-for-edit, allocated, or unrelated journals.

Implement the backend model, validation and accounting and the Angular editor in parallel after this freeze. Root owns the integrated migration and verification. No historical classification or data backfill. Supplier Advance, Stock Purchase (For Job), and staff originating advance/loan require their own source and accounting decisions.
