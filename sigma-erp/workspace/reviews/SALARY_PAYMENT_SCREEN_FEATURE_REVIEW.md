# Salary Payment screen and workflow review

| Item | Value |
|---|---|
| Status | Closed |
| Owner verification pending | yes |
| Review date | 2026-12-07 |
| Scope | Salary Payment in Payments, Processed Payrolls selection, saved run preview, and HRM disbursement |
| Mode | Tier M source review |

## Scope, evidence and plan reconciliation

The reviewed journey starts at Payment Create with Salary Payment selected, follows the route to Processed Payrolls and the two row actions for viewing a run and opening Payment and history, and ends at posted employee Payments, their journals and disbursement history. The generic Payments list is in scope only as a downstream reader of those documents. Payroll calculation, corrections to employee salary setup, legacy Salary Vouchers CRUD and Pay Slip design are separate scopes. The approved screen shapes are the UI08 payment document entry, the existing HRM saved-run list and process reader, and UI09 for the stateful disbursement dialog. Backend pattern 3 governs the financial transition.

Authority: [Payments source workflow](PAYMENTS_SOURCE_WORKFLOWS_CONTRACT_FREEZE.md), [disbursement and accounting](HRM_PAYROLL_DISBURSEMENT_CONTRACT_FREEZE.md), [Final Settlement and Pay Slips](PAYROLL_FINAL_SETTLEMENT_PAY_SLIPS_CONTRACT_FREEZE.md), [HRM current state](HRM_CURRENT_STATE.md) and [Salary Vouchers current state](SALARY_VOUCHERS_CURRENT_STATE.md). The screenshots are evidence of visible functions. Names, repeated rows, historical date and zero values in the images are examples only. The Speed guide and explanation catalogue have no standalone payroll payment walkthrough in the scoped lookup. The dated Speed guide paths are Vouchers → Payments, route R0328, editor C1376 (subtype 114, lines 729, 1188–1317 and 2024–2058) and Payroll View C0388 (lines 33–75). C1376 connects GetPayrollsForPayment, optional business unit and department filters, payrollId, selected-run preview, sum of totalPayable, amount in words and common save/print. C0388 loads the chosen payroll and totals the applicable detail rows. These artifacts establish frontend behavior. Speed server eligibility, zero-value save, grouping and journal rules remain unverified. The local Odoo 19 payments document distinguishes standalone and document-linked payments. It provides no evidence for a Sigma payroll posting or printing change.

## Screenshot and contract reconciliation

| Screenshot or code evidence | Sigma result | Classification |
|---|---|---|
| Salary Payment is a payment type with inline Payroll selector and selected Final Settlement label | The Payments choice opens Processed Payrolls. The list supports Payroll, Leave Salary and Final Settlement and defaults to regular Payroll and the current month. Filter type/date to reach an older settlement. The current contract specifies the route. | Approved navigation difference. Inline picker missing compared with Speed. |
| Date, branch, Cash and Detail | The actual payout dialog owns date, branch, Cash/Bank Transfer, reference and note. The generic entry leaves date and branch visible but the route sends no values. | Matched in the payout, misleading at entry. |
| Amount and Amount In Words | The list shows revision TotalNet. The payout displays employee Net Pay, Paid, Outstanding and entered amount. API returns TotalNet, TotalPaid and TotalOutstanding, while the dialog renders neither these totals nor the sum of the selected payout. Amount in words is absent. | Partial. Show the amount for this action separately from revision and outstanding totals. |
| Info button opens the selected payroll with Approved and Sum | The list exposes a separate saved-run View. The payout can show read-only payment context and history. There is no full payroll preview inside the payout. | Partial. A preview can reuse the current saved revision reader, subject to PayrollRuns.Get. |
| Index, code, name, designation, basic, allowances, gross, overtime, additional, net salary, deductions, net pay | The full saved-run reader has salary calculation columns and totals. The payout uses only name and payment amounts, even though its row contract supplies employee code. Designation and a separate Net Salary column are not established as exact equivalents in this payout. The visual index is presentation only. | Partial. Confirm Net Salary semantics before adding a calculated field. |
| Approved run with zero figures | The UI requires at least one positive line and the server rejects zero or nonpositive requested amounts. | Intentional contract match for disbursement. The screenshot does not demonstrate zero-value save. |
| Documents and Save and Print | The generic editor displays the Documents tab, but its Salary Pay path never calls generic Save. The payroll request has no attachment or print option. Saved-run Excel and Pay Slip outputs are different artifacts. | Missing from this flow compared with Speed. Attachment owner and batch vs per-employee payment output require a contract decision. |
| Cancel or close | Payroll dialog uses the shared editor and discard confirmation, freezes pending writes, and refreshes the applied list after closing. | Matched at source. |

