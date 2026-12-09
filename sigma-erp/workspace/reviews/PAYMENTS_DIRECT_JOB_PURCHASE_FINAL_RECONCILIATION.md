# Direct job purchase payment reconciliation

| Item | Value |
|---|---|
| Status | Closed |
| Owner verification pending | yes |
| Date | 2026-12-07 |
| Contract | [Direct job purchase payment](PAYMENTS_DIRECT_JOB_PURCHASE_CONTRACT_FREEZE.md) |

The scoped change covers discovery, contract freeze, draft and detail writes,
approval, and reconciliation. The routed editor remains UI08 with backend
pattern 3. The list shape and existing summary amount projection need no change
because the gross remains the server-owned aggregate payment detail.

| Evidence | Result |
|---|---|
| Speed Vouchers/Payments R0328, C1376 subtype 59 | Job, item, unit, quantity, price, tax and total appear on the voucher. Direct editable rows are implemented in Sigma's existing structured expense table. |
| Stock receipts and purchasing cycle | The receipt selector is removed from this payment type. Stock receipt and supplier bill flows remain the paths for stock receipts and credit purchases. The older GRN-only draft shape cannot be approved as a direct purchase. |
| Currency | No currency picker renders for this purpose. The editor submits base currency and displays its code by the total. The API defaults to base currency when it is omitted on create and validates the currency before saving or posting. |
| Posting | The existing structured approval owner debits expense lines with their job ID, debits Tax Paid when applicable and credits the method account for the gross. Speed server-side ledger behavior remains unverified. |
| Data and mappings | Add and update use full snapshots. A detail projection reads saved quantity, price, item and unit. Four nullable columns, two indexes, two restrictive foreign keys. No backfill. |
| Access and settings | The existing payment action and branch policies govern lifecycle. Draft writes additionally enforce the same job, item, unit and expense lookup grants used by the editor. Existing supplier tax and linked payment-method accounts govern the journal. |

The Payment API queries the job and all selected items in sets and reuses the
existing account and VAT reads. The editor uses the Account, Job, Item and
UnitsOfMeasures service lookups, the shared editable rows and exact currency
arithmetic. No new API route, general-purpose control or change to the lookup
caches was needed. Detail uses the existing aggregate projection and delete
uses the existing child-row ownership. No SQL timing or live voucher
measurement was collected.

The named migration was applied to the verified experimental
`db_a82a9c_sigmaoperations1` database using the inspected EF-generated SQL
inside one transaction. The previous migration was
`20261207174335_AddCustomAmortizationPlans`. The post-check confirmed
`20261207193220_AddDirectJobPurchasePaymentLines`, all four columns, both
indexes and both trusted foreign keys. Existing posting lines remained at five.
There were no receipt-linked payments before the change.

The bilingual in-app Payments guide is maintained in
`src/app/modules/UserGuide/content/payments-topic.ts` under the existing Payments
guide entry. It documents immediate job use, base currency, required fields,
VAT evidence, approval and the inventory path. Owner acceptance is to save a
same-branch voucher in the application, approve it and compare the journal
lines and totals with the supporting invoice. No live voucher was posted during
this change.

## Verification

- Angular application compilation passed with ngc using tsconfig.app.json and
  --noEmit. The separate development bundle attempt has no completion result.
- The Server API built in isolated output and rebuilt with the scoped
  SiGma.BranchAccess.Tests run. PaymentListTests and PaymentMethodOptionsTests
  passed 3 of 3. The build reported existing warnings outside this change.
- Angular Payment editor and list: 47 passed using the scoped Angular Karma
  target with a temporary spec configuration limited to the Payment feature.
  The default spec configuration had unrelated type errors in other modules.
- ESLint: all nine edited Angular files passed.
- Scoped application diffs passed the whitespace check with CRLF enabled.
- Suggested commits: "feat(payments): record direct purchases for jobs" for
  Angular, "feat(payments): post and persist direct job purchases" for the API,
  and "docs(payments): reconcile direct job purchase workflow" for the
  documentation repository.


## Follow-up — choose eligible jobs and derive stock units

The editor previously presented independent Job, Item and Unit lookups. The
draft validator required the payment branch and job customer to match, and
the selected unit to be the item's configured stock unit. The editor therefore
offered choices the write endpoint rejected under a combined validation message.
A read of the verified experimental database found 18 of 30 active items
without an eligible stock unit. The failing voucher's selections were unavailable.

The payment job options apply the same branch, active status and optional
customer filters as draft validation. The item options only include active
items with an active, same-company stock unit. Item selection displays that
unit and supplies its ID in the draft snapshot. The two reads use the existing
Job and Item lookup grants with the applicable branch, customer and unit
prerequisites. The job read also checks the actor's write scope for the selected
branch. Server responses distinguish an ineligible job from a stale item or
unit. There is no schema or data change.

The Angular regression failed before the change when the editor tried to save
a configured item without manual unit selection. The bilingual in-app guide
now describes the automatic unit and eligible job selection.

The follow-up passed Angular application compilation with ngc --noEmit, all
47 scoped Payment editor/list tests, changed-file ESLint and scoped diff
checks. The isolated .NET build and seven filtered Payment tests passed,
including four service tests for branch, customer, status and unit
eligibility. Live acceptance remains pending. Suggested commits are
"fix(payments): select eligible jobs and derive item units" for Angular,
"fix(payments): align reference options with draft validation" for the API,
and "docs(payments): record eligible purchase references" for documentation.
