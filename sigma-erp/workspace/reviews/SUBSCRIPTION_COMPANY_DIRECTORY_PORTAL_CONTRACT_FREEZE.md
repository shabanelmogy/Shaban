# Sigma Portal Company Directory

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Scope | Platform operator company list and company/administrator details |

| Concern | Contract |
|---|---|
| Shape and reference | UI01 list shape with a read-only drill-down and no editor. Workshop Job supplies the approved list reference. Use the sibling application's existing title, workspace list, paging, and status owners. The Speed guide and dated Administration cycle cover ERP companies and users. The pinned Odoo rental documents cover rental customer contacts. Neither governs platform onboarding permissions or account state. |
| Scope and access | Existing onboarding read permission, on both the Angular routes and SubscriptionAPI. The directory contains persisted, non-deleted platform tenant records. Navigation to creation requires onboarding create; the detail link opens the existing registration tracker only for a saved onboarding record linked by its unique TenantId. |
| Grid and filter | Company, subdomain, and tenant status. List projection holds those columns plus the ID for navigation. Match trimmed company name or subdomain, limit search to 250 characters, filter by a defined TenantStatus, sort by descending ID, and use 20 rows per page. The count and page use the same predicate. |
| Detail | Company name, optional trade name, subdomain and tenant status. Show saved administrator name, email and optional phone in a separate group and provisioning start/completion dates when present. Show the existing registration reference and related tracker link when present. Exclude Identity/ERP secrets, tax IDs, raw provisioning errors and runtime account-health claims. |
| Persistence and calculation | Read-only no-tracking queries. One count and one bounded projection for the list. One detail projection and an indexed optional registration reference lookup in the same query. No writes, schema, AutoMapper or new financial calculations. |
| Integration | Exact GET allowlist for the directory list and positive numeric details. Preserve the existing GUID registration lookup and flow. Reuse the same bilingual tenant status names and correct Expired/Cancelled to match the stored enum. |
