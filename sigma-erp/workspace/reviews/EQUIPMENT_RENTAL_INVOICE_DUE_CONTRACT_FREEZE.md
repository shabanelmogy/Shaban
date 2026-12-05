# Equipment Rental Invoice due-generation contract

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Date | 2026-12-03 |

The owner authorized matching the Speed generation screen. S1 and the Speed equipment invoice generation controller establish cutoff/customer/agreement search, due rows, batch selection and per-row results. The Speed master agreement controller establishes the customer billing-rule and individual/company defaults. Full parity for proprietary due-date internals is not evidenced. The rules below apply existing Sigma billing data and financial safeguards.

| Concern | Canonical owner / implementation |
|---|---|
| Entry and selection | Unified Invoice Equipment type routes to the source-generation workspace. Shared FilterPanel/DataTable and the registered direct saved invoice route own filtering, selection and navigation. The original single-delivery billing action remains available. |
| Search and ownership | `GET EquipmentRentalInvoice/due` and `GET .../due/agreements` reuse the Preview permission and repository branch scope. Agreement options are linked to the selected customer. Customer lookup uses its existing cached owner and permission. Due rows and agreement options are operational reads. |
| Periods and date | Resolve Date-to-Date, Calendar Month and Thirty Days from customer billing and existing individual/company Settings Common defaults. Date-to-Date uses the billing unit's daily, weekly or monthly anchor; hourly uses monthly scheduling and approved source sheets. Monthly pricing uses the corresponding anchor, actual calendar-month days, or thirty days. The cutoff and physical return cap coverage. In advance mode the invoice date is the first included day; in post mode it is the last included day, and incomplete open cycles wait. Approved sheets are kept whole across period boundaries. This preset does not invoice future use beyond the cutoff. |
| Generate | `POST EquipmentRentalInvoice/generate-due` reuses Generate under the existing SalesAgreement write lock. It re-reads selected due keys, rechecks each delivery's existing pricing, coverage and time-sheet contract, and returns saved draft IDs and numbers or row errors. Request batches are limited to ten selections. Unselected rows are never submitted. |
| Identity and ledger | One draft per delivery and billable period. Prices, tax, quantities, invoice dates and rule are supplied by the backend. Existing finance approval posts the saved draft. The optional Speed merged-invoice path is outside S1 and the current one-delivery ownership contract. No data migration is needed. |
| Performance | One bounded source query followed by batched rates, coverage and approved sheets. The search caps displayed results at 250 and asks the operator to narrow an oversized source search rather than silently dropping deliveries. Generation uses existing validations and persists each draft with its sheet associations together. Runtime and SQL-plan measurements remain pending. |

Suggested commits are `feat(invoice): generate due equipment rental invoices in batches`, `feat(invoice): add the equipment due generation workspace` and `docs(invoice): record equipment generation parity contract`.
