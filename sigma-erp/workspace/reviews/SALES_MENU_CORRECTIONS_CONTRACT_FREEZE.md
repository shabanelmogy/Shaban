# Sales menu corrective implementation

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Date | 2026-12-06 |
| Authorization | Owner requested implementation of the review changes and authorized appropriate choices from Speed or established business practice |
| Input | SALES_MENU_END_TO_END_FULL_STACK_REVIEW.md and approved end-to-end plan |

## Scope and consumed contract

Implement S26-01 through S26-07 and the R26-01 single-rate VAT continuity defect.
R26-02's additional reference features remain future extensions. Preserve the
current single-rate agreement contract and its explicit mixed-rate conversion
guard. No new vehicle exchange, finance interest, cheque execution or cross-branch
transfer journal is introduced.

1. Effective approved receipt collection remains the current paid/schedule
   fact. Financial close additionally requires effective paired allocations
   against every posted source-invoice customer debit. Reuse
   JournalVoucherAllocation and WhereLedgerEffective. Match only exact source
   invoices, tenant, customer, account, currency and saved branch. Use available
   unapplied credit from agreement/quotation receipts oldest-first, and invoice
   debits oldest-first. A credit cannot be consumed twice. New invoices and
   receipt approval may match compatible existing sources, and Close rechecks
   and matches inside sale Serializable -> allocation lock order. An unmatched
   cross-branch credit remains unapplied. Every debit must be settled before
   closing. Block explicit allocations of Sales-linked receipts to unrelated
   source invoices. Keep generic reversal/allocation protections and source
   history. No new receipt-editable amount or parallel payment table.
2. Read the configured currency precision through existing owners. Persist
   Sales money at the shared ledger amount storage scale. Remove fixed
   two-place rounding in current quotation and agreement paths. Round document
   VAT once by rate, allocate resulting tax to saved lines with a deterministic
   minor-unit remainder, and use those saved line amounts in totals/previews.
   Preserve accepted uniform-rate net/tax/total on quotation conversion.
   The supported stage invoice, unit cost and installment sum invariants remain.
3. Agreement terms accept the quotation's existing 10,000 characters through
   DTO, EF, service and editor. Preserve the accepted text.
4. Quotation and agreement editor identities follow actual route param/query
   changes, invalidate/cancel old reads and reset record-bound state. Protect
   draft exit, sent-write lifetime and session/access fencing. Save always
   targets the currently loaded record. Reuse Fleet's existing route pattern
   and shared editor owners.
5. Remove successful-empty handling of missing invoice tables. Required
   schema failure follows the ordinary read error/retry owner.
6. SalesAgreement Closed and Cancelled block sidecar workflow reversal in
   DocumentApprovalSourceReader. Existing open/editable tracking remains.
7. SalesAgreement list accepts only documented direct filters, grid and sort
   fields. Default omitted/partial paging to a bounded page with maximum100,
   preserve normal UI defaults and all-page export helper.

## Ownership and dependencies

Root owns SalesAgreementService and settlement/Receipt integration, source
error resources, user guide, migration creation/application, builds/tests,
cross-file integration and final reconciliation.

Backend worker owns SalesQuotation domain/service, Sales monetary EF configs,
agreement terms DTO/config, approval reader and ReviewedListFields plus their
focused tests. It reports exact calculation signatures and money precision
requirements for root. It does not edit SalesAgreementService, Receipt files,
resources, migration/snapshot or frontend.

Frontend worker owns SalesQuotation and SalesAgreement detail component
TS/HTML and related tests, quotation models if required, and action-dialog
precision handling. It does not edit root guide, resources, backend or unrelated
Fleet work. Shared calculations reuse the existing financial-number owner.

## Verification and rollout

Source correction during implementation, 2026-12-06. The shared
FinancialNumberPolicyResolver already refuses base precision above
LedgerAmountStorageDecimalPlaces=2. The review's three-decimal persistence
example is outside the supported ledger contract. Point2 consumes the current
shared storage scale and fixes hard-coded rounding for supported base
precision0/1/2. Verify precision3 rejection. Expanding ledger storage is outside
this correction and no monetary column widening is required.

Focused regressions cover source settlement, same-branch exact identity and
double-use, currency0/1/2 precision and unsupported3 rejection, accepted quote VAT,
long terms, route replacement, schema error propagation, terminal reversal
and rejected list inputs/bounded paging. Execute affected .NET and Angular
specifications and changed-file lint, then scoped application builds.

Generate the scoped EF migration after model changes. Inspect SQL, target,
baseline and dependent rows before applying on a verified experimental database.
Preserve current user/peer files and unrelated migrations. Deployment and visual/
browser acceptance retain the workspace boundary. Update the bilingual Sales
guide and record every executed command and pending acceptance in the review.
