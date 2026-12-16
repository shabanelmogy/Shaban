| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Date | 2026-10-26 |

# Receipts frozen source and API handoff

User authorizes completing screenshot-backed Receipt. Existing canonical owner
decisions settle Save=draft, Approve=posting, reasoned UnApprove/Reject with
terminal Rejected, retained source/JV Void without reversal, GeneralReceipt
credit=chosen posting account, AdvanceReceipt credit=party, Deposit credit=
CustomerDepositsPayable. Old card contract remains: gross receipt, BankId for
transfer, card fee/VAT snapshot; settlement owns fee posting, no duplicate fee.

## List, routes and contracts

Authenticated GET /Receipt uses standard ListSmBase/Results<ReceiptListVM>, real
server Count/page/sort/filter; GET all uses same projection. No ListVM child
collections/card editor/audit flags. Grid fields in order (Actions first):
no,date,contact,contactCode,createdBy,agreementNo,quotationNo,amount,
receiptType,allocationStatus,approvalStatus,isVoided. Amount numeric money.
Minimum action fields: id,currencyCode,journalVoucherId,canEdit,canDelete,
canApprove,canUnapprove,canReject,canVoid,canJournal. No client ledger calculation.

Filters: no,agreementNo,receiptType,branchId,fromDate,toDate,paymentMethodId,
contactId,allocationStatus,voidedOnly,grid. False/absent voidedOnly means no
void restriction; true means only canceled. No hides-canceled default invented.
Agreement search includes actual Receipt.Agreement.No, SalesAgreement.No and
CustomerDeposit.Booking.No when the persisted link proves it; no BookingId field
invented on Receipt. quotationNo from SalesQuotation.No. Party display/code
prefers Contact then Customer, only owned live labels. createdBy is saved actor.
Numeric enum values unchanged. Dates calendar strings. Complete export/report
fetch all pages under same applied query, never export only visible rows.

Routes: /Receipt list, /Receipt/create, /Receipt/view/:id, /Receipt/edit/:id;
/Receipt/details/:id compatibility -> view. Actual editor still supports existing
embedded/modal inputs/outputs (sales/rental/lease/invoice callers); inspect and
preserve them. Shared block sigma-route-host ONLY for direct route, no local row
host geometry. Inner workspace owns one scroll region; source plus UI29 width
matrix required for empty/loading/error/populated states.

Add/Update retain current client inputs: salesQuotationId,salesAgreementId,
customerId,receiptType,date,branchId,contactId,amount,amountInWords,paymentMethodId,
bankId,detail,additionalDetail,documents,agreementId,transactionNo,batchNo,
lastFourDigits,expiry,allocationDetails. Add optional creditAccountId only for
GeneralReceipt; clear on other types. No currency write (current server source/
base authority), tenant/no/status/audit/calculated fees. Update adds id. Equal
contact/customer when both given, selected party preserved for historical source
contexts. General allows no party with valid chosen posting account. Other types
require existing party and appropriate existing source context. Reject malformed
IDs/enums/required dates/nonpositive or unrepresentable money, invalid references.

Detail retains existing fields plus no,contact/customer labels+contactCode,
branch/paymentMethod/bank labels,creditAccountId/creditAccountName,
approvalStatus,isVoided,journalVoucherId,canEdit,canDelete,canApprove,
canUnapprove,canReject,canVoid,canJournal. Allocation detail adds id and
targetJournalVoucherDetailId,voucherType to existing saved snapshot; no need
to return tenant/audit fields. Approval context and action flags backend-owned.

Party eligibility clarification (owner question2026-10-26): Partner is storage,
not unrestricted picker eligibility. Contact/Advance/AdvanceTax/AssetSale/Deposit
require Individual or Company customer; StaffReceipt requires PartnerType.Staff.
GeneralReceipt uses the chosen credit account, no customer requirement and no
receivable allocation. Both IDs when supplied must equal; retain historical
incompatible special receipts read-only, do not relabel/backfill them. UI labels
Customer for customer types and Staff for staff type. New GET /Receipt/parties
?receiptType= numeric -> Results<DropdownDto> uses this authoritative eligibility,
owned live active choices, no cache opt-in. Direct read keeps current policy;
no broad Partner/GetSelect picker. General returns no party choices.

The owner requested separate Customer Receipt and Supplier Receipt choices on 2026-12-09. Customer Receipt retains `ContactReceipt` (0). The standalone `SupplierReceipt` (7) uses the same stored partner reference and requires an active supplier in the current tenant. The typed party read and receipt writes require Supplier Lookup for this choice. The editor uses the Supplier reference for its currency default and the saved receipt snapshot for a retained document. The existing Receipt journal owner debits the collection account and credits the supplier’s linked account. Customer contacts and customer documents are excluded from Supplier Receipt.

