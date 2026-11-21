# Monthly Invoicing Report — full-stack contract

| Item | Value |
| --- | --- |
| Status | Frozen |
| Owner verification pending | yes |
| Date | 2026-11-21 |

## Evidence and coverage

MI1 (`r.PNG`) explicitly shows Month, Sales Person, Branch, Customer Type and Agreement Type; Refresh, Print, Export to Excel; customer identity, eight money columns and a totals footer. The sample rows and month are illustrative. Caption, labels, fields and actions are in scope per “راجع التقرير وظبط المطلوب.” No permission, valuation or data mutation follows from the screenshot.

| Reference | Evidence and disposition |
| --- | --- |
| Speed guide 2026-10-27, Rental/Lease chapter, original explanations S071 and S225 | Describe monthly/lease billing settings. No report-specific server formula or posting behavior is inferred. |
| Speed snapshot 2026-10-28, Reports > Monthly Invoicing Report, screen 66, R0534 (`application.js:5550`), C1022 (`application.js:273892–274091`), proxy `service-proxies-angular.js:15405` | Current month initial selection; salesperson and location lookups; person/company; daily/weekly/monthly/lease; request for the full calendar month; Dr/Cr beginning and client column totals; table Excel action. These are frontend declarations. The alternate Speed salesperson picker and text formatting implementation are superseded by the Sigma report filter and output owners. |
| Pinned Odoo 19.0, 2026-11-02, `customer_invoices.rst` and `customer_invoices/credit_notes.rst` | Corroborates invoice receivables and credit-note direction. No equivalent report, monthly allocation or toll/fine classification rule was found in these documents. |

## Applied report contract

- `GET /MonthlyInvoicingReports/{Options|Read|Print|Export}`. The last three accept `month` (`yyyy-MM`, required, local current-month default), `salesPersonId` and `branchId` (positive nullable IDs), `customerType` (optional `PartnerType.Individual`/`Company`), `agreementType` (optional `AgreementType.Daily`/`Weekly`/`Monthly`/`Lease`). Other values and December 9999 fail validation. Empty optional filters are omitted. Options loads branch-scoped saved branches and staff currently assigned to visible customers. This report-specific operational lookup is direct, scoped to the session and access revision. Static enum choices are translated locally. No reference-cache opt-in or client caching of ledger reads.
- Branch filters apply to the effective ledger-line branch (`line.BranchId ?? journal.BranchId`) throughout the roll-forward. Customer type and the current customer salesperson assignment select customers. The agreement type filter narrows the customer cohort to customers with a matching effective generated rental/lease invoice in the selected month and branch scope. It checks the invoice's saved agreement type, the lease invoice discriminator, or the type on its linked saved rental agreements. The cohort's balances and other movements still reflect the complete requested branch scope. This applies consistently to all output requests.
- Use posted, live, non-void customer receivable lines, with the saved base debit and credit and user-accessible branch scope. The ledger cutoff uses `JournalVoucher.Date`. Start is inclusive and the next month start is exclusive. Opening uses prior ledger net. Include customers with a nonzero opening or a nonzero in-month receivable line. Current visible customer `Name`, `No`, and `Email` supply the identity. Sort by customer name then ID. Return the complete result or an explicit read-limit failure.

| Column and Angular field | Backend property | Frozen calculation |
| --- | --- | --- |
| Name `customerName`, Code `customerCode`, Email `email` | `CustomerName`, `CustomerCode`, `Email` | Current customer identity. `CustomerId` is the grid key only. |
| Beginning Balance `beginningBalance` | `BeginningBalance` | Signed opening. Debit is positive and credit is negative. Grid and outputs display Dr/Cr. |
| Rental/Lease `rentalLease`, Tolls `tolls`, Fines `fines` | `RentalLease`, `Tolls`, `Fines` | Pre-tax portions from the saved effective rental/lease invoice. Generated rental items use the same categories as `RentalInvoicePostingPolicy`, including billed toll/fine surcharges. For an invoice posted by the single-revenue-line writer, use its saved base net in Rental/Lease. Require matching current rental/lease ledger debit, currency and saved amount evidence for the breakdown. |
| Other `other` | `Other` | Remaining signed in-period net after the named categories, including VAT, other invoice or adjustment types. This reconciles the report to the ledger without re-pricing or allocating VAT. |
| Credit Note `creditNote`, Receipts `receipts` | `CreditNote`, `Receipts` | Credit minus debit on the respective posted voucher type. Subtract once in the closing balance. |
| Ending Balance `endingBalance` | `EndingBalance` | Opening plus posted in-month debit minus credit. Equal to opening plus all charge columns minus both settlement columns. Display debit/credit direction. |

The server owns all amounts and the complete-result footer. `Result` contains criteria, currency code, base decimal places, rows and totals in matching shape. Money is serialized as exact decimal text. The one active base currency and the customer receivable mappings are required. A failed rental source reconciliation reports an actionable data-evidence error instead of inventing or hiding a classification. There is no CRUD ListVM, AutoMapper, save DTO, or schema effect.

| Concern | Canonical and source owner | Applied contract |
| --- | --- | --- |
| Page and outputs | UI6/17/20/21/22/28; `Customers/StatementOfAccount`, `Accounts/TrailBalance`, shared report shell and state | Explicit Search/Refresh. One page progress owner for Options, Read, Print and Export, fail envelopes and transport errors inline, distinct not-run/empty states, complete grid, local paging and footer, all rows/criteria/totals in Print and Excel. |
| Grants and scope | UI26/BE9; `ApiPermissionCatalog`, `PermissionPrerequisites`, `BranchOperationRules`; Debitor Reconciliation and Revenue Analysis | Dedicated `/Reports/MonthlyInvoicingReport`; Read permits options and results. Print and Export each require Read and their operation. The report grants are assignable through existing metadata; no grant changes on Bills or other routes. `QueryReport` applies tenant/live/branch boundaries, and customer and staff lookups apply readable branch visibility. |
| Query and money | BE2/7/17 and Master5; `CustomerService`, `InvoiceAccountingService`, `RentalInvoicePostingPolicy`, `FinancialNumberPolicy` | Group receivable roll-forward server side and read only the monthly invoice sources required to validate and classify differences. No per-customer queries, rate lookup, or persistence. Review representative SQL plans before proposing any new index. |
