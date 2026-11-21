# Debitor Reconciliation Report — full-stack contract

| Status | Frozen |
| --- | --- |
| Owner verification pending | yes |

The owner requested “راجع التقرير وظبط المطلوب” with screenshot `b.PNG` on 2026-11-21. UI screen 07 and BE pattern 5 apply.

| Evidence | Classification | Frozen Sigma behavior |
| --- | --- | --- |
| B1: Date Range and Refresh | Explicit | One editable range with the current month default (UI17). Search submits required `fromDate` and `toDate` calendar dates (`YYYY-MM-DD`), permits a single-day interval and rejects incomplete/reversed dates and an unrepresentable exclusive end. No automatic report read. |
| B1: Opening Balance, Debits, Credits, section totals and Closing Balance | Explicit | Opening is the net before `fromDate`. In-period movement includes `fromDate` and all of `toDate`. Closing is opening plus total debits minus total credits. Successful zero-activity runs still show both balances and zero totals. |
| B1: Print and Export to Excel | Explicit | Use the complete authorized data for the applied interval, including all balances, grouped movements, totals, currency and applied dates. Revalidate access on each output request. |
| B1: Sample balance and dates | Explicit example | Display live data and actual applied dates. The historic numbers and date in the screenshot are sample data. |
| B1: Nonempty group names and Speed server calculations | Uncertain | Reviewer decision (owner standing rule): use the saved Sigma voucher type with the existing voucher-type vocabulary. Use posted, non-void customer receivable ledger lines as in the Sigma statement. No posting or data changes. |

`GET /DebitorReconciliationReports/{Read|Print|Export}?fromDate=…&toDate=…` returns the same `Result` entity with `fromDate`, `toDate`, `currencyCode`, `decimalPlaces`, `openingBalance`, `debits`, `totalDebits`, `credits`, `totalCredits`, `closingBalance`. The section arrays contain `voucherType` (stable enum name) and `amount` (exact decimal string). All money is serialized as decimal strings. A missing base currency or receivable setup returns an actionable failure. Browser columns are description (`label`) and amount (`amount`); balance/total labels are shared translations or screen vocabulary. There is no CRUD ListVM, mapper, persisted field or paging.

Aggregate effective ledger lines from recognizable company and individual partners and linked customer receivable accounts, with a tenant/live filter on each owner. Sum the posted base `Debit`/`Credit` columns. Group all pre-period rows in one opening aggregate and all in-period rows by voucher type in one SQL request. Round displayed subtotals by configured base precision and sum through the financial read policy. Group order is the saved voucher-type sequence. The report uses current customer account links, like the statement. The base amounts already include conversion at posting; do not apply another exchange-rate conversion.

| Concern | Canonical and source owner | Applied contract |
| --- | --- | --- |
| Route and grants | UI26, `ApiPermissionCatalog`, `PermissionPrerequisites`, `BranchOperationRules`; `Customer.GetCustomerStatement` | Dedicated route and `DebitorReconciliationReports.Read`, `.Print`, `.Export`. Both output grants require Read. QueryReport applies branch effect scope and tenant/live boundaries. |
| Page and grid | UI6/20, `Customers/StatementOfAccount`, `Accounts/TrailBalance` | ReportPage, FeatureTitle, ReportActions, one shared print-flow frame and typed tables using exact aggregate money formatting and footers. |
| Dates and errors | UI17/22, shared date picker directive, date utilities, `createReportReadState` | One range, validate then run, applied period context and page loader, retry/error feedback. No reference lookup or cached report data. |
| Complete outputs | UI8/21, ReportPrintSession and `exportExcelWorkbook` | Shared print lifecycle and one workbook including the full report and applied criteria. Exact values retain their decimal text in the workbook. |
| Ledger | BE9/17, customer statement, opening-balance posting and `FinancialNumberPolicy` | One grouped ledger query after bounded setup reads. No transaction writes, allocations or data migration. |
