# Payments editor presentation review

| Item | Value |
|---|---|
| Status | Draft |
| Owner verification pending | yes |
| Date | 2026-12-04 |
| Scope | Tier M. Current Payment create/view presentation and Payment list context. Images 1–15 and the later Payment Type screenshot and party-radio clarification. Source review. |

## Findings by priority

1. **The empty and simple-payment states show the wrong body.** The editor falls through to the generic Date/Amount collection whenever there are no posting lines. Create bootstraps an amount row even when no purpose is picked. Switching a payment type clears only the posting rows and selected party. A customer draft's amount rows can therefore reappear under a supplier draft, including dates and amounts. Images 2–7 show an empty initial form and a single header amount for Customer/Advance, with no dated amount grid. Reference controller C1376 resets the previous party, amount and subtype-specific rows on type change. The current frozen Payment write contract still accepts one or more dated rows. A single-amount create presentation must preserve existing multi-row edit semantics or be accompanied by an explicit contract change.
2. **The form grid does not follow the workflow.** The common template order is type, date, branch, party, method, method fields, reference, note, currency and file. The pictures use type/date/branch/reference, then party, then amount/currency where applicable, then method and its fields, then full-width detail, then the type-specific table, then documents and footer actions. A single undifferentiated grid lets method fields move the reference and party positions. Payroll is the exception with no reference field in image 13.
3. **Selectable types open incomplete or different content.** Supplier Payment has the same generic dated-amount grid as Customer Payment, plus a link to open bills only on a saved approved supplier document. Salary Payment hides date, branch and its editor fields and shows a hand-off button. Stock Purchase (For Job) shows the party controls and an unavailable notice without the job picker or item grid.
4. **Staff and General share one column definition.** Image 9 has Account, Description, Debit and Credit. Image 11 adds account-specific Sub Lookup and a job picker beneath the account. The editor presents both Sub Lookup and Job as table columns in both types. Both types omit calculated header amount, amount in words and the debit/credit totals shown in the images.
5. **Petty Cash changes the row structure.** Both party roles reuse expense lines, which is consistent with the owner clarification. The current editor spreads Job and Tax Supplier across the main table and offers the same merged party sub-lookup for every account. Image 10 places the job selector under Account. C1376 switches the sub-lookup category after account changes. Keep the supporting tax supplier required by the frozen accounting contract when applicable. Use an auxiliary or conditional row control for that data. Existing readback displays saved tax and gross, with no live tax preview for a new row. The current template can combine a changed amount with saved tax while editing.
6. **Money and output are presented in the wrong place or absent.** Base-currency customer and supplier states need a primary amount field and a read-only words line. The foreign state additionally displays the accepted conversion rate and the equivalent base amount. Sigma's shared currency component supplies an accepted rate and consumes amount text. The Payment editor has no equivalent amount presentation and places the currency control after notes. It currently has one supporting file inside the header grid and one Save action. The images show a Documents section after the detail rows and Save and Print. Existing posting, attachment and print contracts must govern the respective actions.

## Conditional content by reference image

| Image and selection | What the reference shows | Current Angular result |
|---|---|---|
| 2 — No type | Header, empty Contact, method, detail, documents and footer. No monetary or detail rows. | Generic Party and method are present. Generic dated amount collection is mounted and a row is bootstrapped. A currency placeholder can be visible. |
| 3–4 — Customer Payment | Customer lookup with search; currency, one amount and amount in words. Foreign currency adds conversion rate and base-currency equivalent. | Customer-only dropdown and dated amount rows. Shared currency preview, without an equivalent beside the entry or words. |
| 5 — Bank Transfer | Bank immediately beside Method. | Bank is conditional and required when the selected method is a transfer and bank lookup is available. It sits in the continuous header grid. |
| 6 and 15 — Card | Transaction number, last four digits, expiry month/year alongside Method. | All three fields are present for Credit Card, Debit Card and Card Refund. Cash has none of those fields. The method change handler clears previous instrument values. |
| 7 — Advance Payment | Supplier, currency, amount and words. The picture has no allocation grid. | Disabled choice. Selecting an ordinary supplier payment does not expose this purpose. |
| 8 — Supplier Payment | Supplier, currency and amount/words, followed by eligible vouchers with reference, date, detail, gross, tax, amount, already allocated, allocate now and due. | Supplier input and generic date/amount rows. Bill allocation is an existing separate action after approval. The reference row includes Bill and Receipt examples. A Bill-only link cannot represent the reference grid. |
| 9 — Staff Payment | Staff, computed amount and words; Account, Description, Debit, Credit; totals under Debit/Credit. | Staff lookup and the shared ledger table. Also renders Sub Lookup and Job, and lacks the header and footer totals. |
| 10 — Petty Cash Expense Payment | Contact, method, details, expense account/sub-lookup, supplier bill number/date, description, amount, tax, gross, and line job lookup. No header amount. | One type and a Customer/Supplier radio group per the owner amendment. Main expense grid exists. Job, Tax Supplier and always-visible merged Sub Lookup differ in presentation. |
| 11 — General Payment | No header party. Calculated amount and words; account/sub-lookup, job, description, debit and credit with totals. | Header party is correctly absent. Amount and totals are absent. Job is a separate table column. |
| 12 — Stock Purchase Payment (For Job) | Contact, method and detail, then one header Job, then Item, UOM, Qty, Unit Price, Amount, Tax and Gross, followed by total. | One type plus Customer/Supplier radios and eligible party lookup. Job, item rows and total are missing. Inventory write remains a separate ownership question. |
| 13 — Salary Payment | Date/branch, payroll lookup and viewing action, read-only amount and words, method and conditional Bank, detail, documents and footer. | Shows the type and a button opening Processed Payrolls when permitted. No in-editor lookup or summary. The existing Payroll Disbursement writer owns payout. |
| 14–15 — Staff Advance / Staff Loan | Staff, one amount and words, shared method group and detail. Bank on transfer and card fields only on card. | Both choices are disabled. |
| 1 — Payment list | Payment and Bill numbers; date range; contact; type, method, branch; approval, allocation and void filters; reports, Excel and bulk PDC. Rows display bill, contact code, amount and actual states. | One date, numeric ID, type/family, branch, combined party, method and local Active/Inactive/Deleted status. Bill number, date range, allocation, approval and void filters are absent in this list. Grid lacks bill, contact code and amount. Screen has source workflow shortcuts and generic Create. |

