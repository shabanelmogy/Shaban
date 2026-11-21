# Revenue by Branch implementation plan

| Status | Owner verification pending |
|---|---|
| Frozen | yes |

The 2026-11-20 request “راجع التقرير وظبط المطلوب” and screenshot `123.PNG` select a single new report (tier L). The existing report menu item points to `/Account`. There is no matching Sigma route, report controller or user-guide topic.

| Area | Current owner and impact | Decision |
|---|---|---|
| Data and calculations | RentalAgreement, assigned Vehicle and Branch, rental invoice periods, DailyRevenueReportService | Keep existing data and reuse estimated rent. Add read-only aggregation. No EF changes. |
| Access and lookup | API permission catalog, branch scope, Angular current-access route policy | Extend the same per-report Read, Print and Export pattern. Use report-scoped branch options. |
| Presentation and outputs | ReportPage, ReportActions, DataTable, ReportReadState, print and Excel owners | Add one report page and replace the menu placeholder. Use the same API contract for the grid and both output operations. |
| Documentation | Existing Reports reader | Add a bilingual topic and update reconciliation after scoped verification. |

1. Match the screenshot to Speed and Sigma sources, then freeze filters, aggregation and access.
2. Verify the missing endpoint with a targeted test. Implement read operations and test grouping, interval boundaries, missing revenue and branch access.
3. Implement the report page, wiring and guide through the existing shared owners.
4. Review scoped diffs, compile affected application targets, run focused tests and changed-file lint, then record pending owner browser and SQL evidence.