## Findings in business order

1. P2 — Salary Payment presents fields and actions that have no financial effect at the entry. PaymentDetailsComponent.openPayroll navigates without transferring date or branch. The footer still offers Save and save() only returns a validation instruction to use payroll disbursement. The Documents tab also belongs to the ordinary draft. The approved contract supports an explicit navigation action and the HRM dialog owns the inputs. Acceptance: choosing Salary Payment provides a clear transition and the actual payout form owns date, branch and save.
2. P2 — The operator cannot compare the complete amount to be disbursed with the run total inside the dialog. PayrollDisbursementVm supplies aggregate balances and the operator can change the individual amounts. The template has no total for the selected payout, no amount in words and no same-dialog route to the salary breakdown. Acceptance: after a partial allocation, independently verify revision net, remaining total and current action amount, and open the exact saved revision without losing the payout context.
3. P2 — Payment methods can be presented for the wrong branch. The dialog binds directly to current.paymentMethods and restores a method by ID alone. ReadAsync returns the branch on each method. PayAsync rejects a method tied to a different branch. Acceptance: choosing branch B excludes methods for A and changing branches clears a now-ineligible selection. A global method stays selectable.
4. P2 — Newly generated salary payments do not identify themselves as Salary Payment in the ordinary Payments list. PayrollDisbursementService creates Payment with a posted journal and PayrollPayment link, without setting generic Purpose or ApprovalStatus. Payment list renders an empty purpose and generic legacy status for those values. Its journal projection requires ordinary Payment approval. Payroll history remains the authoritative valid reference. Acceptance: use source identity to display the posted or voided payroll payment and identify the owning history, without enabling ordinary approval/edit or creating a second writer. A dedicated filter/reader amendment requires a feature decision, as the current source contract excludes synthetic purpose and a combined projection.
5. P3 — The disbursement component sets a global LoadingService read indicator and an inline initial loading message for the same GET. UI22 requires one visible owner for a modal operation. Source proves both calls exist. Actual simultaneous visibility must be checked in the running shell.

## State, settings, access and data readiness

| Surface | Writer, state and guards | Read and failure behavior |
|---|---|---|
| Payments entry | Ordinary draft path only. Salary choice is a UI sentinel. Navigation checks PayrollRuns.Get, PayrollDisbursement.Get and the destination route policy. | The entry normally requires ordinary Payment.Create and header lookup grants. An operator may use Processed Payrolls directly through its own grants. Nothing from the entry authorizes a payout. |
| Processed Payrolls and saved View | PayrollRuns writes versions and native approval for the current revision. Save/Approve does not disburse. A replaced unpaid revision requires new active approval. Accounting locks the revision. | List uses PayrollRuns.List, current revision detail uses PayrollRuns.Get, approval uses separate ManageApproval. List grid No/Date/Type/Staff/Amount/Status maps to no, date, type, staffCode/staffName, amount/decimalPlaces, isApproved/isPaid. id, revisionNumber, version and hasAccounting support actions. Number, date range, type, and pending-approval filters produce server count/page and preserve applied state. |
| Payment and history | PayrollDisbursement.Get, Pay and Void are separate grants. Company-wide branch scope applies because saved rows have no historical branch. Writes require company-wide transaction scope. Date, branch, method, reference, note and positive immutable line identities go through the revision/version and request identity checks. Existing disbursement blocks stale versions, unsupported amounts, missing mappings and a closed period. Bank transfer checks selected employees' IBANs. Base-currency ledger precision applies. | The same direct operational GET supplies current revision, payment history, net, paid, outstanding and choices. A failed or uncertain read/write blocks further sensitive actions until refresh. There is no shared reference-cache enlistment for versioned balances or payroll list data. |
| Journal and balances | Approval is separate from disbursement. First payout posts revision accrual and one payment journal per selected employee. Later payments reduce outstanding without reposting accrual. Pay verifies the original accrual branch and currency on subsequent payouts. Void retains history, voids the original payment journal, and restores outstanding without releasing the revision lock. | The transaction uses PayrollRun serialization, request fingerprint and version. General Payment update/delete is blocked for payroll-linked payments. Distinguish approved, accounted, partial, fully paid, and void history. Zero net does not submit a payout. |
| Configuration dependencies | HR settings and saved salary components feed the source revision; payroll account linking resolves expense, deduction and payable accounts; finance supplies method/account, base currency and fiscal period. The native approval remains revision-owned. No configurable workflow rule is assumed from the screenshots. | Pay fails before posting for unsupported accounting components or missing account configuration. Historical manual vouchers remain separate. |

