# Subscription Finance Viewer

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Mode | Tier M, authorized read workflow |

The approved legacy billing freeze preserves service-authenticated finance reads and defers invoice generation and settlement. Speed billing controller C0651 supplies the invoice-view precedent. Odoo 19 payment and reconciliation material informs the separation of settlement from display. The Sigma EF model establishes all amounts, relationships and statuses consumed here. No screenshot was supplied.

| Contract | Decision |
|---|---|
| Shape | Read variant of UI screen 02, list with routed detail, and BE14 header with child collections. The Workshop Job list and editor establish the title, filter, list and route pattern. The sibling app uses its existing feature title, paged table, detail and feedback owners. |
| Navigation | /admin/finance/invoices and /admin/finance/invoices/:id. Apply search and page via URL query parameters and keep those values on return. Existing session interceptor authenticates finance requests. |
| Access | Security issues platform-finance.read to Administrator and FinanceReader platform assignments. SubscriptionAPI requires that exact permission for both reads. FinanceReader receives finance read only. Tenant/ERP identities remain ineligible. |
| List | GET /api/portal/finance/invoices with page 1–1000000 and an optional 80-character invoice-number search. Trim input. Filter before count and page. Sort ID descending, page size 20. Grid columns invoice number, company, issue date, due date, status, stored total. Row exposes these fields and the invoice ID. |
| Detail | GET /api/portal/finance/invoices/{id}. Include the row fields, stored subtotal, tax and discount, lines, payments and each payment's refunds. Order children by ID. A missing invoice returns 404. Project only the displayed data and stable row IDs. Gateway transaction payloads, payment references and refund reasons are excluded. |
| Amounts and dates | Serialize decimals as JSON strings, display stored values verbatim and make no cross-record calculations. The current schema has no currency snapshot, so the screen displays no inferred currency. Display the calendar date in the serialized record without browser timezone conversion. |
| Lifecycle | Display persisted states. Finance viewer has no action, export, posting, or write route. Issuance, taxes, settlement, refunds and accounting policy remain governed by the legacy billing freeze. No migration. |
| Reads and feedback | Direct uncached reads with no-store; bound the invoice list at the server. Project invoice children using split queries to avoid cartesian fanout. Use one visible loading state per surface, localized empty and retry states, cancel superseded route reads, and add a permission-scoped bilingual guide section. |
| Verification | Phases 0, 1, 2, 3 (read), 5 and 6. Test exact serialization and scoping, Security role separation, API authorization and ingress. Build changed projects and check changed portal files. Browser acceptance remains separate. |