The owner extended the Payment editor pattern to Receipt. Create and Edit show a single Party Receipt choice followed immediately by Customer and Supplier radios. A newly selected party receipt defaults to Customer. Saved receipts restore the radio from the stored receipt type. Source-linked contexts retain their source party. Receipt writes, filter values and displayed register labels keep the concrete Customer Receipt and Supplier Receipt types.

## Receivable allocation: exact ledger targets, one source authority

The owner extended the editor Allocation tab to Supplier Receipt. A typed Supplier Receipt lookup requires Receipt Receivables and Supplier Lookup. Its eligible targets are the positive, unallocated supplier debit lines on approved standalone Supplier Payment and Advance Payment journals with one authoritative payment owner, plus eligible manual journal lines. Use the same supplier, linked account, branch and base currency. The existing Receipt draft allocation inputs, balance checks, approval transaction and credit-line settlement apply. The separate posted receipt allocation action retains its existing type eligibility.

New GET /Receipt/receivables?partnerId=&branchId=&receiptId= (optional) returns
Result<List<ReceiptReceivableVM>>; bounded complete max500 candidates (fail on501,
not truncate), no financial cache. partnerId+branchId required positive; resolve
owned partner/control account and base currency. receiptId must be current owned
record/context when supplied. Response rows:
targetJournalVoucherDetailId:int,voucherType:string (Invoice or JV),voucherNo:string?,
date:DateTime,detail:string?,amount:decimal,alreadyAllocated:decimal,
allocatedNow:decimal,due:decimal. For existing record, retain selected targets
and saved amounts even when no longer eligible, with issue:string? blocking Save/
Approve. No posted/edit mutation via this read.

Candidate = owned/live positive one-sided DEBIT ledger line with matching
PartnerId, partner account, effective branch and base currency; owned/live parent
JV posted+approved+nonvoid, foreign ambiguity excluded. Invoice label only when
actual owned effective invoice links prove provenance (InvoiceBase includes all
concrete types); otherwise eligible manual JournalVoucher JV, not arbitrary other
source-owned vouchers. Branch/currency/account/sides must match; exclude own JV.
Amount from debit line, never screenshot negative Due. AlreadyAllocated sums all
effective JournalVoucherAllocation rows on BOTH line sides and conservative
legacy unpaired header links. Batched/projection queries, no per-row database.

Draft allocation input: {id?:int,creditNoteAllocationDetailId?:int|null,
targetJournalVoucherDetailId?:int|null,allocatedNow:decimal}. Only new target ID
plus amount is authoritative; no client snapshots. Reject duplicate targets,
nonpositive sent amounts, over-row-capacity or total>receipt amount, invalid
owner row IDs, wrong context and scale. UI sends selected positive rows only,
all saved selections in full snapshot. Legacy CreditNoteAllocationDetailId rows
remain readable and are not converted to invoices; positive legacy write/approval
blocked with localized migration-required explanation. No legacy backfill.
Advance/AdvanceTax/Deposit/General do not accept allocation rows; preserve their
separate workflows. Contact/Staff/AssetSale use eligible matching ledger targets.

Persist nullable TargetJournalVoucherDetailId FK on ReceiptAllocationDetail
(restrict delete), server-owned snapshots. Retained row IDs/No/audit survive
tracked reconciliation; removed rows deleted through existing owner semantics.
Save records intent only. Approve revalidates all targets under existing lock,
posts receipt JV then creates JournalVoucherAllocation with target JV/id as
JournalVoucherId/DetailId and ReceiptId + own JV/credit line as other side.
Use existing allocation engine if its direction/contracts match; otherwise a
receipt-owned adapter preserving that engine's exact invariants, not duplicate
state/reader semantics. Full operation atomic across intermediate saves.
Do not settle cash debit line: source credit partner/control line only.
Save/Approve total allocation can be less than receipt amount (on-account rest).
Do not reserve ledger capacity for pending drafts; Approve can conflict and must
fail safely. No automatic allocation retries. UnApprove/Void blocked by active
allocations; no invented automatic removal/cancellation allocation.

## Lifecycle, history and compatibility

