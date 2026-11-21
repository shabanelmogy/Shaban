# Revenue by Branch contract

| Status | Owner verification pending |
|---|---|
| Frozen | yes |

The 2026-11-20 request was “راجع التقرير وظبط المطلوب”. Evidence RB-01 is the supplied `123.PNG` image showing populated results. UI shape 07 (UI20/21/6), backend pattern 5 (BE17). The read-only implementation uses existing entities and DTO projections.

| Evidence | Classification | Contract |
|---|---|---|
| RB-01 title, Date Range, Branch, Search | Explicit | Default date range is today, both dates required, inclusive calendar date selection. Optional branch defaults to all readable branches. Search is explicit. |
| RB-01 Branch, Revenue, Rental Days, Billed Days, No of Rentals, LOR, RPD | Explicit | Row `branchId` (identity), `branchName`, `revenue`, `rentalDays`, `billedDays`, `rentals`, `lor`, `rpd`. One row per matching assigned branch. Order by name and ID. |
| RB-01 TOTAL row, Print and Export to Excel | Explicit | Complete bounded rows and a backend-owned footer. Separate permitted operations re-read the same last applied criteria. Print and XLSX contain all rows and the footer, with filters and base currency as context. |
| RB-01 sample dates, branches and amounts | Examples | Load actual Sigma tenant data. |
| Branch assignment, revenue base, billing-status semantics | Missing from image. Reviewer decision under owner standing rule | See derivations below. Speed's backend is unavailable. |

| Derivation / route concern | Frozen decision and evidence |
|---|---|
| Dates and population | Convert DateOnly range to `[from 00:00, day-after-to 00:00)`. Use overlapping non-void RentalAgreement records with positive duration, joined to a visible assigned Vehicle and Branch. Agreement has no branch snapshot. Rentals lacking a valid visible vehicle/branch have no attributable row. Historical transfers can change grouping. |
| Rental days and rentals | Count distinct agreements once and the calendar days each intersects. The end instant is exclusive. |
| Billed days | Union the clipped calendar-day intervals of persisted non-deleted rental invoice rent lines per agreement. Exclude separately invoiced charges. Count a day once across both recipients and repeated periods. Use persisted financial document periods regardless of approval, consistent with the existing sibling report and invoice source consumption. |
| Revenue and ratios | Reuse `IDailyRevenueReportService.ReadForAgreementsAsync`, the net estimated base-currency rent after rent discount, before tax. Count and day results survive missing pricing while revenue and RPD for that branch and the total remain unavailable. LOR = rental days / number of rentals and RPD = revenue / billed days, each rounded to two decimals. RPD is blank when revenue is unavailable or zero, or billed days are zero. The footer uses the sums of the inputs to these formulas. Currency amounts travel as exact decimals encoded as JSON strings. |
| Filter and result | `Options` returns `branches` (id, name). `Read`, `Print`, `Export` accept `fromDate`, `toDate`, optional `branchId` using flat query parameters. Each returns `Result<RevenueByBranchReportVm>` with criteria, currency code and precision, rows and total. Reject invalid dates, invalid or unreadable branch IDs and over-limit sources with localized feedback. |
| Access | `/Reports/RevenueByBranch` checks `RevenueByBranchReports.Read`. `Options` and `Read` use Read. Print and Export require Read plus their own action. Standard branch filters scope agreements, vehicles, branches and invoice reads. Omission detection for hidden invoice periods fails closed without reading hidden details. No branch or tenant access is added. |
| Loading and stale requests | `createReportReadState` owns loading, retries, permission/tenant invalidation, filter changes and output preparation. Branch options are a dedicated, access-scoped read refreshing on context changes. |

The 2026-10-27 Speed guide and explanation catalog had no entry for the exact report title. The 2026-10-28 Reports screen 54, route R0521 (`/crs/estimatedRevenueByBranch`), controller C0996 and `estimatedRevenue/GetEstimatedRevenueByBranch` proxy establish emitted dates/location, initial today, calculations, footer and output affordances. The route and proxy expose no source-selection or server authorization logic. The pinned 2026-11-02 Odoo rental comparison matrix and invoice reference do not define a matching branch view or formulas. Speed's unused tariff-card filter property is outside visible workflow. Sigma's own daily report and rental invoice model supply the missing source definitions. Using invoice proceeds for the revenue column would conflict with the estimated-rent reference and report family. No historical branch assignment can be reconstructed reliably from the report sources.
