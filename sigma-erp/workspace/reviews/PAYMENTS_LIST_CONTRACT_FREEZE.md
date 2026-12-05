# Payments list screenshot conformance

| Item | Decision |
| --- | --- |
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Scope | December 5, 2026. The Payment list, its read contract and its existing source links. |
| Decision source | Owner: “راجع واجهة payment وطابقها مع الصور المرفقة طبقل للوثائق”. Images 1–3 establish visible fields and actions. Sigma UI08, backend pattern 3, Phase 2. |

## Evidence and scope

| Reference | Source and decision |
| --- | --- |
| Speed guide and dated code | Speed 2026-10-28, Vouchers 18/11, C1379 list and C1381/C1382 report clients. Images show voucher type as distinct from the configured payment method. Their 30-day display differs from Sigma UI17's current-month default. |
| Odoo 19, captured 2026-11-02 | Accounting Payments distinguishes independent payments from linked bill settlements. It cannot establish Sigma's multi-source allocation status or VAT reporting. |
| Sigma source | Frontend 17f18d88 and matching backend b071f084. A separate backend worktree preserves the divergent Test checkout at 60514b73. |
| Shared implementation | Workshop Job shared filter panel, table and export helpers. Receipt exact money and date-range transport. Customer Deposits uses a shared view dialog for the complete filtered list report. |

| Screenshot evidence | Contract |
| --- | --- |
| Images 1–3: Payment No, Date Range, Payment Type, Branch and Search | Retain Payment identity and working branch. Search by saved number or ID. Use a single date range, initially the current month, and query whole inclusive dates. Search resets to page one. |
| Images 2–3: Payment Type and Payment Method | Purpose means saved Payment purpose. One Petty Cash option matches both party-specific persisted values. Retain Method Type as a separate existing filter. Payment Method uses the configured lookup rather than Speed's sample labels. Existing payroll and deposit source routes remain separate. |
| Image 1: Contact, Approval Status, Voided Only | Use the accounting party label and the granted partner lookups. Approval uses the saved state and Void is an independent narrowing filter. Preserve the existing row eligibility and access decisions. |
| Image 1: Actions, No, Type, Date, Contact, Contact Code, Method, Amount | Keep shared actions and the existing branch and method family columns. Payment number uses the stored No or ID; Contact Code uses the same saved accounting party. Amount projects the sum of same-tenant live persisted PaymentDetail amounts. The saved rate-use precision wins, then currency precision and the existing financial default. Transport Amount is exact decimal text. |
| Image 1: Pager, Export to Excel, Report | Use the real server total and bounded pages. Export and the Payments list report read all pages of the applied filter and sort. Report is a read view of the list with amounts per document. Currency values are not summed across currencies. |
| Image 1: Bill No, Bill, Allocation Status and Allocated badge | Deferred. Existing bill installment/down-payment links identify source ownership; journal allocations represent settlement and can be partial. A combined list must define which relationships count and which bill references the role may see, before presenting a definitive status. |
| Image 1: Tax Report | Deferred. The screenshot shows the launcher only. Petty cash tax is persisted on posting lines, and tax report inclusion, grouping, VAT source and report permission remain unconfirmed. |
| Image 1: Create Bulk PDC Payments | Sigma's existing Payable Cheques owner provides a separately granted import. Retain the source link and use its native workflow. No new cheque or banking write. |
| Image 2: Deposit Refund, Stock Purchase, Salary, Staff Advance, Staff Loan | Keep source-owned navigations and the established unsupported editor choices. Do not invent Payment-purpose records or expose an option that can never match a saved Payment. |

## Read contract and access

The existing authorized Payment GET keeps its controller and source-scoped query. Add calendar bounds, payment number, quick text and a petty cash purpose group. Keep existing ID, method family, branch, party ID, method ID and approval/void filters. Add the new grid fields to the existing server allow-list. The list shape is Id, No, Purpose, PaymentType, Date, BranchName, CustomerName, ContactCode, PaymentMethodName, Amount, CurrencyCode, MoneyDecimalPlaces, ApprovalStatus, IsVoided and CanEdit, plus inherited fields. Existing active state remains searchable through the list filter. No changes to persistence, reports that post, or approval writes.