Keep lock order existing SalesAgreement -> JournalVoucherAllocation; all writes,
including activation/batch/legacy toggles, use or reject through same owner.
Save unposted JV only and NotApproved default; edit/delete only eligible pending
draft, no active settlement/downstream/source lock or inconsistent linked JV.
Rejected terminal cannot edit/delete/reapprove. Posted no delete. New records
manual single-step approval; existing enum0 Approved,1 NotApproved,2 Rejected.

GET /Receipt/{id}/approval -> Result<ReceiptApprovalVM> compatible shared
DocumentApprovalContext: recordId,no,approvalStatus,isLegacyUnproven,isVoided,
canApprove,canReject,canUnapprove,history[]. History id,approvalStatus,
previousStatus,reason,statusDate,user. POST same /approval body
{approvalStatus:0|1|2,reason?:string}; UnApprove/Reject require nonblank trimmed
reason<=500. Persist ReceiptApprovalLog in own file+configuration+DbContext;
do not fabricate legacy history/actors. Journal approval follows source action.

POST /Receipt/{id}/void {reason:string} requires Approved nonvoid valid effective
owned journal, original open period, no settlement/allocation/source blockers;
marks retained source+JV voided together. Add Receipt VoidReason(max500),
VoidedAt,VoidedBy(max50); derive actor server-side via existing HttpContext and
retain audit. No new UI UnVoid. Preserve historical compatibility ToggleVoid
only existing verified transition and route through same guards; canonical
reasoned void is used by new UI. Old ToggleApproval may approve only Pending,
never silently reasonless UnApprove/Reject; return explicit business error for
missing required reason rather than bypass history.

GET /Receipt/{id}/journal -> Result<List<VoucherJournalLineDto>> shared read
dialog (local progress); retained source-owned JV readable inclvoid history,
tenant-check children/labels. GET /Receipt/{id}/log -> standard action log
existing auditcapture, root+owned allocation/decision children only, bounded.
Captured legacy missing changes aren't reconstructed. Shared approval tab and
status modal consume same endpoint; Log remains independent.

Special direct PDC/deposit-used receipts or ambiguous/unproven source journals
remain read-only from generic editor/actions; do not require PaymentMethod on
PDC-generated historical read, do not migrate their producer effects. Existing
sales/rental/lease/deposit, card/bank rules and source guards preserved. Existing
payment-method contract superseded only for incorrect list/receivable source;
not its payment/card/BankId accounting. No broad FX or tax-policy changes.

## UI/shared/cache/performance/ownership

Saved Receipt view uses the existing read-value and status styles. Its routed header keeps the receipt number in the subtitle and shows the current approval or void status in the fourth voucher field. Saved notes and amount in words wrap across lines, and optional details appear when the receipt contains values. Card dates and values come from the saved receipt. Foreign currency rate presentation uses the saved quote and the shared currency rate component, with no editor currency lookup in View. The editor controls and print template keep their existing behavior.

List/editor all typed, shared filter/date/money/status/table/actions/confirm/
reason/approval/journal/log/print/export/DocumentUploadTracker. Never blank error
callbacks, double success, hardcoded business labels or local palette. Global
progress for page reads/writes/export; local auxiliary lookups and body-appended
read dialogs, silent retained reference refresh. Cache only actual opted sources
(Branch/Customer/PaymentMethod etc); operational agreements/banks unless opted
remain direct with explicit reasons. Bootstrap finite then watch once; preserve
selected labels/draft, clear context and teardown. No new global caching.

Receipt save review (2026-12-09): the editor validates the draft, sends its POST or PUT, completes any pending attachment cleanup, and reloads the receipt list or saved print route. The server now reuses the authoritative party eligibility check, skips the base-precision read for empty allocation inputs while still removing cleared rows, reads bank existence and currency together, and rechecks an unchanged sales source once on Edit. Normal standalone customer or supplier receipts without allocations execute two fewer database reads by source inspection. A bank transfer removes one further read, with another possible saving when both currency IDs are implicit. The receipt and journal still save under the existing transaction and write locks. The affected reads use existing keys or the base-currency lookup. No index change is proposed for their removal. Before/after elapsed time and lock waits need a measured save on the running instance.

New Receipt opening review (2026-12-09): `/Receipt/create` publishes branches, payment methods and currency policy as their individual reads complete. The editor and document currency field share the scoped inline-policy request. A forced read is reserved for retrying a failed policy. Ready results remain available when a receipt type or payment method requires a new accounts or bank lookup. Required reads still use Reference Lookup Status and preserve permission cancellation and retry. Amount-in-words settings load separately from opening and retain the existing automatic/manual behavior. Verify cold and warm opening time, and switching to General Receipt or Bank Transfer during a pending read, on the running application.

