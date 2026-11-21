| Status | Frozen |
|---|---|
| Owner verification pending | yes |

# Amortization report implementation plan

The owner's 2026-11-20 request, “راجع التقرير وظبط المطلوب”, supplies screenshot `321.PNG` as functional evidence for a separate read-only report. Sigma's existing Amortization workspace prepares, saves and approves monthly runs under its frozen domain/API contract. It has no equivalent reporting route or period read. Retain that workspace and its posting lifecycle. Add a Screen 07 report and backend pattern 5 read service over the existing schedules, approved runs and journals.

| Evidence | Coverage and planned disposition |
|---|---|
| Screenshot 321.PNG date range, account selector and Search | Missing in the report. Add inclusive dates and an optional live prepaid account filter. Default to the current month as Speed does. The Sigma shared report pattern runs the query on Search. |
| Screenshot Summary | Missing. Show Account, Principal Amount, Already Amortized, Amount and Pending Amount. Group by the saved credit account ID and sum the same detail rows. The screenshot repeats account `1-1510` with matching amounts. Duplicate and account-only zero rows are not report requirements. |
| Screenshot Detail | Missing. Display Voucher No, Voucher Date, Account, Vehicle, From Date, To Date and the four amounts. Rows represent prepaid schedules over the selected period. Use source snapshots for voucher number and vehicle, and the visible source document for voucher date. |
| Screenshot Export to Excel | Missing. Export the complete summary and detail with applied criteria through the shared workflow and workbook formatter. |
| Speed guide dated 2026-10-27 | S204 covers amortization numbering, not this report or its amount semantics. No report-specific original explanation was found in the local catalog. |
| Speed code dated 2026-10-28 | Reports → Amortization, R0416, C0968, `raw/application.js` lines 263146–263279. The captured controller supplies month defaults, prepaid account search, report read and Excel actions. The older client location helper is inconsistent and does not supply Sigma authorization rules. FY is separately listed and outside scope. The frontend does not establish posting or balance calculations. |
| Odoo 19.0 deferred expenses, local snapshot 2026-11-02 | Explains recognized expense and amounts deferred into future periods. Sigma's persisted posted amounts and current approval rules supply the exact calculation. Odoo's entries, reversals and deferral methods stay outside scope. |

## Work sequence

1. Freeze the report criteria, row membership, amount buckets, output and authorized reads from the identified owners.
2. Exercise duplicate-account aggregation and period boundaries with a focused report service specification. Add the report projection and catalogue endpoints without schema changes.
3. Wire the new route and menu under Reports → Finance & Expenses. Reuse the shared report shell, filter and actions, both grids, request lifecycle, workbook export and bilingual guide.
4. Review application and documentation diffs separately. Run affected builds, scoped tests and changed-file lint. Record browser and SQL Server acceptance as pending.
