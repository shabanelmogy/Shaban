# Sales Performance Report

| Field | Value |
| --- | --- |
| Status | Frozen |
| Owner verification pending | yes |
| Date | 2026-11-20 |

The request “راجع التقرير وظبط المطلوب” and 999.PNG place the Sales Performance Report in scope. Tier L applies because the sidebar item points to `/Account` and no dedicated route, reader or endpoint exists. Use UI screen 07 and BE17 pattern 5. The implementation is a read-only projection of existing agreements.

| Area | Decision | Evidence |
| --- | --- | --- |
| Sidebar, route, API and guide | Add a dedicated lazy report and correct the existing menu link. | Screenshot title and workflow, Speed route R0527, Sigma Reports navigation. |
| Agreement population | Reuse current rental and lease contracts, branch ownership and actual return lookup. | Agreements Report contract, Agreement writers, Sales Report actual-return path. |
| Permitted functions | Use explicit Read, Print and Export catalog operations with existing report prerequisites. | UI26, BE9 and the authenticated report pattern. |
| Calculations | Project stored contract values. Surface missing attribution and undocumented charge mappings as blanks. | Speed C1056 supplies filters and operations only. Sigma stores a document discount amount and selected charge rates. |
| Persistence | Keep existing tables, writers and accounting rules. | The report uses authorized tenant and branch read models. No migration is required. |

Phase 0 maps the screenshot, Speed guide and code, and the pinned Odoo comparison. Phase 1 freezes the supported fields, permissions and API in the full-stack contract. Implement the authorized read and targeted branch/data tests, then the shared report page, complete print and export outputs, menu and bilingual guide. Independently verify the scoped builds, changed-file lint, targeted tests and the final diffs. Visual print, workbook opening and SQL Server plan/timing remain owner acceptance.