## Design reconciliation

Keep one Payment Type dropdown and the approved party radios under the two dual-role types. Use the canonical UI08 financial document shell and existing Job reference for layout. The first row is a fixed group of four header inputs on wide viewports with the common responsive fallback. Add distinct party, amount, instrument and detail groups so conditional inputs cannot move the header. Render one detail surface per purpose. Documents follow the detail surface and the footer keeps the existing action owner. A disabled type or redirect must be classified as an incomplete reference state even when a related source workflow is available.

Use shared owned controls for currency, exact money, words, on-demand lookups, stable tabs and scrolling. Reconcile the single-amount view with the frozen dated-row API, the supplier grid with Bill allocation ownership, and the Payroll view with its existing payout writer. Back-end posting, inventory, advance origination and printing remain governed by their current contracts. The reference establishes visible form and transitions, with source ownership and unresolved contracts recorded in the earlier Payment reviews.

## Verification boundary

Source comparisons use Angular Payment detail template and component, PaymentPurpose choices, Payment list/DTO, and the shared DocumentCurrency template. The Speed screen guide 18/11 and the dated C1376 frontend control supply transition evidence. The existing Payment tests cover access, purpose and role switching, method resets and branch eligibility. They do not assert the complete per-type visibility and group order. No application source changed and no build, test, lint or runtime session was executed for this review. Browser acceptance remains pending.

## Create layout correction — frozen before implementation

| Concern | Owner / reference | Implementation contract |
|---|---|---|
| Scroll and visual order | UI08, UI13, Job editor and images 2–15 | One scrolling body, compact shared section, stable header, separate party, amount, instrument, full-width note, applicable rows, attachment, fixed actions. Move the independent cheque shortcut to the list. |
| Ordinary money | UI14/19, existing Payment dated-line contract | New payments start with one amount at the voucher date after selecting customer/supplier. Offer dated splits on demand, preserve saved independent dates and rows. Reset draft amounts on a type change. Use the accepted currency for the wording and base equivalent. |
| Posting purposes | Existing frozen posting rules | Show computed debit-minus-credit and totals for ledger payments. Keep expense VAT server-owned. Display party radios only for the two confirmed types. Existing source-owned or unavailable workflows retain their financial boundaries. |

Owner amendment during implementation: Documents is a separate tab on create, edit and view. Details and Documents share one draft, upload tracker and footer. Approval stays available only on saved records.

Owner amendment: Details uses a narrow voucher column for purpose, date, branch and reference. A wider column renders the chosen purpose. Before selection it prompts for the type. On narrow editor widths the two sections stack.

Final column ownership: the owner groups the basic choices together. The narrow column also owns the method and the conditional Customer/Supplier role. The wide column contains the filtered party picker, applicable money, bank/card fields, note and purpose-specific lines.

## Reconciliation of the two-column editor

The Angular route now renders basic choices in the first column and the selected type's fields in the second. The shared section, tabs, file tracker, editable collections and existing Payment save action own their respective surfaces. The initial state mounts a selection prompt. In Documents, the Details form stays mounted and the same footer saves the whole draft. The Payment guide describes the layout in both languages. This presentation change requires no database migration or financial API changes. Earlier gaps for supplier allocation, salary, stock/job purchasing, advances and loans retain their individual dispositions above.

The Angular application compiler completed successfully against tsconfig.app.json. The two Payment component suites passed all 23 specifications under ChromeHeadless, including width measurements for a 1080px and 440px editor, right-to-left column order, conditional content and attachment/amount retention across tabs. ESLint completed successfully on the eight changed TypeScript/HTML targets. Scoped Git whitespace checks passed with CR-at-EOL for the tracked CRLF vocabularies. Live visual acceptance and a real file upload remain pending.