Import DDAS has no source contract: report explicit unsupported status and do
not offer fake functional importer. Do not guess CSV columns/duplicate behavior.
Report/Excel use complete filtered data; Print and Save&Print use saved server
snapshot shared report/print lifecycle. Guide created bilingually and registered.

Root owns list read partial/ReceiptListVM/controller/interface, read DTOs,
resources, locale/topic registration, audit integration/reviews. Backend worker
owns ReceiptService core+new lifecycle/allocation partials, Receipt/entity
allocation+approval models/configs/DbContext, write/detail/allocation/approval DTOs
and ReceiptProfiler. Frontend worker owns Receipt feature files+new vocab/topic.
No overlapping edits; coordinate exact method/interface names with root.
No migration/snapshot/build/test/browser/database/commit/push commands.

## Customer choices in the receipt editor — 2026-12-08

The owner clarified that the affected screen is Receipt and asked for a general rule for branch-dependent lookups. The receipt editor used only Receipt Type when loading parties. The selected document branch was only passed to the separate receivables read.

| Concern | Governing owner | Decision |
|---|---|---|
| Customer choices | UI16 and Receipt.Parties | Manual customer receipt types send the selected numeric BranchId to the existing direct lookup. It returns active, eligible Individual and Company customers assigned to that branch. Select a branch before choosing a customer. Unassigned customers have no evidence of eligibility for a selected branch. |
| Changing branch | Receipt editor and its existing party, contact and receivables streams | Clear the previous manual customer, company contact and dependent allocations. Replace the customer options and cancel the prior lookup. Keep the established staff, general receipt and source-owned flows. |
| Saved and linked values | Receipt Detail DTO and existing source contracts | Preserve the saved label for the unchanged receipt context. The register filter remains suitable for historical cross-branch receipts. Posting and source ownership remain governed by the existing receipt contracts. |
| Protected lookup | Receipt.Parties and the Branch Access context | With BranchId supplied, require a live, accessible branch in the tenant. Calls from the register without BranchId keep their established contract. |
### Owner amendment — General Receipt posting lines

The owner's December 8 General Receipt screenshot and follow-up select the
accounting-line workflow. Speed Receipts C1419 calculates the general receipt
amount as visible credits less visible debits and submits voucher lines. The
approved General Payment directions in the Payment ledger contract supply the
counterpart pattern. Receipt is the incoming direction.

| Surface | Frozen decision |
|---|---|
| Entry and display | Use the Sigma financial document editor (UI08/UI13/UI14). Header: type, date, branch, receipt amount and words, method, Detail and Additional Detail. General Receipt has no party or agreement field and uses the company's base currency via the shared currency policy. Present Account, Sub Lookup, Job, Description, Debit and Credit, row Add/Remove and column totals. Keep existing receipt document and print actions. General Receipt has no receivables or charge-distribution editor. |
| Transport | Existing Receipt Add/Update/Detail routes. Add/Update accept `postingLines` full snapshot: nullable owned `id`, positive `accountId`, optional `partnerId` and `jobId`, optional trimmed description up to 500 characters, exact decimal string debit and credit (zero on the unused side). Detail returns ordered `postingLines` with the same fields plus `accountName`, `partnerName` and `jobName` for the saved read. Other receipt types accept an empty or omitted collection. Keep the existing amount field for shared transport and derive the General Receipt amount authoritatively. |
| Authorization and validation | Existing Receipt.Create and Receipt.Update/View and transaction branch enforce the write. Use the same regulated leaf posting-account policy and optional sub-lookup selector as General Payment. Optional Job uses the existing authorized lookup and must belong to the receipt branch. Validate tenant, branch, references, line ownership, one positive side per row, 1–500 rows, representable base currency and a positive credit-minus-debit amount. Keep amount/words read-only in the General Receipt editor. |
| Persistence and posting | Store ordered receipt-owned lines in `ReceiptPostingLine`. Draft Save writes the receipt, its lines and a balanced unposted generated journal atomically. The journal copies each entered line and adds a debit for the net receipt on the existing collection-method account. That account cannot also appear in entered lines. Revalidate saved lines and the exact journal at approval, preserve other receipt journal shapes, and retain the existing unapproval/void and downstream-consumption guards. |
| Existing data | Preserve existing posted journals. On the verified experimental database adopt historical current General Receipts as a one-line snapshot only when their existing account, amount and journal line uniquely agree. Keep journals untouched. Report any nonmatching records; do not guess a classification. |


