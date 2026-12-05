# Unified invoice navigation

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Decision | The owner superseded the specialized-list entry rule in the invoice route contract. Invoice Type opens creation directly. Saved invoices share one grid and row-action entry point. |

- `/Invoice` is the unified list with the existing filters, paging and branch-scoped list projection. Each saved type remains visible under its existing resource view grant. Core rental, lease and excess rows require `Invoice.View`; Tax Advance requires `Invoice.GetTaxAdvance`; other listed sources require their exact owned view grants. Existing single-type list addresses become redirects, and source-specific forms and detail URLs remain the owners. Do not broaden actions or domain transitions.
- The owner wants direct creation. The menu links to each existing create workflow, including Advance Tax and Miscellaneous. Equipment requires an eligible delivery before the existing generation form can open. Its direct create entry starts delivery selection for that existing generator and requires the delivery-view and equipment-preview grants. Workshop invoices continue to originate from jobs.
- Fix source-confirmed authorization gaps where the current unified row policy already offers an action but the shared endpoint's invoice source guard incorrectly excludes its owning type. Keep existing action grants and require the matching source's view grant for shared cross-type actions. Miscellaneous edit/delete use their existing owning resource. Keep posted-record and accounting guards.
- Review scope: routing, unified grid access, action entry and guide. No application build, tests, browser verification or data/schema changes.
