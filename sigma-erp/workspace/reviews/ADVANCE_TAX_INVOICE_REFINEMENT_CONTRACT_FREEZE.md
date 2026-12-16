# Advance Tax invoice refinement

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Decision | The owner asked to resolve the review findings using the best-supported Sigma workflow. |

- Preserve one approved posted advance-tax receipt per invoice. Customer, branch, accounts and gross amount come from authoritative data. Search by receipt number or customer name via `Filters[search]`, with optional `Filters[toDate]` for the invoice date and existing customer/branch filters. Return at most 50 eligible results, newest first. Include `date`, `advanceAccount`, `taxPercent` and the existing preview values. Show guidance to refine broad searches.
- Reuse Sigma's standard-rated, zero-rated and exempt customer billing treatment and the current standard rate for standard-rated customers. Validate local receipt date, account/branch consistency and money scale. Invoice date must be on or after the receipt date and an open fiscal period. Preserve the receipt gross and the existing reservations, numbering, posting links and allocation contract.
- `GenerateTaxAdvanceVm` additionally accepts optional `details` (1,000 chars), `description` (250 chars) and `documentPaths` (up to five). Only the chosen receipt, date and these optional inputs are client-owned. Saved details add `details`, `description`, `advanceAccount` and `documentPaths`. Generate validates private attachment ownership and claims in the reservation transaction. The existing `TaxAdvanceInvoice.Documents` relationship is the attachment owner.
- Private attachments use `TaxAdvanceDocuments`, the existing Media upload/cleanup transport and `GET /Media/tax-advance-document?path=...`. Upload and cleanup require `Invoice.GenerateTaxAdvance` on a transactable actor and only pending uploader-owned paths can be deleted. Download follows `Invoice.GetTaxAdvance` and the saved invoice branch. Read-only account labels are calculated by the server and must be interpreted as saved only when derived from the posted journal.
- Implement the backend and Angular slices against this contract, then review the combined scoped diffs and syntax. No application build or automated tests were authorized. The tax return already classifies zero-rated and exempt amounts separately from a saved tax treatment. Save the treatment on new Advance Tax invoices in one nullable `CustomerTaxRule` column and use it in that tax-return projection. Historic entries keep their stored amounts and a null treatment without backfill.

## Customer picker clarification

The owner requested a searchable, selectable customer and clarified that the account in the detail line is fixed by configuration. The customer is an optional receipt filter. The selected receipt continues to supply the invoice customer. Changing or clearing the filter clears the prior receipt and queries eligible receipts again.

| Concern | Canonical block and reference | Shared owner and source conformance |
|---|---|---|
| Customer selection in the routed invoice editor | UI16 and the Invoice core editor customer lookup | `CustomerService` and `ReferenceLookupBindings` provide the existing `Customer.Lookup` options. The create screen sends `customerId` through the existing receipt filter. Receipt-first creation remains available. |
| Detail-line posting account | BE15 and `InvoiceAccountingService.ResolveRevenueAccountAsync` | The candidate displays the `CustomerAdvances` link. Saved details display the posted account. The create payload continues to carry the receipt ID and invoice inputs. |

### Account visibility on create

The owner reported that the configured account was missing from the detail row. The create editor previously needed a selected receipt to display it. The existing `TaxAdvanceCandidates` envelope now supplies the configured `CustomerAdvances` account label on every successful result, including an empty list. The same endpoint permission, posting resolver and write contract apply. A missing link is shown inline. The saved invoice still reads its account from its journal.

A read-only query on the verified hosted development database found one tenant with active Advance Tax invoices and one valid posting link for it, `1-01-004-003` Customer Advances. Two of its three active invoices had the matching journal line. The third had no journal ID. No data was changed.

Source checks covered syntax for five C# files and seven frontend files, plus ESLint for the seven frontend files. Build, tests and application verification remain pending. Suggested commits are `fix(invoice): return the configured advance account with receipt candidates`, `fix(invoice): show the advance account before receipt selection` and `docs(invoice): record advance account visibility`.

### Deferred revenue posting

The owner approved changing the account for net advances to the existing general `DeferredRevenue` link, which Sigma classifies as a current liability under BE15. The create preview and `InvoiceAccountingService` both resolve this link through `JournalVoucherResolver`. In the verified development database, the link points to active posting account `2-04-005` Deferred Rental Revenue. The chart does not contain an account named Deferred Income Corporate for the tenant with Advance Tax invoices.

