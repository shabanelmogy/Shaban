# Sigma Subscription Billing and Audit Access Contract

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Scope | Legacy SubscriptionAPI billing, financial records, audit and reports, with CustomerMVC consumer reconciliation |

## Evidence and ownership

Speed guide sections on rental and lease invoicing cover ERP documents. The dated Speed billing controller C0651 shows a separate subscription invoice viewer with open/cleared states and payment details. Odoo 19 customer invoice and payment documentation relates financial settlement to reconciliation. Neither reference establishes Sigma's provider, currency, tax jurisdiction, proration, refund or accounting policies. The current Sigma implementation accepts an arbitrary payment reference and marks a payment, invoice, subscription and tenant paid or active. Generic financial routes accept caller-supplied totals and statuses. These are preliminary paths with no authoritative settlement evidence. Master4 and BE6/8/15 govern protected reads and financial write ownership.

| Decision | Proven behavior and resulting contract |
|---|---|
| Read routes and access | Existing invoice, payment, refund and audit list/detail/select routes and report reads require the established platform service credential. CustomerMVC uses its existing authenticated server-side client path for resource reads and switches typed reports to that same path. The Angular public proxy has no financial routes. |
| Financial writes | Remove preliminary generation, create/confirm/fail/mock-payment routes and generic financial POST/PUT/DELETE. No in-scope caller uses the named billing commands. Legacy MVC financial lists remain available with read-only controls. |
| Audit | Preserve append through the internal audit service and remove generic external writes. |
| DTOs and mapping | Keep current read contracts and retain only read AutoMapper maps for these removed public commands. Invoice header lists do not load lines, while details retain them. |
| State and persistence | This slice changes no payment, invoice, refund, subscription or tenant state and introduces no schema change. The financial record editor shape is deferred with the missing financial workflow. |
| Unresolved | Legal issuer, supported currency and taxes, plan-price snapshot and cycle, payment provider or verified bank settlement authority, refund approval and accounting owner. Actual invoice issuance and settlement require those inputs. |
