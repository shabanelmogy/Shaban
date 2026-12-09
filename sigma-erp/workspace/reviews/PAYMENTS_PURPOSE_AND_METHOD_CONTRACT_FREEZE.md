# Payment purpose and method details

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Date | 2026-12-04 |

## Owner amendment on counterparty choices

On 2026-12-04 the owner replaced the mixed picker requirement for workflows that accept both customer and supplier payments. Such a workflow has separate Customer and Supplier payment types, each with a role-filtered lookup and matching backend validation. Petty Cash Expense Payment is the confirmed example. Switching between its types clears the selected party and values derived from it. Both types use the expense workflow once its posting contract is confirmed. The existing Customer Payment and Supplier Payment already follow this rule. The earlier mixed picker below records Speed's reference behavior.

Later on 2026-12-04 the owner refined the selector. Petty Cash Expense Payment and Stock Purchase Payment (For Job) each appear once in the Payment Type dropdown. A Customer or Supplier radio option then determines the lookup. The expense and ledger-line handoff owns the persisted purpose codes and the approved petty-cash journal.

The owner extended the Petty Cash selector pattern to ordinary Payment. Create and Edit show one Party Payment choice with Customer and Supplier radios. Customer is the default on new selection. Edit restores the saved role from the actual purpose, and switching roles clears the selected party and its draft allocations. The list retains separate Customer Payment and Supplier Payment labels and filters. The Add and Update payload retains the existing purpose codes and supplier allocation contract.

## Approved slice

The owner requests implementation from the reference and delegates source-supported choices. UI08 and BE15 apply. The list and routed editor distinguish voucher purpose from the configured payment-method family. The existing ordinary payment journal supports customer and supplier counterparties. Customer Payment and Supplier Payment are the two writable purposes in this slice. Supplier settlement stays under the frozen bill allocation workflow. Payroll and payable cheques keep their source-owned routes.

Payment Add and Update receive required `purpose` (CustomerPayment = 1, SupplierPayment = 2), existing partner ID as `customerId`, and nullable `bankId`, `transactionNo`, `lastFourDigits`, `expiry` (ISO date, first of month). The detail read returns these fields and `bankName`. The list adds nullable `purpose`, with a dedicated filter. The existing `paymentType` property retains its method-family meaning. No experimental classifications are inferred for rows without recorded purpose. Customer means individual or company per Customer/GetSelect. Supplier means Supplier. The UI clears the partner when its purpose changes, and the server validates the declared party role.

The editor uses GET `PaymentMethod/payment-options` under the existing PaymentMethod Lookup capability. Options return `id`, `value`, `type`, `branchId`. The server projects active, payment-capable methods other than cheques. The editor filters by selected branch. The write path retains authoritative eligibility checks. Speed's additional per-user and method-currency rules lack an existing Payment contract and are outside this slice.

Bank Transfer requires an active accessible Bank. The Bank identity is documentary. The existing configured method account owns the posting as required by the Payment lifecycle contract. Other families clear the Bank ID. Credit Card, Debit Card and Card Refund allow optional transaction number (max 100), four ASCII digits when supplied, and normalized month-start expiry. Other families clear the card fields. The optional policy follows the available evidence and avoids imposing new processor requirements. Save persists only the active method's data. Edit/View restore it. No card fee or tax calculation is introduced.

## Dependencies and sequence

1. Verify phase packet fingerprints and compare Speed C1376 with the ordinary Payment and Receipt method contracts.
2. Add producer types, backend validation, typed method lookup, detail/list projection and filter. Update the EF model through a scoped migration only after checking the existing migration chain and snapshot ownership.
3. Update typed form, list/filter and bilingual guide using the same IDs and formats. Check branch/method switches and hidden fields with scoped specifications. Validate source diffs per repository, then report build, test, lint, schema and runtime evidence.

UI13 routed shell follows the Job reference. UI19 keeps the shared document-currency and money policy. Method labels use typed configured options. The Bank uses the existing Bank lookup under Bank.Lookup. BE8 and BE15 own server validation and approval. Deployment and rollback use the normal migration process, with no experimental backfill.

## Owner amendment on customer group accounting

Customer Payment debits the selected customer's linked group account and credits the configured payment method account. Apply the same read-only group-account resolution as for Supplier Advance in approval and in the existing currency-journal rebuild. If the group has no eligible account, the payment reports the existing accounts error. Approval preserves the customer on the debit line. This amendment changes neither the form nor the storage contract.

## Decisions outside this slice

Petty Cash Expense Payment has a mixed customer and supplier contact. Activating this purpose also requires a contract for expense accounts, VAT, job references and the approved journal. General and Staff require a debit/credit journal contract that differs from the existing partner-control entry. Supplier Advance requires the exact debit account and advance consumption workflow. Stock Purchase needs the inventory/valuation owner. Deposit Refund, Salary, Staff Advance and Staff Loan need their source workflow verified before this editor can initiate them. Speed's frontend establishes the form shapes and allocation request, with the actual posting rules still absent from that evidence.
