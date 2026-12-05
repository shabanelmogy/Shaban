# Supplemental lease invoices

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Basis | Owner confirmation to continue the same Lease invoice workflow. Lease end-to-end findings L2 and L3. |

Use the existing Lease candidate, preview, generation and approval actions. When closing adds a positive excess mileage or early termination charge after a live invoice already covers its service endpoint, store the original period item on the charge. Group the available charges for that period into one supplemental draft. Expose the original invoice number and distinguish the candidate from a periodic rent candidate. Only a posted original supplies a supplemental candidate. If the original is released before a supplement exists, periodic billing can include those charges. A live supplemental invoice reserves each exact charge identity. A released supplemental source can be generated again. Supplemental items never reserve periodic coverage.

Reprice the selected positive amounts on the server under the existing Lease invoice tax, journal and approval rules. The request identifies the agreement, period and optional original period item. Client amounts are display-only. Generate uses the existing preview fingerprint, transaction and source checks. Preserve original documents, and keep debit-note and credit-note workflows outside this change. A negative early-return adjustment on a posted original remains subject to its existing financial approval.

Billing History shows the actual posted invoice receivable using effective allocations, with unbilled supplemental fees and invoice drafts displayed independently. Keep expected contract charges and deposits as separate measures. Use the same posted-balance attribution checks as the approved Rental settlement path.

## Implementation reconciliation

| Concern | Evidence |
|---|---|
| Close and source ownership | LeaseAgreementService saves the live original period item on each generated close fee. LeaseInvoiceSourceService reads matching, visible, posted originals and excludes reserved supplemental fees from periodic amounts. Generation rechecks the source fingerprint and live reservations under the invoice writer lock. The separate unique index reserves each charge. |
| Draft and lifecycle | LeaseInvoiceGenerationService creates one draft per original period with one saved item per closing fee and allocated tax. InvoiceActionService verifies the original and the saved sources before posting. Void and delete use the existing release owner. A live supplemental invoice blocks releasing its original. |
| Screen and report | The existing Invoice Lease generator, saved invoice details and agreement Billing History identify the original invoice. Billing History displays posted receivables, draft amounts and pending supplemental charges. Sale by Invoice includes supplemental revenue without generating extra rental days. The bilingual Lease guide covers finding, previewing and generating the draft. No new route, permission, cache or loading owner was needed. |
| Migration | `20261204084546_TrackLeaseSupplementalInvoiceSources` depends on `20261204082934_TrackLeaseCloseGeneratedCharges`. The generated SQL adds two nullable foreign keys with restrictive delete behavior, an index for live supplemental source exclusivity and a separate periodic uniqueness filter. The snapshot delta contains only the Lease relationships and indexes. No verified experimental ERP SQL target is configured. Both migrations remain unapplied, and no old fee was inferred or backfilled. |
| Build and scope | The focused .NET test command built the affected ERP and test projects. Angular passed `ngc -p tsconfig.app.json --noEmit`. ESLint passed the eleven changed Angular files. The recipe check passed all eight packets. Scoped diffs were reviewed without applying unrelated changes. |
| Tests | The four focused Lease .NET classes passed 22/22. The focused Angular Lease generation spec passed 3/3 using a temporary tsconfig. InvoiceSaleReportTests passed three cases and failed three during the note query materialization with a nullable-value exception. The failing stack is in InvoiceSaleNoteLines, which was outside this implementation. |
| Pending runtime | After applying both migrations on the verified target, close a lease with a posted original, see one supplemental draft with its source references, approve it, allocate a receipt and compare the open receivable. Check the rejected duplicate, release of a supplemental draft, and original invoice protection on SQL Server. |
| Suggested commits | Backend `feat(lease): generate supplemental invoices from close fees`. Angular `feat(lease): show supplemental sources and posted receivables`. Documentation `docs(lease): record supplemental billing and validation`. |

## Database application follow-up

On 2026-12-04, verified the configured experimental target `SQL5106 / db_a82a9c_sigmaoperations1` and the applied baseline `20261204080011_LockRentalAgreementMasterQuotePrice`. Applied `20261204082934_TrackLeaseCloseGeneratedCharges` and `20261204084546_TrackLeaseSupplementalInvoiceSources` in that order in one transaction. After a first attempt rolled back, the successful run executed the reviewed DDL statements in separate batches so the new columns were available when SQL Server compiled the filtered indexes.

A fresh connection confirmed both EF history entries, all three columns, both filtered unique indexes and both restrictive foreign keys. The transaction verified that the rest of EF history was unchanged and that both foreign keys were trusted. The charge and invoice-item tables each contained zero rows before and after the migration. Application workflow acceptance remains pending.