### Owner amendment — Advance Tax Receipt party type

The owner requested Customer and Supplier choices for Advance Tax Receipt. This extends the earlier party-eligibility rule for this subtype.

| Concern | Governing owner and reference | Decision |
|---|---|---|
| Party Type | UI08 and UI16, existing Advance Receipt selector and Receipt.Parties lookup | Standalone Advance Tax Receipt uses Customer or Supplier with Customer as the initial choice. Customer choices follow the selected branch. Supplier choices use the existing tenant-scoped active-supplier lookup and Supplier.Lookup prerequisite. Switch context using the existing dependent-field clearing and request cancellation. Restore the saved role from IsSupplierParty. Source-linked receipts keep the source customer. |
| Save and approval | BE8 and BE15, ReceiptService, PermissionPrerequisites and generated Receipt journal | Keep ReceiptType AdvanceTaxReceipt and store the existing partner ID. Require Supplier.Lookup for supplier writes; supplier receipts cannot carry a customer contact or agreement/quotation. Keep the current debit to the collection-method account and credit to the selected party's linked account. Approval revalidates the party and journal. The existing cash receipt does not add VAT posting, a tax adjustment or receivable allocation. |

### Owner amendment — Advance Tax Receipt Actions menu

The owner excluded Advance Tax Receipt from the register’s allocation actions. Apply this exception for both Customer and Supplier and for pending and approved rows. This revises the previous charge-type action visibility rule for this receipt type.

| Concern | Book and reference | Shared owner | Decision |
|---|---|---|---|
| Register row actions | Screen 08, UI7 and UI7/02. Payment register `list.component.ts` uses row eligibility for its allocation action. | `ActionButtonComponent` consumes the receipt register's `ActionList<ReceiptDTO>`. | Omit Allocation (Receivables), Allocation (Payables) and Allocation (Charges Types) for Advance Tax Receipt. Keep General Receipt's existing exclusion and the established row, branch and grant rules for other types. The change concerns menu visibility. Existing API contracts, saved charge classifications and posting remain governed by their existing rules. |

### Owner amendment — Staff Advance Receipt, Staff Loan Receipt and Deposit entry

| Concern | Evidence and shared owner | Decision |
|---|---|---|
| Entry and output | Owner screenshots 999 and 9999, Speed Receipts guide R0304 and C1419 lines 295–298, 519–527 and 1073–1077. UI08 and the existing routed Receipt editor, searchable selector, currency policy, form and attachment owners. | Add Staff Advance Receipt (8) and Staff Loan Receipt (9) to manual Create New Receipt and to register type filters and output. Use an active employee, date, branch, a positive amount in the base currency, amount in words, collection method, both detail fields and documents. Use existing Save and Save and Print. Omit customer links. Hide Deposit Receipt from the manual type selector. Source-owned deposit entry, filtering and saved receipt display retain the existing type. |
| Transport and access | BE8, BE14 and the existing Receipt service, branch scope and permission catalogue. | Store the new values in the existing Receipt type column and employee in the existing party ID. Use the Staff Receipt lookup and the existing Receipt permissions and action policy. No schema change, backfill or new permission is needed. |
| Approval and recovery | The owner followed up that both should use the same system as existing actions. BE15 and the Staff Receipt writer, `GetValidatedStaffAccountAsync`, receipt journal and Approval Status. Speed C1424 uses the common list lifecycle. | Save a pending receipt and a balanced generated draft journal. Debit the collection-method account and credit the existing linked employee account. Approval revalidates and posts through the common action. Use the Staff Receipt rules for ledger allocation, void and other actions. Payroll schedules and deduction installments remain owned by HRM. |

Implement the entry and lifecycle contract, then verify the real selector, staff-only lookup, journal construction, print entry and approval. No database backfill is in scope. Review the Angular, API and documentation diffs separately and reconcile the bilingual guide.

## 2026-12-15 · Receipt method branch eligibility

[Local reproduction](SystemAudit/PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-08) · The receipt writer accepts only eligible global methods or those of the actual receipt branch. Apply that existing rule to the editor. The receipt option endpoint retains its URL and Lookup permission. Reuse PaymentMethodOptionVM with id, value, type and nullable branchId. Keep global methods, exclude cheques and filter branch-bound choices to the actor’s visible branches in an enforced request. UI08 narrows the cached options to the selected branch. Retain historical labels in saved views. Changing branches clears an incompatible choice and its dependent details. Preserve the reference cache binding and invalidation, backend write guard, user settings and ordinary Payment methods. Document the behavior in both languages.
