# Point In Time Sales Performance Report

| Field | Value |
| --- | --- |
| Status | Frozen |
| Owner verification pending | yes |
| Date | 2026-11-21 |
| Evidence | E1, a.PNG, owner request “راجع التقرير وظبط المطلوب” |

## Discovery and scope

Tier L. The named sidebar entry points to `/Account` and requires a dedicated reader. The separately frozen Sales Performance Report uses opening-date ranges and per-agreement detail. UI screen 07 and BE17 pattern 5 apply.

Speed guide 2026-10-27 §16 covers report mechanics and gives no pricing formula. Speed code 2026-10-28 screen 62, route R0528, controller C1034 and template bindings prove today's initial search, a clearable salesperson, local calendar day bounds, reload and Excel. C1034 sums each numeric column for the footer. E1 adds print and confirms the order below. Pinned Odoo 19 rental order and pickup/return sources distinguish scheduled rental dates from actual return but do not define this report's pricing.

| E1 binding in order | UI and response field | Source and status |
| --- | --- | --- |
| Date | `date` | Required calendar DateOnly. Defaults to local today on entry, per C1034 and UI17. |
| Sales Person | `salesPersonId` | Optional positive authorized staff ID for visible staff assigned to in-scope live rental/lease agreements. Omitted means all. The selector is a direct contextual read. |
| Search, Print, Export to Excel | Read, Print, Export | Full response under applied filters and initial search on options success. Evidence is E1 and C1034, with UI20/21 governing presentation. |
| Sale Person | `salesPerson` / `SalesPerson`, text | Group by visible staff ID and name. Unassigned and inaccessible labels share a generic group without exposing hidden IDs. |
| Agreement Type | `agreementType` / `AgreementType`, translated enum | Daily, Weekly, Monthly, Lease from saved Sigma type. Speed's LeaseToOwn label is outside the current operational rental/lease source. |
| No of Agreements | `agreementCount` / `AgreementCount`, integer | Number of matching contracts in each group. |
| Average Rent per Day | `averageRentPerDay` / `AverageRentPerDay`, exact money | Group rent per day divided by agreement count. |
| Average Additional per Day | `averageAdditionalPerDay` / `AverageAdditionalPerDay`, exact money | Group additional per day divided by agreement count. |
| Average Total per Day | `averageTotalPerDay` / `AverageTotalPerDay`, exact money | Group total per day divided by agreement count. |
| Rent per Day | `rentPerDay` / `RentPerDay`, exact money | Sum normalized Rent rates. |
| Additional per Day | `additionalPerDay` / `AdditionalPerDay`, exact money | Sum normalized recurring non-Rent rates. |
| Total per Day | `totalPerDay` / `TotalPerDay`, exact money | Rent plus additional. |
| Numeric footer | `total` / `Total` | Count and each amount sum the corresponding unrounded group values, then round for display. Average columns follow Speed's sum of group averages. |

## Reviewer decisions under the standing screenshot rule

- Population uses positive overlap of the selected day `[00:00, next 00:00)` and the authorized, live, non-void rental/lease interval. Use scheduled end while open and actual latest readable return while closed. The latest identity uses the existing tenant-only probe and the follow-up scoped read. Closed agreements with unavailable returns are excluded. Start/end use current saved contract facts rather than reconstructed historical terms. The opening-day-only alternative belongs to the separate Sales Performance Report. Daily Revenue Report supplies the existing overlap and day/week/month convention.
- Use selected active, non-included recurring agreement BookingCharge rates before discount and tax. Day/week/month units divide by 1/7/30, following the rental/lease tariff writers and Daily Revenue's monthly normalization. Metered rates, standalone lease charges, one-off fees, VAT, invoices and discounts have no recurring-rate attribution here. Complimentary agreements count with zero rates. Missing or ambiguous rent and invalid recurring source rates preserve the count and mark affected measures unavailable with an inline note. Use FinancialNumberPolicy for rounding at the output boundary in active base-currency precision. Exact Speed pricing and historical price versions are unavailable.
- The grouped result sorts by visible salesperson name, type and stable staff identity. The scalar query limits prequalified agreements to 10,000 and the eligible saved-charge read to 100,000. Exceeding a limit visibly rejects the request. The report reads existing tables.

## Integration and conformance

| Concern | Owner and reference | Applied contract |
| --- | --- | --- |
| Route and filters | UI1/17/20/22/26/28, shared ReportPage, DatePickerDirective, ReportActions, createReportReadState and Customer Statement | Lazy guarded `/Reports/PointInTimeSalesPerformance`, date, optional contextual staff and inline validation. Page loader owns progress. |
| Grid/output | UI6/8/19/20/21, shared DataTable, ReportPrintSession, workbook utility and Trial Balance/Customer Statement report conventions | Complete grouped array, typed nine-column grid and backend footer. Print/Excel share the dataset and preserve applied date, salesperson and currency. |
| API and permission | BE6/9/17, SalesPerformanceReportsController, current catalog and branch operation registry | `GET /PointInTimeSalesPerformanceReports/{Options,Read,Print,Export}`. Options/Read require Read, Print/Export require Read and their independent action. Publish only tenant/branch-scoped data. Dedicated assembly-discovered service. |
| Model | BE3/17, FinancialNumberPolicy, AgreementReturnReportQueries | Filter `date`, optional `salesPersonId`. Response criteria, currency, precision, grouped rows and total. Scalar projections and exact decimal-text transport. The contract uses direct projections over existing tables for a read-only report. |

## Implementation sequence

1. Add the typed report response and a provider-backed regression for day boundaries, branch scope, rates, group averages and footer. Verify that the new reader fails the regression before implementing the query.
2. Implement the service and separately guarded endpoints. Verify the scoped report cases and compile the API through the test project.
3. Connect the menu, lazy route, session permissions, localized report and in-app guide. Build Angular and lint the changed sources.
4. Reconcile the application and documentation changes. Record SQL timing and visual/output verification as owner acceptance.
