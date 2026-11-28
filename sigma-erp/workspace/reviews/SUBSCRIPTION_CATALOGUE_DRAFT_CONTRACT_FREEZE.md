# Sigma Portal Product Draft Editor

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Scope | Create and edit nonfinancial product drafts |

| Concern | Contract |
|---|---|
| UI shape | UI01 editor for product metadata. Use one modal for create and edit in the sibling portal. Keep the existing list, detail and publishing workflow. |
| Access | Use the existing catalogue permission in both typed routes. Existing MVC operations use the same product writer through its service-authenticated routes. |
| Write fields | Name (250), globally unique code (80), optional description (2000), product type (existing enum), and nonnegative display order. Normalize whitespace at the server. Status is server-owned. |
| State | Creation persists Draft. Editing is available only while the product is Draft. A concurrent state change rejects the edit. The legacy soft-delete route is restricted to drafts to preserve the archive prerequisite for published products. Dedicated publication/archive commands own publication status changes. |
| Storage | Reuse Product and the existing unique code index. Treat codes of deleted rows as reserved by that index. No pricing, editions, plan policy, ledger or schema changes in this slice. |
| Evidence | Current Product EF widths and ProductType enum, existing catalogue permission, published dependency and list/detail screen. The Speed and Odoo rental references have no authority over a Sigma SaaS product draft. Sigma UI01, BE6/8 and Master4 govern the editor and validation. |
