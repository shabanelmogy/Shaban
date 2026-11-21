# Outstandings cleared in next fiscal year — report contract

| Status | Owner verification pending |
| --- | --- |
| Frozen | yes |

The owner requested “راجع التقرير وظبط المطلوب” on 2026-11-20 with two report screenshots. The Results screen uses UI 07 and the read-only service uses BE 17.

| Screenshot | Explicit evidence | Sigma contract |
| --- | --- | --- |
| 666.PNG | Fiscal Year, refresh/run, Excel | Required fiscal-year ID from `FiscalYear.GetSelect`. Select explicitly and submit Search. Export the complete applied result. |
| 666.PNG and 777.PNG | Customer Code, Customer Name | `customerCode`, `customerName` from the ledger partner. |
| 666.PNG and 777.PNG | Voucher Type, Voucher No, Voucher Date, Amount | `voucherType` (Invoice or Payment), `voucherNo`, `voucherDate`, `amount` from the selected fiscal year's posted customer debit line and journal. |
| 666.PNG and 777.PNG | Receipt No, Receipt Date, Receipt Amount, Allocated Amount | `receiptNo`, `receiptDate`, `receiptAmount`, `allocatedAmount` from the active receipt and its paired ledger allocation. Multiple receipts and partial allocations appear separately. |
| 777.PNG | Total under Allocated Amount | Backend decimal sum over all returned allocations. The visible historical total is example data. |

The 2026-10-27 Speed explanation index had no exact match. The 2026-10-28 report entry 59, route R0418 and controller C1027 (raw application.js lines 275072–275220) confirm explicit Search, fiscal-year lookup, signed display values, row-wise summation and full Excel output. The available Speed client does not expose the server query or explain negative allocations. The pinned Odoo 19 source index and source catalog provide no equivalent cross-year report contract. The Sigma `ReceiptService.ApplyApprovedAllocationsAsync` and `JournalVoucherService` establish positive allocations, base-currency capacity and paired debit/credit lines. The report uses those persisted amounts without reconstructing unsupported negative adjustments or editing journals.

Reviewer decisions under Master2: use document dates within inclusive fiscal periods, select the first later configured period, report the authenticated tenant's visible allocations and translate voucher type labels when rendering and exporting. A missing successor returns an actionable report message. The FY selector starts empty and applies no implicit date. Use chronological voucher order, then voucher identity, receipt date and allocation identity for ties.

Read and Export use `GET /OutstandingsClearedReports/{Read|Export}?fiscalYearId=…`, return the same report envelope and revalidate the year and current branch access. Read and Export follow the existing Reports action catalog and document branch mode. Export requires Read. The page also requires the existing `FiscalYear.GetSelect` lookup. Dates are calendar strings, and the three money columns and total carry exact decimal strings with base-currency precision metadata. No SQL paging is used for this complete output.

| Concern | Book and approved reference | Owner and decision |
| --- | --- | --- |
| Shell, filter, states and grid | UI20/UI6, Statement of Account and Trial Balance | ReportPage, ReportActions, FeatureTitle, DataTable footer and exact money, one page loader through shared report read state. |
| Lookup and output | UI2/UI16/UI20, existing Fiscal Year select and report export | Existing standard select path and Excel workbook utility. The report reads fresh financial data with each request. |
| Ledger and grants | BE9/BE17, existing Collection Reports endpoint and allocation services | QueryReport across every projected owner, WhereLedgerEffective plus the posted receipt predicate, Read and Export grants governed by the existing catalog. |

No writes, mapping profile, schema migration, or additional persistence.

## 2026-11-20 voucher-number clarification

Source reconciliation exposed separate invoice/payment and journal sequences in `JournalVoucherResolver.NewJV` and its posting path. Voucher No projects the visible source document's number when it matches the journal, customer and voucher date. The journal number identifies an effective allocation row when the matching document does not supply a visible number. Amount and fiscal-period calculations remain based on the posted ledger and receipt.
