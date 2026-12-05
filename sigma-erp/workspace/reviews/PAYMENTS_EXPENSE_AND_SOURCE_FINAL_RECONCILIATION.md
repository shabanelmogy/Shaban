# Payments selector, expense lines and source workflows

| Item | Value |
|---|---|
| Status | Closed |
| Owner verification pending | yes |
| Date | 2026-12-04 |
| Evidence | Payment reference images 1–15, Payment Type image 111, the owner's subsequent party-radio amendment and confirmed journal rules. |

## Working behavior

| Feature | Source reconciliation |
|---|---|
| Payment Type | Create uses one PrimeNG Select in the reference order. Petty Cash Expense Payment and Stock Purchase Payment (For Job) appear once each. Both show a Customer/Supplier radio group and the corresponding party picker. Changing the role clears the selected party and dependent posting rows. |
| Petty cash | Role-specific persisted purpose codes, account/sub-lookup/job/description/expense/bill inputs, and readback of server-calculated tax and gross. Purchase tax follows the documented supplier policy and requires supporting supplier bill evidence when positive. Approval debits expense and Tax Paid and credits the configured method for the gross. |
| General and Staff Payment | General has no header party. Staff selects a staff record. Each entered account row carries a positive debit or credit. The method supplies the balancing credit. The original aggregate stores one derived payment amount for downstream banking reads. |
| Source workflows | Salary Payment opens Processed Payrolls for the source-owned disbursement. Deposit Refund opens Customer Deposits, whose Refund action uses the existing source balance and the existing posting endpoint. An approved Supplier Payment links to open approved bills for that supplier. |
| Integration | Existing Payment document routes and approval actions remain the feature entry points. Account, staff, job, supplier, bank and payment-method choices use existing source owners and grants. Refund uses the same dialog shell and refreshes the deposit list after the write. The Payments guide explains the new behavior in English and Arabic. |

## Remaining scope

Stock Purchase captures the party role in the editor. Its inventory write needs a decision on receiving into stock, direct issue to the job, or using a separate stock document. Generic Advance Payment, Staff Advance Payment and Staff Loan Payment are displayed as unavailable pending their posting and settlement contracts. Supplier allocation writes still use the existing Bill dialog. The reference's inline allocation grid, row imports, amount in words and Save and Print remain outside this implementation. No live application approval or tax-report acceptance has been run.

## Verification

- Recipe drift check passed all eight packets. Source comparison covered phase 0 discovery, phase 1 freeze, phase 2 type choices, phase 3 typed detail and write, phase 4 journal effects and refund action, phase 5 source routing and phase 6 producer-consumer checks.
- The Angular development build to isolated output passed. The targeted Karma run used a temporary scoped TypeScript config with ChromeHeadless. All 35 Payment and Customer Deposit specs passed. ESLint passed on 22 frontend files. PrimeNG API validation passed for the Select and both RadioButtons. Git scoped whitespace checks passed.
- The isolated ServerAPI build passed with 14 warnings and zero errors. The DataAccess build with the generated migration passed with zero warnings and zero errors.
- The final scoped .NET run rebuilt the affected application and test projects in the isolated output and passed both matched tests in `PaymentMethodOptionsTests`. The filter also searched for CustomerDeposit tests in the same project and there were no additional matches. The refund UI is covered by the Angular run.
- Applied `20261204180817_AddPaymentPostingLines` on the documented hosted Sigma development database, after matching the previous payment migration and reviewing EF SQL. A separate read verified the history entry, 26 columns, five trusted foreign keys and five indexes. The 16 previous Payment rows remain, with zero new posting rows.
- Backend approach extends existing aggregates, preserves AutoMapper matching fields, projects display labels in the detail read and explicitly reconciles posting-line identities. Currency conversion and VAT use shared policy. Create/Edit and approval use the existing aggregate write guards. Required SQL timing and live UI approval remain pending. New indexes support the posting-line foreign keys.
- Root integrated three bounded delegated workstreams. Each produced partial files before its execution limit. Root completed the Payment form and posting, source integration and verification.

Suggested commits are `feat(payments): add expense and ledger payment lines` for the backend, `feat(payments): use a purpose dropdown and party selectors` for the frontend, and `docs(payments): reconcile conditional payment workflows` for documentation.

## Follow-up — one editable debit or credit amount per row

The owner requested mutual locking for the two amount fields in Staff Payment
and other editors. UI08 Payment, Journal Voucher and Provision, and UI05 Opening
Balances use the UI19 `LockLedgerSidePipe` with native text and PrimeNG number
inputs. The opening balance tabs keep zero placeholders for required numeric
controls. Deposits use a single amount. PaymentService, JournalVoucherService,
ProvisionService and OpeningBalanceJournalVoucherHelper enforce the single
positive side during writes.

