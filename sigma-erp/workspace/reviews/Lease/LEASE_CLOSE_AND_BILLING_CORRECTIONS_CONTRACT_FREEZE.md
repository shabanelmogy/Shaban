# Lease close and billing corrections

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Basis | Owner implementation request and the December 4 end-to-end review |

| Decision | Contract and evidence |
|---|---|
| Early termination | On a return date before the scheduled end date, the close request requires the existing termination-reason enum. Match one rule by reason and inclusive month range using the existing lease month calculation. A missing match yields zero. Intersecting ranges for the same reason are invalid, including a shared endpoint. Distinct reasons can share ranges. Persist the selected reason in the agreement action log. The request accepts no calculated fee. |
| Return preview | Use the existing action dialog, PrimeNG Select, shared editor/field errors and summary cards, following the Workshop close-job reference (UI7/13/16/19/22). Expose the calculation inputs in the existing read context. The server owns validation and saved calculations (BE3/8/14/15). Preserve the Close and GetCloseContext access requirements. |
| ThirtyDays billing | Use elapsed days divided by 30 when multiplying a monthly rate by earned time. Preserve the existing total cap, tax/discount policy and saved invoice behavior. |
| Standalone opening | Run the availability checks and save within the same writer transaction. Reuse the existing tenant writer with a serializable boundary (BE8). |
| Reopening | Identify close-generated fees with explicit provenance. Remove those unbilled fees as part of the existing reopen transaction, recalculate the aggregate and preserve manual fees. Source-linked invoices spanning the closing charge require reconciliation before reopening with that charge. |
| Outstanding financial decision | The route for residual fees posted after a period is already invoiced and the definitive closed amount collectible from the customer require a financial contract for posted/advance invoices, unbilled fees and credit/debit adjustments. Do not silently regenerate a covered period, rewrite a posted voucher or represent omitted fees as settled. The affected slices remain pending. |

## Recommended adjustment contract for owner review

Use a supplemental Lease invoice draft for positive closing fees omitted from the original billed period. Require normal approval and posting before the draft increases current receivables. Record the original invoice and exact charge identities and prevent any active posted or draft document from consuming the same charge twice. This follows the positive-difference invoice pattern approved for [Rental](../Rental/RENTAL_PRICE_AND_PAYER_SETTLEMENT_CONTRACT_FREEZE.md). Lease needs its own source linkage for an adjustment that does not consume rental period coverage. The existing debit note supports an agreement reference, and its allocation detail is for supplier bills.

Use a posted receivable and effective allocations as the current collectable balance. Display unbilled charges and held deposits separately. An early return that lowers an amount already invoiced needs a separately reviewed credit adjustment. This recommendation does not authorize creating a financial document or changing posted customer balances.

If an invoice-linked debit note is the required document, extend the existing customer-side `OnAccount` type with the Lease module rather than adding a third debit note type. Currently the Angular payload and backend Add/Update models persist `AgreementId`. The `CounterPayable` branch requires a supplier and saves `BillId` in its allocations. Add a real original customer invoice reference and validate customer, subscription, branch, agreement, invoice state and charge ownership before saving. Record the source charge once and retain the existing debit-note approval path. The DebitNote model and its DTOs were reviewed, and no change was made to that feature.

## Implementation verification

| Check | Evidence |
|---|---|
| Source | Reviewed the scoped Angular, ERP and documentation diffs. Existing routing, permissions, mappings and API operations are reused. The close context and request carry the new values. The bilingual Lease guide describes the action and the estimate. |
| Build | The focused .NET test command built the ERP API and test project. Angular template/application compilation passed with `ngc -p tsconfig.app.json --noEmit`. |
| Tests and lint | The ThirtyDays regression failed before the fix with 1,800 against an expected 300. The final scoped run of LeaseInvoiceGenerationTests, LeaseAgreementEndpointAccessTests and LeaseAgreementTerminationFeeTests passed 17/17. ESLint passed for the six changed Angular files. |
| Migration | `20261204082934_TrackLeaseCloseGeneratedCharges` adds one bit column to `LeaseAgreementAdditionalCharge`. The generated script from the immediately preceding migration contains only that column addition and EF history entry. No configured experimental ERP connection was verifiable, so no database change was applied. Existing rows receive the default and are not inferred to be generated fees. |
| Runtime acceptance | Verify reason selection, preview against saved totals, close/reopen/close with a manual charge and generated fees, and two competing direct openings on SQL Server. Full suites and browser/application verification were outside this run. |
| Suggested commits | Backend `fix(lease): reconcile close fees and prorate early returns`. Angular `fix(lease): preview closing fees by termination reason`. Documentation `docs(lease): record close corrections and the outstanding adjustment decision`. |