Stored-data evidence comes from the prior December 7 group review of experimental subscription 1007. Two current unpaid runs were recorded, one approved regular Payroll and one unapproved Leave Salary, both without accrual. Three legacy references remain separate. HRM current-state evidence says the approved October revision lacks accounting components and needs a newly calculated, reviewed and approved revision. No new data read or modification was executed in this review. Demo readiness requires a valid approved current regular run and a positive Final Settlement, an authorized finance actor, open period, linked accounts, eligible method and bank details when applicable. Preserve saved history; use the existing revision path to refresh stale inputs. Verify, in order, source preview, partial payout, one-time accrual, repeat request, final payout, stale or denied operation, and reasoned void.

## Shared controls, operation cost and visual verification

| Screen | Source and operating evidence | Acceptance pending |
|---|---|---|
| Payments entry | Routed editor, header lookup loader, generic Pay/Save difference above. Creation opens the source workspace. No salary-specific generic edit/delete. No in-scope override or direct base-method forwarder in the editor. | Arabic and English, focus and dark/light, at 460/820px around the content rules, below/above 54rem for the header and intermediate widths. |
| Processed Payrolls and saved View | Shared filter panel/date picker/data table, cancelled stale reads, paginated query with current-revision projection and saved-run Get by ID. Optional range transports both endpoints and the source compares inclusive dates. Existing Excel uses last applied filters. No in-scope override or direct base-method forwarder in the list. | Verify clear/reset, reversed ranges, 28 October–3 November, wrapped filters and long labels across phone/tablet/desktop, and saved-view columns/summary. |
| Disbursement dialog | Shared editor, confirmation, field errors and editable collection. Direct GET loads current revision plus lines, history and branch/method choices. Existing employee balance projection scans payment history per line. First pay adds account and journal work. Editing amounts stays in the dialog, deletion is replaced by reasoned void. Controller Response is a real shared local envelope mapper for its three actions and can remain. | Check 768px grid boundary, 720px scroll table, intermediate widths and modal focus. Confirm one loading indicator, financial totals, duplicate request and recovery. Validate high-volume duration before changing queries/indexes. Existing request and payment indexes were inspected, no new index proposed. |

The bilingual in-app Payments, HRM and Salary Vouchers guide already explains the Processed Payrolls route and partial/full disbursement. Source anchors: Payment details component and template around Angular lines 405/210/423; Payrolls list around lines 131/175/244/325; PayrollDisbursementComponent template around lines 17–41 and applyContext around line 300; PayrollDisbursementService around lines 47–124, 150–212, 226–282 and 288–356; PaymentProfiler list projection around line 34. The route is defined in pages/routing.ts and the guides are in payments-topic.ts, hrm-guide.ts and salary-vouchers-topic.ts.

Only this review artifact was created. No application edits, schema changes, builds, tests, lint, browser flows, commits or deployments were performed. The generated packet check reported all eight packets current. The financial acceptance scenarios are outstanding. No subagents were needed for the single linked journey.

## Authorized remediation

The [remediation contract](SALARY_PAYMENT_REVIEW_REMEDIATION_CONTRACT_FREEZE.md)
records the implementation order and the remaining owner decisions. The Payment
editor hides the ordinary draft controls for the Salary Payment action, then
routes to Processed Payrolls. Date, branch and payment method are entered in the
existing disbursement dialog. Changing payer branch clears an incompatible
method. Base currency, reference and notes are retained through the established
request shape. The existing Pay and Void writers and journal rules continue
to own posting.

The dialog renders current Payroll Net, Paid and Outstanding, and derives the
selected payout total and amount in words from the form using shared money
formatting. The saved-run preview uses PayrollRuns.Get, checks run and revision
identity, and cancels stale reads on context/access change. The local loading
indicator owns the payout GET. The payment list and detail add display-only
payroll identity and posting state, derived from the existing PayrollPayment
link and generated journal. A valid posted journal remains behind the existing
journal view grants. The ordinary approval action stays unavailable for payroll.
The source registers continue to own payroll searching and reporting.

