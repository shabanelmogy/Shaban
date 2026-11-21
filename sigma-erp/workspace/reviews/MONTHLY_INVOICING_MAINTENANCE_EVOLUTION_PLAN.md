# Monthly Invoicing Report — maintenance and evolution plan

| Item | Value |
| --- | --- |
| Status | Frozen |
| Owner verification pending | yes |
| Date | 2026-11-21 |

The owner requested “راجع التقرير وظبط المطلوب” with screenshot MI1 (`r.PNG`). This is a new read-only report behind an existing misrouted sidebar entry. Use Sigma UI screen 07 and backend pattern 5. The Bills/Vouchers page and its permission contract are outside scope. The Reports route, menu, vocabulary, guide and authorization files already contain unrelated working-tree changes.

| Area and current owner | Impact and decision | Evidence or ambiguity |
| --- | --- | --- |
| Reports menu `sideMenu.reportss.monthlyInvoicingReport` | Replace only its `/Bill` destination with a lazy Reports route and integrate the Reports guide. | There is no monthly invoicing component, API, or dedicated route in Sigma. |
| Customer Statement / Debitor Reconciliation | Keep the ledger and existing readers. Create a grouped monthly projection on posted customer control-account entries. | `CustomerService.GetCustomerStatementAsync` and `DebitorReconciliationReportService` independently establish receivables, resolved customers and posted base amounts. There is no change to ledger writes or allocations. |
| Invoice writers | Keep `InvoiceAccountingService`, `RentalInvoicePostingPolicy` and saved invoice/charge sources. Classify current-month rental and lease bases from the existing sources. | The original Speed server logic is unavailable. Sigma's writer establishes which saved rental amounts are rent, fines or tolls, and books VAT separately. |
| Report shell, output and access | Reuse `appReportPage`, `ReportActions`, `DataTable.footerRows`, `createReportReadState`, `ReportPrintService` and workbook export. Use the existing ERP permission catalog and branch effect scope. | UI6/20/21/22/26/28 and BE9/17. The new route and endpoint use the same access keys. |

The supported options were a calendar-month receivables roll-forward, a month of invoice-only revenue, or an agreement-level allocation report. MI1 shows opening, credits, receipts and closing for a customer, supporting the roll-forward. Invoice-only revenue would omit the balance movements. Allocation-only grouping cannot account for all posted credits and receipts. Under Master2's standing reviewer rule, use the posted customer ledger, the existing invoice classification, and the customer cohort for the Agreement Type filter. That filter retains the full scoped account roll-forward of customers with a matching posted invoice in the month. The salesperson filter uses the customer's saved assignment. Neither selection attributes a receivable balance or receipt to an individual agreement or salesperson at posting time. No posting effect, data rewrite, grant reassignment or migration is required.

| Slice | Required work and verification |
| --- | --- |
| Discovery and freeze (0–1) | Compare the dated Speed and Odoo evidence to Sigma source. Freeze the filter, classification, projection, access and complete-output contracts. |
| Read and integration (2 and 5) | Add the grouped backend read and the shared Reports screen. Verify a leap-month cutoff, category/total reconciliation, account/branch/tenant scope, filter cohort, invalid criteria and grant prerequisites. Review the lazy route, access wiring and translated complete outputs. |
| Reconciliation (6) | Run scoped builds, applicable tests and changed-file lint. Reconcile the complete diff and add the bilingual guide. Leave browser, print preview, representative SQL plans/timing and live-data reconciliation for owner acceptance. |

No detail, edit or state-transition phase applies. No migration or compatibility work is required. The new read path can be removed independently without changing saved data. The remaining reference gap is Speed's exact server-side classification and filter behavior. The Sigma behavior is fixed in the companion contract and documented in its guide.
