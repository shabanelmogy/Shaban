# Receipt presentation alignment with Payment

| Item | Decision |
| --- | --- |
| Status | Frozen |
| Owner verification pending | yes |
| Authority | The owner requested Receipt presentation aligned with the existing Payment screen on 2026-12-08. |

The current Payment list and its two stacked Details sections are the approved presentation comparison for this task. UI shapes 02 and 08, the routed document editor baseline, and the existing receipt domain contract govern the implementation. Speed's Receipts and Payments guides and frozen review code (C1424/C1419 and C1379/C1376) confirm the separate fields and workflows. The pinned Odoo Payments reference helps distinguish collection from receivable allocation. These references do not amend receipt posting or permission policy.

| Concern | Owner and target |
| --- | --- |
| Register filters | UI4 shared FilterPanel, compared with Payment list. Primary filters are receipt no, type, branch, readable two-date range, and eligible party. Advanced filters are agreement/booking number, method, allocation status and voided-only. Existing date defaults, filter payloads, permission-specific options, grid and outputs stay owned by Receipt. |
| Routed Details and embedded consumer | UI1/UI13 EditorTabs, FormSection and the existing form. Use a single scrolling Details panel and two full-width compact sections. Start with type, date and branch plus the existing number when saved. Group party or credit account, document currency and amount together. Keep related links, method, conditional banking/card details, and notes beneath them. Retain the current tabs, footer behavior and print template. |
| Equity and responsive behavior | Match Payment's concise list actions, compact spacing, section widths and wrapping using logical sizes and container queries. Guarded filters close without ghost columns. Foreign currency, linked fields, attachments and receivable allocations retain the Receipt owner and its existing rules. |
| Contracts and readiness | No API, data, permission, query-count or financial behavior change. Performance assessment is source-only; the same reads fire through the same list/editor owners. Live layouts and printer output remain owner verification. |