The saved invoice shows the account actually used in its journal. Allocations reverse the original saved credit lines, including VAT where applicable. Previously posted journals and Link Accounts data need no migration or rewrite.

Scoped syntax checks passed for two C# files and four frontend files, and ESLint passed for the four frontend files. Build and automated tests were excluded by the owner. Application verification remains pending. Suggested commits are `fix(invoice): post advance tax to deferred revenue`, `fix(invoice): label the deferred revenue account` and `docs(invoice): record the deferred revenue decision`.

### Editable net amount and partial receipts

The owner requested an editable net amount and read-only tax. This supersedes the earlier one-invoice-per-receipt rule. The create flow defaults to the full unreserved gross and permits a smaller positive net in the currency's precision. Tax is derived from the customer treatment and the configured standard rate. Using the full remaining balance preserves the inclusive split. A smaller net uses the standard net-to-tax calculation.

| Concern | Canonical block and reference | Shared owner and source conformance |
|---|---|---|
| Money input and preview | Financial-number policy and the Receipt editor | The editor reuses exact text validation and preview arithmetic. The generate request carries only the editable net and the observed receipt balance. The backend recalculates VAT. |
| Receipt capacity and concurrency | BE8/15 and existing advance receipt reservation | Each invoice reserves its own gross against the source receipt inside the existing allocation write lock. The observed balance rejects stale submissions and replays. Receipts with a prior unreconciled invoice cannot be billed again. |
| Saved invoice and allocation | Existing posted advance journal and `HasCompleteTaxAdvanceReceiptReservationAsync` | Each saved invoice retains one reservation covering its own total against the original receipt credit. The existing model and journal tables support several reservations for the same receipt. No schema or data change is required. |

The verified development database has a nonunique index on `JournalVoucherAllocation.ReceiptId`. No database writes were performed. Suggested commits are `feat(invoice): reserve partial advance receipt balances`, `feat(invoice): edit advance net amount and preview VAT` and `docs(invoice): record partial advance receipt behavior`.

### Optional receipt for new invoices

The owner asked to allow saving without a receipt, as in Speed's `MakeReceiptOptionalInAdvanceTaxInvoice` mode. When a receipt is omitted, require a visible active customer, a permitted active posting branch, a positive net amount and a request ID. The standalone invoice posts a base-currency receivable and the existing deferred revenue and VAT credits. A receipt-backed invoice keeps its existing origin and capacity checks. The editor permits net entry before selecting a receipt and preserves a manually entered value.

The existing customer receipt flow can settle the standalone invoice receivable. Only effective posted customer receipt allocations covering the full original invoice gross make this advance available for allocation. An unpaid standalone invoice shows an awaiting-payment state. A receipt-backed invoice continues to require a valid source reservation. The existing nullable receipt fields identify standalone invoices and no schema migration is needed.

### Live tax preview

The editor previews tax using the server's configured standard rate while customer treatment and receipt data are unavailable. It marks that amount as an estimate and uses the selected customer's treatment or receipt rate when available. Receipt balance validation runs independently of the preview. Generation still requires an eligible customer treatment for standalone creation and revalidates receipt capacity when a receipt is selected.

Suggested commits are `fix(invoice): return advance tax preview rate before customer selection`, `fix(invoice): keep advance tax preview responsive to amount edits` and `docs(invoice): describe provisional advance tax preview`.

### Posting branch from customer data

The owner requested a read-only branch sourced from the customer. For a standalone invoice, the same lookup that provides customer tax treatment now returns the saved customer branch and its posting availability. Generation re-reads the customer branch and checks its active status and write scope. The observed branch ID is a stale-data check only. Receipt-backed invoices display and post to the source receipt or journal branch. Saved invoices display their persisted branch.

Suggested commits are `fix(invoice): derive standalone advance branch from customer`, `fix(invoice): show the advance customer branch read-only` and `docs(invoice): record advance branch derivation`.

### Single persistence boundary for generation

The owner requested a faster save. The latest observed standalone invoice in development had 9.435 seconds between its first and last invoice audit events. The journal's first audit event occurred 6.312 seconds after the invoice's first event. These are internal audit intervals for a single save, not end-to-end HTTP timing.

The journal resolver now separates validation and staging from its save, with the full existing validation retained. Advance Tax stages the posted journal, links the invoice and optional receipt reservation through their EF navigations, and flushes the aggregate once within its existing allocation transaction. The previous flow flushed the invoice, journal and link separately. The repository assigns document numbers as before, and the persistence currency checks support temporary journal and line keys. Runtime timings after this change remain pending.

