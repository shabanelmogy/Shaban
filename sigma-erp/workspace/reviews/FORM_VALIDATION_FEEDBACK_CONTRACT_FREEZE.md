# Form validation feedback

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |

The owner requests the Payment validation behavior across the Angular application. UI19 FieldError owns per-control messages and preserves each invalid field's feedback. The existing report and form owners keep submission gates and field validators. A shared form state function owns transient submit-validation messages and clears them on the next change from the form that submitted them. Server, permission, context, and loading messages retain their current lifecycle. Reporting and write authorization remain with their existing owners.

Apply the shared state to source-confirmed local validation branches in editors, transaction dialogs, and report filters. Avoid changing server-derived notices based on their wording. No payload or schema change is required. The internal source inventory, scoped Angular compilation and tests support reconciliation.

## Reconciliation

The shared state is used by 62 Angular owners, including payment and other voucher editors, workshops, customer and supplier searches, HRM, fleet, leasing, sales, settings, and the shared reporting controller. UI19 records the new common behavior. The generated read and write packets were refreshed and the packet and documentation checks passed. Inline field messages continue to use the existing control validity.

The scoped Angular compiler succeeded. Karma ran 135 tests across 34 affected suites. 123 passed. All 12 failures reproduced with the four affected components restored to their pre-change behavior in an isolated copy. ESLint reports an existing Loan EMI selector error and an existing Purchase Return lifecycle-interface warning. Scoped diff whitespace and documentation checks passed. Runtime acceptance in the application remains pending. This pass covers confirmed local validation branches in the Angular ERP. Other message sources and screen-specific validation flows require their own source verification before adoption.

Suggested frontend commit — Standardize form validation feedback after edits.
Suggested documentation commit — Document the shared form feedback lifecycle.