Suggested frontend commit: `Group payment choices beside type-specific details and separate documents`. Suggested documentation commit: `Record the payment editor layout and acceptance results`.

## Owner amendment — stacked payment editor

Voucher details occupies the full first row, with eligible basic fields, party role and method arranged horizontally when space allows. The selected type occupies the full second row. Use the UI1 single scrolling body and UI13 shared form sections, keeping the Documents tab and save flow. On small screens only the fields wrap inside their section.

Verified the stacked layout with the scoped Angular application compiler, all 13 Payment details component tests and ESLint on the template, spec and bilingual guide. The layout test measured all six eligible header fields on one line at 1080px in LTR and RTL, wrapped fields at 440px and equal section widths. Live application acceptance is pending. Suggested frontend commit: `Stack voucher inputs above payment details`. Suggested documentation commit: `Record the full-width Payment layout`.

Owner amendment: the Details tab alone titles its two stacked sections on screen. Use FormSection showTitle and EditableCollectionTable headingVisible to suppress internal headings while retaining field labels, named tables, column headers and row actions.

Currency presentation amendment: Payment uses the UI19 Credit Note rate badge and automatic preview on the shared DocumentCurrency component. CurrencyService owns the applicable dated quote. Existing snapshot and conversion confirmation rules continue to apply.
Verified the existing dated lookup in CurrencyService and the Payment binding to DocumentCurrency. The scoped Angular compile, ESLint on three changed files and all 37 Payment editor and shared currency tests passed. The badge test asserts the accepted rate and its effective date. Live application verification remains pending. Suggested frontend commit: Use the shared exchange-rate badge in Payments. Suggested documentation commit: Record Payment currency badge verification.

Owner layout refinement from screenshot 12345. Keep the UI1 and UI13 two-row editor. Within the second section, align party, currency and amount on wide screens, place the dated split action beside the amount, and show derived money only when available. Use the UI19 shared rate badge for actual currency conversion. Keep its inline request progress and use the existing accepted quote. The user requested presentation cleanup, so the base-rate suppression is enabled only for Payment.
The layout uses the existing form sections and shared currency component. Focused Angular template compilation, ESLint on six changed TypeScript and HTML files, scoped whitespace review, and all 38 Payment and shared currency specifications passed. The layout test covers 1080px and 440px editor widths, identity-rate suppression and conditional amount wording. Live visual acceptance is pending. Suggested frontend commit — Compact the Payment details fields and foreign-rate badge. Suggested documentation commit — Record the Payment details layout refinement.
The final 38-test rerun also measures the foreign-currency amount input and confirms it retains room beside the split action when the badge is visible.

## Follow-up — Back action in payment view

The UI3 title shares the same leading Back button across payment modes,
following the Credit Note editor reference. It reuses the payment exit guard
and returns to the Payments list. The bilingual guide records the action.
Verification is source-only at the owner's request. Build, test execution
and application acceptance are pending.

Suggested commits are `fix(payments): show Back on the payment view` and
`docs(payments): record the view Back action`.

### Payment allocation presentation parity — 2026-12-09

| Surface | Canonical owner and reference | Decision |
|---|---|---|
| Payment allocation tab | UI13/14, Receipt editor allocation panel and shared editable collection | Supplier Payment uses a peer Allocation tab. Keep the bill query paged, with amount, selected total and remaining amount above the table and a single internal row scroll. |
| Payment Actions allocation | UI13/14, Receipt remaining allocation dialog and shared EditorDialog | Use compact totals, the document filter and Export toolbar, aligned amount cells and a fixed dialog footer. Preserve target filters and confirmation. |
| Single-bill settlement opened from Payment | UI13/14, existing Bill allocation and Receipt dialog | Apply the compact totals and control-line format to the existing Bill dialog, retaining its selected source and authorization. |

The owner requested presentation parity with Sigma Receipt. The existing Payment settlement contracts define availability; this change introduces no allocation action or tab for purposes without an editor allocation workflow.


The editor retains a single Payment draft across Details, Allocation and Documents. The bill query keeps its paging and the existing page size choices. The Payment Actions dialog keeps its Bill and JV filter, Excel export, source-balance checks and duplicate-submit protection. The Bill dialog uses the same compact totals style while retaining its bill-specific source and amount fields. The bilingual Payment guide records the new tab and location of Distribute.

Application AOT template compilation and ESLint for the changed TypeScript and HTML passed. PrimeNG validated the Paginator bindings. The isolated Payment ChromeHeadless run passed 53 of 56 cases, including the new Allocation tab regression and the existing Bill/JV write test. A clean pre-change snapshot reproduced the same three failures in Staff posting-row styling and Payment header layout. The normal test configuration also reported unrelated compilation errors, so the comparison used a temporary configuration limited to the Payment suites. Live application verification of scroll, RTL, and narrow viewports remains pending.

Suggested frontend commit: `style(payments): align allocation tab and dialogs with receipts`. Suggested documentation commit: `docs(payments): record allocation presentation parity`.

The owner flagged the line above the Supplier Payment allocation totals. The shared editor totals style includes a divider for totals below content. Both Supplier Payment allocation surfaces opt into the above-table style, which removes that divider and its top padding.
