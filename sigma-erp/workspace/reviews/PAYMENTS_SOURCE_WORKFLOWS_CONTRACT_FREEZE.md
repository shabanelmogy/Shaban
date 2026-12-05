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
3. Saved approved supplier payments can open the Bill view with its existing branch and supplier filters. The separate Bill action remains the writer. Do not stage or commit an allocation from ordinary Payment Save. Preserve destination read/allocation grants and existing filter access checks.

The UI09 source action reference is Workshop Job close-job. Use the existing Customer Deposit list and its action-dialog shell for refunds, and approved reference shared controls. Extend the owning bilingual guide topics. The source workflows are actionable routes. They do not add synthetic Payment Purpose values or introduce a combined grid projection for other source aggregates.

## Pending accounting choices

The remaining create variants require the posting contract for petty cash and general/staff, the supplier advance account and its settlement owner, the stock movement owner, or the staff advance/loan receivable owner. A separate customer and supplier choice is confirmed whenever both roles are eligible. The final report must track these independently from the verified source workflow links.
