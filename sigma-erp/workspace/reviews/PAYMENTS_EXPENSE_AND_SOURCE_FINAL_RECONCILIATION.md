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

## Follow-up — one party picker for petty cash payments

The payment header owns the Customer/Supplier selection for both petty cash
purposes. The expense table omits the generic Sub Lookup header and cell.
The Tax Supplier field identifies the supporting invoice's supplier for the
existing VAT policy. Existing posting payload fields and saved line values
remain intact. The bilingual guide documents where to select the party.

| Concern | Book block | Approved reference | Shared owner | Result |
|---|---|---|---|---|
| Posting-line columns | UI14 / UI08 | Workshop Job editor, projected editable collection rows | `EditableCollectionTableComponent` | The expense column definitions and row cells omit Sub Lookup together. General Payment keeps its column. |

Scoped Angular compilation, ESLint on four files and all 27 editor tests
passed. The regression covers both petty cash party roles, the tax supplier
control and the General Payment sub-lookup. Two existing assertions now
recognize the read-only General Payment total. Live visual acceptance is pending.

Suggested commits are `fix(payments): select the petty cash party in the header`
and `docs(payments): record the petty cash party picker`.

## Follow-up — payment detail amount formatting and focus

Payment detail rows use right-aligned numeric text inputs and select the whole
amount upon entry. On blur, valid decimal text is padded to the voucher
currency precision. Excess precision remains visible with field feedback.
Read and calculated cells use the shared monetary format and table alignment.
The debit/credit lock continues to govern editability. The guide explains
selection and formatting.

| Concern | Book block | Approved reference | Shared owner | Result |
|---|---|---|---|---|
| Amount entry and display | UI14, UI19, UI27 | Credit Note account rows, Journal Voucher debit/credit cells | `NumericFocusDirective`, `GlobalNumericFocusService`, financial-number utilities and `MoneyPipe` | Payment rows adopt select-on-entry, exact currency formatting and aligned numeric display. |

Scoped Angular compilation and all 28 Payment editor tests passed. The
regression covers focus selection, three-decimal formatting, exact large
amounts, excess precision and read-only tax and totals. Live application
acceptance is pending.

Suggested commits are `fix(payments): format and select detail amounts consistently`
and `docs(payments): record detail amount formatting`.

## Follow-up — remove the tax supplier from detail rows

The owner specified that the supplier appears only in the petty cash voucher
header. The editor removes the Tax Supplier column in create, edit and view.
The preview and draft save resolve the existing purchase tax rate from the
header supplier; customer expenses have zero tax. Taxable rows still require
the supporting bill number and date. Viewing a saved payment displays its
recorded tax amounts. Saving a draft applies the header rule at that save.

| Concern | Book block | Approved reference and shared owner | Result |
|---|---|---|---|
| Expense row shape | UI08 / UI14 | Workshop Job editor, `EditableCollectionTableComponent` | The supplier column and projected cell are both removed. |
| Tax and payload | UI19 / BE3 / BE15 | Payment expense preview and `VatPolicy` | A single header supplier drives the preview and server calculation. The line supplier is absent from the API contract; persisted tax snapshots remain available. |

Before the owner requested no build, the scoped Angular compiler, ESLint
and all 28 editor tests passed. The tests cover removal of both party lookup
columns, switching the header supplier and zero tax for customer expenses.
The API build was stopped at the owner's instruction. Live acceptance is pending.

Suggested commits are `fix(payments): remove the petty cash line supplier picker`
for Angular, `fix(payments): derive petty cash tax from the header supplier`
for the API, and `docs(payments): record the header supplier tax rule`.

## Follow-up — reduce work during petty cash approval

| Stage | Source finding | Change |
|---|---|---|
| Approval decision and post-approval reads | `LoadPaymentAsync` included payment amounts, expense lines, approval history and journal lines in one query. Sibling collections repeated rows as their sizes multiplied. Each operation materialized history even though only the approval context displays it. | Load the linked journal's active lines separately. Project ordered history only for `GetApprovalAsync`. |
| Source ownership | `SourceOwnedPaymentAsync` awaited up to three separate existence checks for a standalone payment. | Use one existence query over the same three payment-ID predicates, including deleted links. |
| Posting and UI | The decision writes the journal and status, then the shared approval cycle refreshes context and the Payment route refreshes its result. | Keep existing journal validations, authorization, transactions, progress owners and refresh behavior. |

The existing indexes cover the approval history order by payment ID and the
source payment links. The posting-line and journal-line foreign keys support
their lookups. No additional index is proposed without execution-plan evidence.

