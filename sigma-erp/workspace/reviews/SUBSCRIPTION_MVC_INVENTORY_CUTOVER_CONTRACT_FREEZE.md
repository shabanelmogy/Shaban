# Subscription MVC Inventory Cutover

| Item | Value |
| --- | --- |
| Status | Frozen |
| Owner verification pending | yes |

Move the existing add-on, coupon, and company domain registers into protected Angular operator lists. The hosted development counters returned zero records in these three resources. The legacy CRUD implementations store rows. No operational coupon redemption, add-on billing, or domain verification and routing owner was found in SubscriptionAPI. This slice preserves a typed read surface and marks all three registers as recorded data. Real application of discounts and add-ons and effective domain changes require separate business and workflow decisions.

The read-only variant of UI 01 fits all three registers. The sibling portal owns the filter strip, shared pagination, loading states and field-label localization. Use separate API projections, bounded 20-row pages, an optional 80-character search and descending ID, with no generic CRUD forwarded to the browser. The existing catalogue policy governs add-ons and coupons. The existing onboarding read policy governs company domains. These lists expose plan, type, amounts or recorded flags without exposing secrets or performing financial or domain-routing changes. Amounts remain stored decimals without an inferred currency.

The current MVC deployment and public trial intake have separate cutover dependencies. Keep legacy writes and site routing until their disposition is agreed. Use the existing ERP onboarding route for new companies.
