# Salary Payment inline entry

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Scope | Salary Payment creation in Payments |

The owner clarified that the two attached Speed screenshots and the documented
Speed flow establish inline payroll selection, preview and save in the same
Payment editor. This supersedes the navigation-only entry in the earlier
[remediation contract](SALARY_PAYMENT_REVIEW_REMEDIATION_CONTRACT_FREEZE.md).
The [source review](SALARY_PAYMENT_SCREEN_FEATURE_REVIEW.md) identifies the
screenshots, Speed C1376 and C0388 and the Sigma-owned HRM writer.

Use the existing protected PayrollRuns list for approved unpaid Payroll,
Leave Salary and Final Settlement options across periods, and display the
existing exact-revision payroll preview by the selector. Payment date and
branch are entered in the header and feed the existing disbursement form.
The read-only amount is the sum of outstanding employee amounts. The same
screen shows amount in words, eligible payment method, detail and Save.
Save runs existing confirmation and payroll disbursement with its current
revision/version, cash/bank, branch, company scope and positive amount
checks. The ordinary Payment draft writer is not used for salary. Advanced
partial payout, history and void remain available in the HRM dialog.
The shared editor, data table and money controls follow UI08, UI09 and
UI19. No schema, payroll accounting or authorization change is required.

Batch attachment ownership, print output identity and a separate Net Salary
formula remain material unresolved contracts identified in the review.