Suggested commits are `perf(invoice): save advance tax and its journal together` and `docs(invoice): record advance tax save timing and persistence change`.

### Attach receipt to an existing draft

The owner approved matching the Attach Receipt action in the supplied Speed screenshots under Sigma's shared approval workflow. [Speed C1312](../../references/speed-analysis/2026-10-28/readable/controllers/C1312--tenant.views.crs.vouchers.invoices.attachReceiptModal.js) shows a receipt-number search scoped to the invoice customer and a separate save operation. Sigma displays customer and invoice number as read-only and uses its existing editor dialog and searchable receipt selection.

The unified row action is available only for an unposted Advance Tax draft without receipt metadata or journal allocations. Its routes reuse the Advance Tax view, candidate and generation grants and enforce transaction access to the saved branch. Options require a posted advance receipt for the same customer, branch and currency, dated on or before the invoice date, with available balance covering the entire saved gross. The request carries the receipt ID only.

Save acquires the invoice lock before the receipt allocation lock, rechecks both records, assigns the advance receipt's account to the draft debit and creates one receipt reservation. The saved net, tax, gross, credit accounts and invoice number remain in place. The final approval of the new document revision posts the prepared journal and makes the allocation effective. A retry of the same successful attachment acknowledges the existing reservation. Posted standalone invoices continue to be paid through the customer receipt workflow. No new edit, delete or unapprove permissions are introduced.

No schema change or data migration applies. Verify a successful attachment, absence of ledger effect before approval, a matching posting after approval, exclusion of already-linked and posted rows, insufficient/stale balances, duplicate requests, same versus different branches and cleared search text. Runtime acceptance and build/test execution remain pending.

### Collect a posted standalone invoice and allocate the funded advance

The owner approved the action order in the unified invoices list. A draft without a receipt offers Attach Receipt. A posted standalone advance invoice with an open receivable offers Collect Invoice to users who can create customer receipts and read receivables in the saved branch. The existing receipt editor opens with the customer, branch and invoice's receivable line selected. It fetches the current due amount before proposing a receipt and uses the existing receipt approval and posting workflow.

Allocate becomes available once approved, posted customer receipts cover the standalone invoice in full, or a receipt-backed invoice has a complete effective advance receipt reservation. The list, allocation details and allocation writer share the funding calculation. A fully allocated advance retains Allocate for its history and displays the previous allocations with zero remaining balance. The change requires no migration.

The receipt editor and financial action dialog remain the shared owners under UI7 and UI13. Source review covers draft, unpaid and partially paid standalone, funded standalone and receipt-backed, and fully allocated states. Runtime checks remain pending for those states, branch and permission changes, and a concurrent receipt approval between list read and receipt save.

### Cancel a posted allocation

The supplied Speed screenshots and local Speed controller C1310 show that an allocated advance remains accessible, the Delete ATI Reversal setting controls removal, and the request selects a reversal voucher. After confirmation, the same window reloads the previous allocations and open items. Sigma uses the existing Delete ATI Reversal setting, Invoice.AllocateTaxAdvance permission and persisted transaction branch scope.

Each row groups the original source links by generated reversal voucher, including when revenue and VAT used separate debit lines. Cancellation acts on the entire voucher under the same ledger allocation lock as allocation writes. It validates the advance, the voucher, and the incoming and outgoing links, then voids the generated voucher with actor and timestamp using the existing fiscal-period rule. The invoice, receipt and original allocation links remain available for audit. The ineffective links release capacity on both sides. The dialog reloads its balances and pending invoices without closing. Eligibility to allocate to opening balance entries is outside the scope of this cancellation action.

UI7 and UI13 owners are the shared data-table single action, confirmation and editor dialogs. No migration applies. Runtime acceptance remains pending for the setting off and on, cancellation of a fully and partially allocated advance, multiple target invoices in one voucher, retry, cross-branch attempts, and a closed fiscal period.

### 16 December 2026 · Local verification update

[Cycle 06](SystemAudit/PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-06) verified the setting off and on, full and partial consumption, separate and multi-target bridges, repeated cancellation, and restoring original amounts. A reused detail route clears stale identity and pending print work. Missing and unlinked records have separate messages. Saved fields wrap in print. Cross-branch cancellation, closed-period behavior and owner acceptance remain pending. No change to the frozen allocation policy.
