# Catalogue Edition and Plan Drafts

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Scope | Product detail edition and plan draft authoring, dedicated portal endpoints, and matching legacy writers |

| Decision | Evidence and contract |
|---|---|
| Established data | Use the existing Product, ProductEdition and SubscriptionPlan tables and unique scoped code indexes. Resolve the product and edition on the server. An update cannot reparent a child, and portal read/edit access is scoped by route product ID. |
| Editor fields | Edition has name, code, description, type, custom/public and display order. Plan has edition on creation, name, code, description, supported term, base/yearly/setup rate, trial days, the existing typed limits, support, public/recommended and display order. Rates and storage are exact decimal values with up to two fractional digits and use string transport in the portal. Blank limits retain existing unlimited semantics. |
| Action state | Create and edit under an active draft product. Plans must use an active edition of that product. A plan already assigned to a subscription is immutable. Out-of-scope child IDs produce 404 and use of unavailable drafts produces 409. Legacy edition and plan write calls pass through the same rules. Legacy soft deletion requires a draft and no dependent plan or subscription references. |
| Publication | Only zero-fee new or updated plans can be opted into public discovery. Nonzero draft rates are configuration for future sales; no charges, invoices, payment or entitlement action results from their entry. Preserve frozen discovery and registration rules and previous published records. A product's existing explicit publish command still requires a public active edition. |
| Existing MVC request | Verify the published-discovery predicate when the legacy trial request carries a plan ID. Reject a private, inactive or unsupported plan before saving. An unselected-plan request remains Pending, and a selected trial uses the configured trial duration. The trial is a platform record and creates no Identity/ERP credentials. |
| Consistency | A serializable relational transaction covers parent eligibility, ownership, dependent-record checks, scoped duplicate checks and save. Product publication reads the edition prerequisites under the same transaction policy. A single aggregate save persists each draft mutation. No schema changes. |
| Application ownership | The existing catalogue policy guards reads and writes at the controller. The browser proxy lists allowed paths and verbs. A successful modal write refreshes the product and plan detail. Opens use direct reads and never reuse stale cached editing data. |
| References | UI01 and BE13 govern the single-record editor shape and guards. The Workshop Job list and shared ERP editor dialog were reviewed. Use the sibling portal's established controlled native dialog presentation. Speed's guide and dated account billing controller concern billing reads. Odoo's recurring-plan and tax references separate term configuration and pricing policy; Sigma source establishes field names and term codes. |
| Pending | Issuer, supported currency and tax policy, sales rate snapshot and verified settlement remain outside this draft contract. Modules, plan features, add-ons and coupons have their own authoring and entitlement rules. |