Scoped Angular template compilation and ESLint on 27 changed Angular files
passed. The focused Karma run passed 46 of 46 tests, including real input
events for Staff Payment and Opening Balance Accounts. The additional Journal
and Provision suite reproduced three access or print failures in a separate
baseline copy with the new bindings removed. The combined run passed 79 of
82 tests. PrimeNG InputNumber API validation and the regenerated packet and
book reference checks passed. Live visual acceptance is pending.

Suggested follow-up commits are `fix(finance): lock opposite debit and credit inputs`
and `docs(finance): document single-sided amount entry`.

## Follow-up — compact Add action

The UI08 payment editor adopts the UI14 `EditableCollectionTable` compact Add
option for both editable payment tables. The small plus button sits next to the
first sticky column label and uses the existing translated Add Row text for its
name and tooltip. The shared event still invokes the payment's typed row owner.
The Payment guide identifies the button location in Arabic and English.
Scoped Angular compilation and the 35-test Payment and editable-table Karma run
passed. Live visual acceptance is pending.

Suggested commits are `fix(payments): compact the add-row action` and
`docs(finance): document the compact add-row option`.

## Follow-up — visible disabled state for the opposite ledger amount

UI19 uses `LockLedgerSidePipe` with a native fieldset disabled state for the
opposite amount and its numeric step buttons. The shared editable collection
styles use a muted surface and dashed input border. The UI08 payment, journal
and provision editors and UI05 opening balance tables use the same markup. The
Angular controls retain their values and validation throughout the interaction.

Scoped Angular compilation and ESLint on 12 files passed. The focused Karma
run passed 47 tests, including native disabled state, rendered dashed border,
disabled numeric step buttons and reopening the opposite amount. Visual
acceptance in the live application is pending.

Suggested commits are `fix(finance): visibly disable the opposite ledger amount`
and `docs(finance): record the disabled ledger amount pattern`.

## Follow-up — default customer and compact voucher date

The UI08 payment editor initializes Party Type to Customer when the operator
selects a type that exposes the radios. The saved record read restores its
recorded role and party. The UI13 header uses a 10rem maximum inline size for
the shared UI17 date field. Scoped Angular compilation, ESLint on four files and
all 32 Payment Karma tests passed, including both defaults, saved supplier
readback and responsive date width. Live visual acceptance is pending.

Suggested commits are `fix(payments): default party to customer and compact the date field`
and `docs(payments): record the default party and date size`.

## Follow-up — give the Date width to Payment Type

The owner requested that the UI08 payment header use the space available from
the compact Date field for Payment Type. The wide UI13 header reserves up to
10rem for Date and gives the difference from its equal share to Payment Type.
The remaining fields each use their ordinary equal share. The existing wrapping
layout applies in narrow containers and the grid follows the logical direction.
Scoped Angular compilation, ESLint on the layout spec and all 32 Payment tests
passed. The layout test checks the redistributed width in both directions and
wrapping in a narrow container. Live visual acceptance is pending.

Suggested commits are `fix(payments): widen the payment type selector` and
`docs(payments): record the payment header width allocation`.

## Follow-up — give petty cash row fields enough width

The UI08 editor gives Account, Job, Sub Lookup, VAT supplier, supplier bill
number and date, description and amounts their own UI14 columns. Job continues
to bind the existing line control. The UI14 frame handles horizontal overflow.
Petty cash opts out of first-column pinning so the narrow frame can display any
column across its available width. The Payments guide describes the revised row.
Scoped Angular compilation and all 37 Payment and editable-table tests passed.
The regression measures the wide cells and scrolls the frame inside a narrow
editor. ESLint reported two existing constructor-injection findings in the
shared table. Live visual acceptance is pending.

Suggested commits are `fix(payments): separate petty cash row fields into wide columns`
and `docs(payments): record petty cash detail scrolling`.

## Follow-up — preview petty cash tax while editing

The UI08 editor uses the UI19 exact-text tax allocator with rates from the
existing supplier read. The calculation uses the same line supplier and
header fallback as `PreparePostingLinesAsync`, with a zero rate for expenses
without an applicable supplier. Changing only amounts reuses the current
supplier-rate results. A changed supplier selection cancels the old read;
the preview batches distinct IDs with bounded request concurrency. The
existing tax-rate capability controls the preview and View renders the stored
tax amounts. The draft payload submits the existing expense inputs.

Scoped Angular compilation, lint on seven files and 36 Payment tests passed.
The tests cover zero tax without a supplier, the header supplier fallback,
the per-line supplier override, amount changes and the permission boundary.
Live verification with configured supplier data is pending.

Suggested commits are `fix(payments): preview petty cash tax during entry` and
`docs(payments): document live petty cash tax preview`.
