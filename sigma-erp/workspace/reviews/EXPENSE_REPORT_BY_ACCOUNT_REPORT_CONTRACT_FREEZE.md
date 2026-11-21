# Expense Report By Account — report contract

| Field | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |

Owner request on 2026-11-21: “راجع التقرير وظبط المطلوب”, with screenshot d.PNG. Tier L because the only existing surface was the menu item pointing to /Account. UI shape 07, backend pattern 5. Repository scopes are SiGmaAngularFrontEnd, SigmaBackend and the Shaban documentation repository.

| Evidence | Classification and decision |
|---|---|
| d.PNG shows Date Range, Supplier with search, Search, Print, Excel | Explicit and missing in Sigma. Use one current-month date range and a searchable, clearable supplier selector. The searchable selector owns lookup rather than a contact maintenance dialog. |
| d.PNG shows Supplier, Total Bills, Bills Amount, Total Payments, Payments Amount, and a footer | Explicit and missing in Sigma. One complete row per supplier with visible activity. Server owns the four totals across the complete filtered set. |
| d.PNG amounts, colors and exact order of suppliers | Example values and legacy presentation. Use the shared Sigma report shell and alphabetical name plus ID order. |
| Speed 2026-10-27 explanation guide and library catalog | No exact screen title match. |
| Speed 2026-10-28 Reports screen 65, route R0538, controller C0999, GetExpenseReport proxy, workshop/stock/finance cycle | Supplier contact type 3, optional supplier, range, initial read, search, Excel, and source document context. Server aggregation and permission enforcement are unobserved. Use Sigma current-month convention instead of the old UI's today range. |
| Pinned Odoo 2026-11-02 vendor bills and payments guidance | Confirms the conceptual distinction between posted bills and payment activity, including independently registered payments. Does not establish a Sigma aggregation or scope rule. |

## Input, output and ownership

| Surface | Frozen contract |
|---|---|
| GET /ExpenseReportByAccountReports/Options | Read permission. Scoped supplier names and numeric IDs from supplier master with visible bill or payment documents, including inactive suppliers. Direct report-specific options with no replay cache; reload on access and data-context change. |
| GET /ExpenseReportByAccountReports/{Read,Print,Export} | fromDate and toDate are required calendar dates (ISO yyyy-MM-dd), both inclusive; start may equal end. supplierId is optional and positive. Selected supplier must exist in the same options population. Complete response in all operations; no paging, write or row action. |
| Row shape, in grid order | supplierName / SupplierName (text); billCount / BillCount (integer); billsAmount / BillsAmount (exact money); paymentCount / PaymentCount (integer); paymentsAmount / PaymentsAmount (exact money). supplierId / SupplierId is the stable row key. |
| Response | rows, totals with the four measures, currencyCode and decimalPlaces. Print and Excel use the applied filter and complete rows, with one aggregate footer. |
| Authorization | Authenticated and catalogue-enforced ExpenseReportByAccountReports.Read, .Print, .Export. Output requires Read and its own grant. Options maps to Read. Report-effect scope plus the existing tenant, branch, soft-delete filters on document and journal sources. |
| Route and provider | /Reports/ExpenseReportByAccount, lazy standalone route, current-session route/sidebar policy. Root HttpClient with the existing authorization and request interceptors. |

**Reviewer decision (owner standing rule).** Compare independent posted, non-void supplier document populations in the period, excluding receipts, separate supplier adjustments and direct journal vouchers. Use each document date. Bills use the supplier credit net of any supplier debit in the bill's own posted journal, corresponding to the tax-inclusive amount owed. Payment vouchers are counted once using their journal's cash-side credits, including interest where the existing loan payment posts it. Payment.CustomerId is a Partner FK and is joined to Supplier; customer payments are excluded. A payment can contribute when its bill was outside the period, and a bill can contribute without a payment. Allocations and line counts were rejected because they multiply document counts and omit unapplied payments. Journal book amounts already express base currency. The report has no posting effects.

BillService's approval flow deliberately produces no journal for an approved zero-total bill. Count that document with zero amount using its approved state and saved total.

| Concern | Owning conformance evidence |
|---|---|
| Report layout, title, output and footer | UI1/3/6/20/21, shared report-page, report-actions, data-table and ReportPrintService; StatementOfAccount shape and the complete-response CustomerWiseCollection implementation |
| Dates and lookup | UI16/17 current-month DatePicker, report-specific select and options under UI2/20; no standalone contact editing from the filter |
| Loading and context | UI22/26/28, lazy route and createReportReadState; one page loader, cancellation and output invalidation on filter, access or session changes |
| Server aggregation | BE9/17/18, QueryReport, posted Bill/Payment journal sources, document grouping in database, financial number policy and exact monetary serialization |
| Persistence, mapping, state transitions | No entity, mapping, schema change or transition in this report |