| Owner | Source reconciliation |
|---|---|
| UI08 and UI09 | Keep the routed Payment shell and the shared HRM EditorDialog; goal-specific inputs appear at the actual action. |
| UI14, UI19 | Reuse the payroll collection, shared DataTable, MoneyPipe and exact sum/amount-in-words utilities. Preview figures are omitted from the payout request. |
| UI22, UI26, UI28 | Local read feedback, unchanged action grants, explicit preview read permission and stale-response protection. |
| BE15, Master4 | Payroll still writes its journals. Only the read side of ordinary Payment gains derived source metadata. No migration or new historical state. |
| Master5 performance | One page-bounded payroll status query for generic Payment rows and an identity-scoped read in detail. Preview runs on demand. Existing PayrollPayment.PaymentId unique index supports lookup. No SQL timing or concurrency measurements were taken. |
| Guide | The existing bilingual Payments and HRM guides describe handoff, filtered methods, saved breakdown and amount to pay now. |

Attachment ownership, batch or employee-voucher print output, and the separate
Net Salary breakdown field remain decisions. Live positive Final Settlement,
partial/full payout, void, and responsive/RTL checks remain owner acceptance.

Verification: the targeted Angular Karma run passed 51 tests including the
salary entry, branch change, selected total and mismatched revision. Angular
application compilation with ngc --noEmit and changed-file ESLint passed.
The isolated API build through the BranchAccess test project passed, and all
five PaymentList and PaymentMethodOptions tests passed, including linked posted
and voided payroll cases. Existing build and framework warnings remain. The
scoped diffs passed the whitespace check. No schema, persisted-data or
deployment changes were needed.

Suggested commits are "fix(payroll): reconcile salary payment entry and review"
for Angular, "fix(payments): present payroll-owned payment status" for the API,
and "docs(payroll): record salary payment review remediation" for documentation.

## Inline Salary Payment entry

The [inline entry contract](SALARY_PAYMENT_INLINE_ENTRY_CONTRACT_FREEZE.md)
supersedes the earlier transition to Processed Payrolls. Payment keeps Date,
Branch, Payroll, read-only amount and amount in words, payment method, detail
and Save in the same editor. The Payroll information button opens the saved
breakdown. Approved runs use the existing PayrollRuns list, and the existing
HRM disbursement writer processes the current outstanding balance and retains
its revision and permission checks. The bilingual Payments guide describes
the inline flow.

The inline change passed 52 targeted Angular tests, including a test that
verifies the actual payout payload and a test that renders the inline entry.
Live payout and visual acceptance remain pending. Batch attachment ownership,
the print document identity and the separate Net Salary formula remain open.

### Inline layout adjustment

The owner asked for more width for the Payroll selector and better field
distribution in Salary Payment. UI08 and UI13 keep the shared Payment editor
and its field geometry. The Payroll selector and preview button have a dedicated
row, and the PrimeNG Select panel inherits the width of its control. The inline
disbursement uses the wider amount-in-words field and a full-width detail row.
The inline form stacks the groups when its container narrows. The existing
Payments guide already describes this flow and its controls. Visual acceptance
remains pending at desktop and mobile widths in both English and Arabic.

The scoped `ng test` run for Payments and Payroll Disbursement compiled the
affected styles and templates and passed 54 tests. Changed-file ESLint and the
scoped whitespace check passed. Angular application compilation with
`ngc -p tsconfig.app.json --noEmit` passed.

Suggested Angular commit: `fix(payments): widen the inline salary payroll picker`.

### Void from Payments actions

The owner requested Void in the Payments action menu across payment types. The shared UI7 ActionList uses the page-bounded API candidate for eligible independent posted vouchers. The existing Payment detail still validates journal lines, source ownership and the fiscal period before showing the reason form and rechecks them on submission. Payroll-generated vouchers open the existing payroll void workflow scoped to the selected employee payment and guarded by PayrollDisbursement.Get/Void. Payroll remains the writer for version, reason, date, audit, and balance restoration. The current supplier installment/down-payment contracts do not expose a Void transition through Payments. No schema change or data mutation is part of this implementation.

The scoped Angular test build compiled the affected templates and passed 57 tests. Changed-file ESLint passed. The isolated ServerAPI and BranchAccess build passed, and the filtered PaymentList and payroll payout/void run passed 10 tests. The bilingual Payments guide documents the shared action and its payroll form. Live menu, fiscal-period cases and reasoned void remain owner acceptance checks. Suggested commits are `fix(payments): expose void in payment row actions` for Angular, `fix(payments): project void candidates and payroll source` for the API, and `docs(payments): reconcile row void eligibility` for the documentation.
