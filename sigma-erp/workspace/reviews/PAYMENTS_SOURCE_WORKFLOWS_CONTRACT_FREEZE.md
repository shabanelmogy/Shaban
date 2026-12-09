# Payments source workflow entry points

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Date | 2026-12-04 |
| Scope | Wire the Payment screen to the approved payroll, deposit refund and bill allocation owners. |

## Decisions and sequence

The supplied payment screenshots show payroll selection, a Deposit Refund list value and current supplier allocations. Use the source-owned writers already implemented in Sigma. Separate entries next to ordinary creation show where the user selects the source document. The existing ordinary Payment editor and its method contract continue to govern independent customer and supplier drafts.

1. Payment links Salary Payment to `/ProcessedPayrolls` when this route and the existing PayrollRuns.Get and PayrollDisbursement.Get capabilities are available. The destination selects the approved payroll or final settlement and uses its approved payment dialog with its existing write grants.
2. Payment links Deposit Refund to `/CustomerDeposit` when this route and CustomerDeposit.RefundDeposit are available. Customer Deposit adds the Refund row action to its source-owned screen, behind the existing RefundDeposit permission, view/search and the needed read prerequisites. The action uses the existing POST `CustomerDeposit/Refund/{depositId}` with `{ amount, date, paymentMethodId, bankId, notes }`. Use current available amount and source branch from ActionContext, extending that read only for consumed fields if needed. Use normal exact money input and validate maximum on server. Select an eligible method from PaymentMethod/payment-options and an active Bank for transfer. The existing refund owner validates source, balance, configured accounts and branch and writes the journal and refund event. Preserve its selected-bank posting behavior. Show current form/route progress and block duplicate or dirty exit through the shared editor and confirmation owners.
3. Supplier Payment can save per-bill settlement amounts with the draft, as requested by the owner. The draft records intent without reserving a balance. Native Payment approval revalidates the operator's Bill grants and the selected invoices, then posts the payment and calls the existing Bill allocator under the same transaction. The posted payment and all planned amounts commit together. Use the same supplier, branch and base currency. The normal Bill allocation action remains available for the approved payment's unallocated balance. Preserve existing block-and-review rules for undoing posted allocations.

The UI09 source action reference is Workshop Job close-job. Use the existing Customer Deposit list and its action-dialog shell for refunds, and approved reference shared controls. Extend the owning bilingual guide topics. The source workflows are actionable routes. They do not add synthetic Payment Purpose values or introduce a combined grid projection for other source aggregates.

## Supplier allocation schema verification

On 2026-12-05, the hosted ERP development database `SQL5106.site4now.net / db_a82a9c_sigmaoperations1` recorded SQL error 207 in the Payment details read for subscription 1007. The applied baseline was `20261204180817_AddPaymentPostingLines`. The migration `20261205160500_AddSupplierPaymentAllocations` was applied through its reviewed SQL equivalent, adding the nullable `Payment.SupplierAllocationsJson` column and the EF history entry in one transaction. Existing payment data was preserved. A scoped read after the migration returned two pending supplier payments and zero saved allocation payloads for subscription 1007. An authenticated Edit request still needs runtime verification once the local API is available.

## Pending accounting choices

The remaining create variants require the posting contract for petty cash and general/staff, the supplier advance account and its settlement owner, the stock movement owner, or the staff advance/loan receivable owner. A separate customer and supplier choice is confirmed whenever both roles are eligible. The final report must track these independently from the verified source workflow links.

## 2026-12-08 Supplier Payment row allocation

The owner requested Allocation from the Supplier Payment row menu and confirmed both eligible Bills and JVs as targets. Speed list controller C1379 and allocation controller C1220 confirm the separate action on a saved voucher, editable allocation amounts, export, and remaining amount. Sigma uses UI09 and the shared editor dialog. `Payment.View` and transaction access to the payment branch govern both `GET` and `POST Payment/{id}/supplier-allocation`. Each option also requires View and Allocate on its own resource (`Bill` or `JournalVoucher`).

The source is an approved, non-voided, independently posted Supplier Payment in the base currency. Targets are approved bills or approved, posted, non-voided manual JV credit lines with positive available capacity under the same supplier, branch, currency and payable account. Exclude opening, revaluation and generated journals. The chooser distinguishes posted allocations from capacity after pending debit-note holds against bills. Booking ID uses the stored JV line JobId when present, as in the existing Journal allocation read. Save accepts one Bill ID or Journal Detail ID per row, exact amounts and the observed remaining payment balance. The Bill allocator keeps its existing write path. The shared allocation lock also governs exact paired JV line writes from this action. A failure rolls back the entire batch. Allocation adds settlement links without creating or changing posted journals.

### Supplier Payment allocation presentation

| Concern | Canonical reference | Source conformance |
|---|---|---|
| Modal and balances | UI13 Document Allocation, Credit Note and Debit Note Allocation | The shared editor dialog shows the payment number in its subtitle and keeps the footer fixed. A payment, allocated and remaining balance summary appears above Open documents. The empty result uses the compact Close dialog. |
| Document toolbar | UI13 Document Allocation, Debit Note Allocation | All eligible documents appear initially. The local All, Bills and Journal vouchers filter narrows the table and Excel export. Totals and Save still cover all entered amounts. |
| Table and amount entry | UI14 Document allocation in Lines, Credit Note and Debit Note Allocation | Shared sticky-header editable collection table and `appNumericFocus`. Each row reserves and associates its own amount error, and the dialog shows the payment total limit above the documents. The Already Allocated cell and export use exact money. If its display value is missing, derive it from the server's original amount and due balance, independently of pending holds and edits. |

Visual acceptance remains pending in the running application.