## Source reconciliation

- Phase 1 froze the read and output choices above. Phase 2 implemented the list. The editor, Approval/Log writers and accounting transitions keep their existing owners. The report uses the shared read dialog and table. The bilingual Payments guide explains the applied filters and output.
- Grid and amount parity: No uses No/Id, Type uses Purpose, Date uses Date, Party uses CustomerName, Party Code uses ContactCode, Method uses PaymentMethodName, Amount uses Amount/MoneyDecimalPlaces, Currency uses CurrencyCode, Branch uses BranchName, Method Type uses PaymentType, and Approval Status uses ApprovalStatus/IsVoided. View and Edit use the record ID and CanEdit.
- The list still checks Payment.View and its lookup owners. Branch authorization remains at the existing endpoint/repository boundary. The grid/direct/sort allow-list explicitly adds the consumed read fields. Request replacement and access changes cancel stale reads and outputs.
- Each interactive list query obtains a count, a projected page with its live-amount aggregate, and a batched edit-flags read when the page contains rows. Export and Report walk bounded pages of the same applied query. No production execution, SQL plan measurement, or index change is part of this source review.
- Source is in the workspace Angular checkout and the primary Backend Test checkout at G:/test/sigm-ang/SiGma. The initial backend patch was prepared in an isolated worktree and then applied to the primary checkout. No EF migration or data correction is required by the read changes. Existing draft, approval and source correctness still requires live user acceptance.
- Suggested commits: frontend `feat(payments): align payment list filters and outputs`, backend `feat(payments): project and filter the voucher list`, documentation `docs(payments): reconcile list screenshot requirements`.

## Verification

- Angular application template compilation passed with ngc and the scoped ChromeHeadless build. All 38 Payment list and details tests passed, including the date/approval transport, server totals, complete filtered report and fail-closed second page. The access regression confirms immediate closure of Payment filter overlays, removal of nested table portals and retention of the hidden panel.
- ESLint passed on the eight changed Angular source, template and specification files. Scoped whitespace checks preserved the existing CRLF translation files.
- .NET ServerAPI project build passed with 14 warnings in existing files and zero errors. All three filtered tests in PaymentListTests and PaymentMethodOptionsTests passed. The list test verifies the end date, both petty cash purposes, count before paging, sort by persisted amount, exclusion of a deleted amount line and accounting party code.
- The generator check passed for all eight documentation packets. Live screen layout, SQL Server timing and owner acceptance remain pending.
## Customer payment row actions

The owner approved adding Delete and Print to the row menu and supplied the approved-row screenshot. UI7 retains the Approval Status dialog for server-authorized Approve and UnApprove. UI9 Delete requires the server's CanDelete flag, saved-branch transaction access and Payment.Delete. CanDelete uses the existing editable-draft guard and the absence of any retained approval history. The existing delete endpoint rechecks eligibility after shared confirmation.

UI21 Print loads the saved voucher by ID and presents its number, purpose, date, party, branch, method, status, reference, note and exact amount lines. The print session isolates that voucher. The Journal voucher action opens the shared UI13 DocumentJournal dialog from the approved payment row and saved payment view. It loads the linked ID through the existing JournalVoucher journal read endpoint and requires Payment.View, JournalVoucher.View and JournalVoucher.Journal. The existing tenant and branch restrictions apply. Void opens the existing reason dialog after the saved detail rechecks CanVoid and Payment.Void. The original period, journal provenance, reservations and settlement remain authoritative at the existing endpoint.

The list consumes BranchId, CanDelete and the approved posted JournalVoucherId as action metadata. Print uses the existing detail projection. The source changes require no database migration. Build and runtime verification for this follow-up were left to the owner at their request.
