# Staff Advance Payment and Staff Loan Payment drafts

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Stage | Implementation and scoped verification |
| Screen | Existing UI08 Payment document entry |
| Evidence | Owner screenshots `666.PNG` and `6666.PNG`, Speed C1376, Payments feature and source-workflow reviews |

## Staff Advance Payment

Select the staff member and enter one positive amount on the Payment date. Use purpose `10`.

## Staff Loan Payment

Select the staff member and enter one positive amount on the Payment date. Use purpose `11`.

Both drafts use the same Payment form, the company's base currency, a searchable staff selector, eligible payment methods, reference number, detail and a Payment attachment. Cash is the default when eligible. Use the existing authorized Payment draft writer and validation. Save and Print loads the saved draft through the existing Payments voucher preview and invokes its print action. The existing `Payment.Purpose` column stores both purposes and requires no database migration. A valid staff reference is required and draft writes require `Staff.Lookup`.

## Outstanding approval and recovery contract

The screenshots establish entry and output. Speed C1376 branches to staff and amount for both purposes. Its separate deduction modal does not pass a deduction result into the ordinary Payment save. Sigma's Deduction service owns an independently dated schedule and Payroll reads those scheduled repayments. The source evidence does not establish whether disbursement originates staff debt or draws against a prior approved balance, the correct ledger account, or the first deduction date and installments. Both types stay pending, and the Payment decision endpoint rejects approval before preparing a journal or a deduction. Resolve those rules before implementing approval, posting or payroll recovery.

## Acceptance

Verify both types independently with eligible and missing staff, valid and invalid amounts, Cash and a configured transfer method, document upload, Save and Save and Print. Verify approval is disabled in the cycle and rejected by the API. Confirm voucher preview identifies the applicable purpose and saved staff member. Verify with the experimental system through separately authorized runtime acceptance.

## Source reconciliation

The Payment editor reuses its method fields, staff lookup, upload lifecycle and voucher output. The entry layout puts staff search on its own row, amount and words on the same row and Documents below Detail. The Payment read model already projects the staff name from its Partner relation. Canonical UI08 document ownership, shared money formatting and the existing Payments journal lifecycle still apply. The bilingual in-app guide covers draft entry, output and approval availability.

Angular application `ngc -p tsconfig.app.json --noEmit` and the scoped API build passed. The Payments and payroll disbursement `ng test` selection passed 54 tests. Changed-file ESLint passed. The filtered BranchAccess `dotnet test` run passed seven tests, including separate direct-approval rejections for staff advance and staff loan. Scoped whitespace checks passed. Live rendering, attachment upload and physical printing remain acceptance checks. No migration or deployment was required. This change used no subagents.

Suggested commit messages are `fix(payments): restore inline payroll and add staff payout drafts` for Angular, `feat(payments): validate staff advance and loan drafts` for the API, and `docs(payments): reconcile payroll and staff payout contracts` for documentation.
