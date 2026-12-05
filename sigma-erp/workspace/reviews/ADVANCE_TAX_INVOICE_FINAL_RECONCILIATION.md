# Advance Tax invoice refinement reconciliation

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Database migration | Applied and verified on hosted Sigma development |
| Date | 2026-12-03 |

The [source review](ADVANCE_TAX_INVOICE_FEATURE_REVIEW.md) and [implementation contract](ADVANCE_TAX_INVOICE_REFINEMENT_CONTRACT_FREEZE.md) establish the scope. Existing entry routes, numbering, receipt reservation, allocation and read-only lifecycle remain the owners.

| Concern | Owning block and source evidence | Result |
|---|---|---|
| Lookup and validation | BE7–9, BE15, `TaxAdvanceService.EligibleReceipts` | The server filters by receipt number or customer, preserves optional date/customer/branch filters, and returns up to 50 results. The same receipt state, ledger amount, scale, customer and branch constraints are used before generation. The query uses correlated ledger checks before the result limit. Runtime translation and timing remain pending. |
| Date and accounting | UI17/19, BE15, `TaxAdvanceService.GenerateTaxAdvanceCoreAsync`, `TaxAdvanceInvoice.ApplyReceiptAmount`, `InvoiceAccountingService` | The invoice date cannot precede the receipt and the journal still requires an open fiscal period. The configured account is displayed in the draft, and the posted credit line supplies the account in the saved view where identifiable. The server splits the gross using saved customer treatment and tenant standard VAT for standard-rated customers. Newly issued invoices persist their VAT treatment and rate. The tax return uses the saved treatment for the zero-rated/exempt distinction. |
| Editable fields | BE3, UI13/18, routed Tax Advance editor, `GenerateTaxAdvanceVm` | Date, receipt, optional details/description and up to five document paths are client inputs. The posted amount, tax, total, accounts, customer and branch are derived. The view returns saved metadata and reuses the existing print owner. |
| Documents | UI18/26/28, `DocumentUploadTracker`, private Media route and `TaxAdvanceInvoice.Documents` | Upload and draft cleanup use existing Media permissions and invoice generation authority. Download maps to `Invoice.GetTaxAdvance` and the saved invoice branch. Save and pending-file deletion share the allocation lock. The existing document relationship is used. |
| List and mapping | BE3/4/7, `InvoiceService.GetTaxAdvanceListAsync` | The existing list shows invoice number, invoice date and customer from `InvoiceListVM.No`, `.InvoiceDate` and `.Customer`; row identity and state hints serve the existing actions. The focused candidate/detail projections remain explicit. |
| User guide | `src/app/modules/UserGuide/content/invoice-guide.ts` | English and Arabic instructions cover finding an eligible receipt, the date boundary, computed values, attachments and opening the saved invoice. |

## Development database migration

Verified the configured hosted development target `db_a82a9c_sigmaoperations1` on `SQL5106.site4now.net`. Its latest EF migration was `20261203120000_AddExcessKmsInvoiceSource`, and the new column was absent. Applied the SQL equivalent of `20261203123000_AddTaxAdvanceInvoiceCustomerTaxRule` under the EF migration lock in one transaction and recorded EF product version `10.0.13`. A separate query confirmed the history entry, nullable integer column and all three pre-existing invoices with null in the new column. No backfill or posting ran.

## Verification

Source verification covered scoped Git whitespace checks, Roslyn syntax parsing of 18 C# files, the Angular template and TypeScript syntax, request/response names, private Media routing, bilingual resources and migration model consistency. The workspace's ESLint command `node node_modules/eslint/bin/eslint.js` returned exit 0 for seven changed frontend files. The database verification above is separate. No application build, automated tests, browser verification, application execution or deployment was initiated for this work. Pending runtime checks include a complete generation and allocation, standard/zero/exempt amounts and report boxes, duplicate and branch rejection, protected attachment lifecycle, and responsive/RTL rendering. No SQL timing was measured.

The implementation used two bounded workstreams for the Angular editor and private Media transport. Root owned the financial contract, posting, database migration and integration review. Suggested commits are `fix(invoice): reconcile advance tax receipt validation and posting` for the backend, `feat(invoice): improve advance tax receipt search and details` for the frontend and `docs(invoice): reconcile advance tax workflow refinement` for documentation.
