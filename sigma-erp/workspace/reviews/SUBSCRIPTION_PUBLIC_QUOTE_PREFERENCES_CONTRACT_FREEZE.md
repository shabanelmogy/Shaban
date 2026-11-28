# Public Quote Preferences

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Scope | Tier M, customer landing, quote form and operator handoff |

The public portal contract owns the page layout and existing anonymous intake. The legacy CustomerMVC public form and the existing QuoteRequest DTO already expose billing period and support level. The protected quote detail returns both. The Speed analysis guide and dated R0372 indicate a separate quote workflow. The pinned Odoo Sales guide describes quotation preferences as preceding confirmation and invoicing. Sigma's existing enums and storage own the preferences here.

| Contract | Decision |
|---|---|
| Published cards | Display published support and the existing counts for users, vehicles, branches and drivers. An explicit null capacity is unlimited under the catalogue contract. A missing field does not become an unlimited value. Keep curated features from the server. |
| Card to intake | A card action fills the existing quote form with that card's billing frequency and support tier, then leads to the quote section. It does not add a plan binding. The customer can revise both values and contact/count fields remain untouched. Holding a receipt or sending a request freezes the current submission. |
| General intake | Default to Monthly and Standard, as the API already does. Accept the declared BillingPeriod and SupportLevel enum values, including Custom as a customer preference. Submit the two values with the current contact and count fields using the existing POST. Use the existing saved quote ID as confirmation. |
| Validation and sales handoff | Apply enum validation to the existing API model and keep data projection to protected quote details. Reject undefined values before saving. The requested custom frequency is not offered as a provisioning term. Quote, subscription and invoice state transitions remain distinct. |
| Integration and evidence | Reuse the Angular public landing, typed Reactive Forms, existing endpoints, bilingual help and theme. No schema, provider, pricing or account-activation change. Cover actual form navigation, editing, receipt retention, server validation and saved preference round trip. |
