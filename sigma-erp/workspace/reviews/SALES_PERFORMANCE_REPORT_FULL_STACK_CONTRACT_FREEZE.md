# Sales Performance Report — full-stack contract

| Field | Value |
| --- | --- |
| Status | Frozen |
| Owner verification pending | yes |
| Date | 2026-11-20 |
| Evidence | E1, 999.PNG, English desktop, owner request “راجع التقرير وظبط المطلوب” |

## Reference and coverage

Speed guide 2026-10-27 chapter 16 and library catalog cover report mechanics, with no exact report formula. The 2026-10-28 sidebar screen 61, route R0527, controller C1056 and template bindings confirm date range, category/type, branch, salesperson, explicit reload and Excel. The pinned Odoo rental order and comparison matrix give contract context without defining these measures. E1 confirms count, print, Excel and the visible columns. The year in the screenshot is a selected range. Speed's controller defaults omitted dates to today on request.

| Evidence | Target behavior | Coverage |
| --- | --- | --- |
| E1 date range, category/type, branch, salesperson | Required paired calendar dates default to the current month (UI17). Filter openings inclusively. Optional Rental/Lease and compatible Daily/Weekly/Monthly/Lease types. Optional visible branch and agreement salesperson. | Matched for rental and lease. Speed's optional Chauffeur category needs a Sigma operating agreement with salesperson and period type; TripBooking lacks both. |
| E1 Refresh, Count, Print, Export | Search executes the applied filters, backend count, full authorized Print and Excel reads. | Matched. |
| E1 salesperson, agreement no, open/close, type, status, duration | Visible staff label and saved number/type/status, opening day, latest authorized actual closing movement for closed rows and scheduled end for open rows. Calendar days with the rental writer's one-day minimum, unavailable for a closed row whose actual return is unavailable. | Matched, with documented day unit. |
| E1 Discount and Discounted Rent | Display saved agreement discount amount, because neither a persisted percentage nor an allocation to rent is available. An unambiguous selected Rent rate is also the discounted rate only when no header or lease-period discount applies and the agreement is not complimentary. | Partial. Percentage and allocation require the original calculation contract. |
| E1 CDW, Mileage, Fuel, Delivery, Wi-Fi, PAI, GPS, Baby Seat, Damage, Driver, Driver Overtime, Collection, Roof Insurance, TP, Other, Tyre Insurance, Pre-Termination Penalty, Extra 2, Attachment, Fines Surcharge, Recovery | Display the rate and unit of the unique active selected agreement BookingCharge matching the enum. Absence or duplicates stay blank. These are contract rates and are not posted charges. | Matched where saved. |
| E1 Extra 1, Darb Tolls, Darb Tolls Surcharge, Extra 5 | Keep the named columns blank until an authoritative agreement rate and mapping is identified. | Blocked for exact values. Combined general tolls or unrelated surcharge settings do not identify a Darb rate. |
| E1 Customer and Customer Agreements | Visible customer name and count of that customer's live, non-void rental/lease agreements under the same tenant and branch access, independent of the search filters. E1 count 76 against 46 rows supports a broader count. This is the source-supported interpretation. | Matched with documented population. |

## API, authorization and consumers

`GET /SalesPerformanceReports/{Options,Read,Print,Export}`. Options and Read require `SalesPerformanceReports.Read`. Print or Export require Read and their independent action grant. Service discovery follows existing assembly registration. Read, Print and Export take required `DateOnly` fromDate/toDate, optional typed agreementCategory/agreementType and positive authorized branchId/salesPersonId. The response envelope carries applied criteria, count, active base currency code and precision, and the complete array in agreement number order with an ID tie-breaker. Reject results above 10,000 rather than presenting partial output. The branch filter is the agreement vehicle's branch, the current owner used by Agreements Report. Visible partners additionally follow the current branch read scope; counts are returned only for visible customer labels.

The response contains agreement number, type, dates, state, duration days, discount amount, discounted rent rate/unit, typed charge rate/units, customer name/count and salesperson name. Decimal amounts are exact strings and unavailable values are null/absent. Rates use the existing BookingCharge Rate/RateUnit rather than TotalCharge. The UI shares columns with Excel. Print uses complete rows through the shared print lifecycle and splits wide columns into readable sections by repeating the agreement number. The screen starts unrun, clears stale results on filter/access revisions and shows errors inline. Branch and salesperson options are direct contextual report reads. No application-wide cache or new index is needed.

| Concern | Canonical owner and implementation reference | Target |
| --- | --- | --- |
| Shell, filters, grid, loading | UI6, UI20, UI22. Customer Statement, ReportPage, ReportActions, FeatureTitle, DataTable and report-read-state | Bounded row scroll, typed controls and local presentation paging on complete data. |
| Scoped actual return and customer count | BE9, BE17. Sales Report actual-return owner and Agreements Report | Resolve actual return identities first, then project only authorized returns. Group customer counts in SQL. |
| Output and access lifetime | UI21, UI26, UI28. ReportPrintSession, current-session policy and PermissionCatalogAction | Independent authorized output reads for the applied filters. |
| Financial values | UI19, UI20 and FinancialNumberPolicy | Exact rates and stored discount amount. Blank unconfirmed cells. |

No write, state transition, posting, schema change or database operation is required by this read model.
