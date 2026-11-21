# Incremental Sales report

| Item | Value |
| --- | --- |
| Status | Frozen |
| Owner verification pending | yes |
| Date | 2026-11-20 |

## Discovery and scope

Tier M, one read-only report, UI screen 07 and backend pattern 5. The owner asked to review and fix the report from the screenshot and delegated the report shape. Sigma's sole Incremental Sales sidebar entry points to `/Account`; the Reports route and backend have no corresponding implementation.

| Evidence | Classification | Frozen decision |
| --- | --- | --- |
| E1, 555.PNG, English, desktop, empty visible result area | Explicit | Incremental Sales title, date range with enable toggle, branch, Search, Print, Excel. |
| E1 date text and empty results | Uncertain | The image does not establish the default date, result fields or whether a search succeeded. |
| Speed guide, section 16, and scoped explanation library search | Partial | General report mechanics only. The guide gives no calculation for Incremental Sales. |
| Speed 2026-10-28 screen 56, R0522, C1017, template-bindings and endpoint proxy | Partial | Booking and agreement values, an employee dimension, agreement charge columns and grouped Excel are evidenced in the controller. Both dates are optional together. Server formulas, charge inclusions, employee ownership and exact columns are unavailable. |
| Pinned Odoo 19 Optional Products | Complementary | Supports the concept of selling extras alongside the main service. It does not validate the rental conversion measure or Sigma pricing. |

## Consumed contracts

- Search uses an optional inclusive booking pickup date range, enabled with today selected by default, and an optional pickup branch. A pair of omitted dates means all dates. A partial or reversed pair, an invalid branch or an inaccessible branch fails validation. Search is explicit per UI20.
- One result per live, non-void rental agreement linked to a live confirmed or closed source booking. Use the existing unique SourceBookingId, following the related Vehicle Charged vs Driven contract. Use the agreement salesperson for attribution, with an unassigned display when no visible staff name is available. Preserve zero and negative differences because the report measures the conversion cohort.
- The report compares stored booking and agreement totals at base-currency precision. Both already reflect the document's tax and discounts. Difference is agreement total minus booking total. The optional percentage is difference divided by the positive booking total. The footer recomputes this ratio using the summed amounts; a zero baseline has no percentage. This is an operational comparison of current saved documents, and can include differences in duration, fees or discounts. It neither reconstructs a historical quote snapshot nor measures billed revenue. Speed's displayed ratio used agreement divided by booking; the Sigma column explicitly labels the percentage as change. Unproven per-charge breakdown formulas are outside this comparison.
- Shared typed grid and Excel columns: Salesperson, Booking No., Agreement No., Booking total, Agreement total, Difference, Change %. Read DTO carries salesperson name, booking and agreement numbers and comparison values; no edit DTO or mapper is required. Order by salesperson and document identifiers, with a full-report totals footer.
- A lazy Reports route, shared current-session gate, filter form, page loader, report request state, locally paged grid, print session, and workbook export. Branch options are live direct report reads; no operational data enters the reference cache. Print and Excel use a fresh authorized read for all rows under the applied filters.
- Options and Read require IncrementalSalesReports.Read. Print and Export each require Read and their corresponding output permission. A whole-document branch read applies to both joined documents; no source-access bypass or changes to existing grants. Reuse the authorized report pattern. No schema change or posting.
- Bound synchronous output to 10,000 rows; reject excess before presenting partial output. No new index without SQL evidence. Validate representative SQL and populated browser behavior in owner acceptance.

| Concern | Canonical owner and source reference | Target |
| --- | --- | --- |
| Shell, filters, loading, retry and states | UI06/20/22; Customer Statement and shared report owners; optional date control as used by Vehicle Charged vs Driven | Shared shell and one visible loader, typed controls and compact errors |
| Totals and exact numbers | BE17 and UI19/20; FinancialNumberPolicy and DataTable money columns | Backend signed exact money strings; full footer |
| Scope and safe output | BE9, UI21/26/28; Vehicle Charged vs Driven endpoint and ReportPrintSession | Existing branch filters, independent actions and full dataset |

Implementation sequence is scoped query and regression cases, then route/screen and bilingual guide, then scoped builds, tests, lint and reconciliation.