Source review traced the approval button to `POST Payment/{id}/approval`
and both post-decision reads. The linked journal query preserves its
active-line predicate and tracked entities; the history projection preserves
the timestamp and ID order. Build and runtime checks were left pending at
the owner's request. Compare the POST and follow-up GET durations and their
SQL row counts on a petty cash voucher with one line and a voucher with many
lines in the same development environment.

Suggested API commit is `perf(payments): reduce queries and row duplication during approval`.
Suggested documentation commit is `docs(payments): record approval query improvements`.

## Follow-up — show stock purchase details for a job

The owner's reference screenshot specifies Job, Item, UOM, Quantity, Unit
Price, Amount, Tax, Amount + Tax, Add Row, Import Rows and a voucher total.
The Payments editor now mounts that section below its party, payment method
and note, retaining the Documents tab. The lookup catalog supplies units as
an explicit choice; the stock item lookup returns item identities and labels.
The CSV action validates catalog IDs and accepts rows as one batch.

| Concern | Owning block | Reference and shared owner | Result |
|---|---|---|---|
| Type-specific fields and editable rows | UI08 / UI14 | Workshop Job editor, `EditableRows` and `EditableCollectionTableComponent` | Job selector, seven columns, add/remove, horizontal scroll and total are present. |
| Lookups and import | UI2 / UI14 / UI22 | Job, Item and UnitsOfMeasures GetSelect watchers; shared compact CSV importer | The section uses current access grants and cached lookups. Import uses IDs and keeps rows in the editor. |
| Price and tax preview | UI19 / UI27 | Shared quantity, numeric focus, money formatting and purchase-tax read | The preview uses base-currency precision and the selected supplier's tax rate when applicable. |
| Inventory and payment writes | BE15 / frozen Payments contract | Existing GRN for receipts and Item Issue for job issues | Save stays gated pending the choice between receipt/issue and direct-to-job purchase. The preview stores no stock movement, payment or journal. |

Template and TypeScript syntax checks, PrimeNG metadata validation and
changed editor file lint passed. The regression spec covers the conditional
Job/line section, derived amounts, retention across tabs and the save gate.
Build, running the spec and visual/runtime acceptance are pending per owner request.

Suggested commits are `feat(payments): show stock purchase job and line details`
and `docs(payments): record the stock purchase preview`.

### First-render correction

The first stock row originally created its price validator while Angular
was still constructing the child component. The validator read the required
currency-precision input before Angular bound it, causing NG0950 after the
payment note. An isolated Angular forms check reproduced that lifecycle error.
The child creates its initial row in `ngOnInit` and revalidates existing prices
when currency precision changes. The payment editor spec asserts that the
initial row is constructed and the detail controls render.
The isolated check also verified that creating the price control after the
input binds succeeds. Workspace build and visual acceptance remain pending.

Suggested commits are `fix(payments): initialize stock rows after input binding`
and `docs(payments): record the stock detail rendering fix`.

### Validate on Save

The owner clarified that editable payment forms keep Save available before
validation. The UI19 submit handler marks fields touched and presents the
specific reason for a blocked write. Stock purchase shows the inventory-link
requirement; salary payment points to Processed Payrolls. The existing
currency, payment method and row checks still gate the HTTP write. The
editor still guards view mode, permissions and operations in progress.

Suggested commits are `fix(payments): validate data when Save is pressed`
and `docs(payments): record submit feedback for stock purchase`.

### Goods Received Note linked to the stock purchase draft

The owner's source decision replaces the editable payment preview with lines
from an approved stock Goods Received Note. The editor keeps the stock table
visible and loads the receipt's item, unit, received quantity, price and tax
after selection. The receipt options use the job, branch, base currency and
selected supplier or job customer. The bilingual Payments guide explains how
to link the job while creating the stock receipt.

The Payment API repeats the source checks and records a pending voucher with
the receipt foreign key and the gross receipt amount. The stock receipt
continues to own inventory posting. Payment approval still depends on the
accounting treatment for the stock payment and any supplier bill settlement.

Migration `20261205212517_AddStockPurchasePaymentReceipt` was applied on the
verified Sigma development database after confirming the previous EF history
entry. The receipt column, index, trusted foreign key and history entry were
verified. The development read found zero approved stock receipts, so a live
save from an existing approved receipt remains unverified.

The Payment editor and list passed 46 scoped Angular tests, including the
receipt selection, displayed lines and draft write payload. Changed Angular
files passed ESLint. Scoped diff checks passed in both application repositories.

The API compiled and eight targeted backend tests passed for the Payment list
and voucher reference filters, including the new GRN job-customer permission
case. A broader authorization run surfaced unrelated fixture and catalog
failures, including the Bill.View dependency cycle. That run was stopped
after 53 passes and 18 failures. The targeted run completed successfully.
