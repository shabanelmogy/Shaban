# Sigma Customer Portal Public Surface Contract

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |

The new Angular workspace follows the existing standalone root, lazy routes, feature models/services/components and bilingual vocabulary structure. Its public landing is a product page with normal document flow inside one scroll container. Sigma's internal CRUD and step-editor shapes apply to later authenticated features. The owner requested a distinctive customer-facing design and delegated design choices. The public page uses an original fleet photograph, a high-contrast brand palette, responsive editorial layout and real backend data.

| Concern | Source and decision |
|---|---|
| Public plans | GET /api/subscription/plans/public. Read Results of SubscriptionPlanDetailVM. Render returned descriptions, plan periods and limits. No fallback plans. The response has no currency field, so the first slice uses a quote CTA for pricing. |
| Quote request | POST /api/subscription/quotes/submit with the existing QuoteRequestCreateVM. Submit validated contact and count fields. Existing month and standard support defaults apply. Existing estimate is not surfaced as an offer. Show acceptance only when the server reports business success and returns a durable numeric ID. |
| Public access | Only the two established public operations belong to this slice. The development proxy matches the exact paths and allowed methods. Production ingress must mirror them and handle ordinary path navigation without returning HTML to unknown API paths. |
| Loading and errors | Distinguish loading, empty, unavailable and populated plans. Handle HTTP errors and failed envelopes. Quote entry stays visible after rejection, blocks repeat clicks in flight, and preserves the returned reference in the current view. |
| Localization and guide | Arabic and English labels and document direction; contextual onboarding help appears in the public UI. User-entered identifiers and backend catalogue descriptions retain their source values. |
| Data | The existing SubscriptionAPI writers and environment configuration own quotes and plan data. No schema, state, permission, pricing or business-rule change in the public UI slice. |
| Acceptance | Compile Angular, run scoped request/form specifications and review source. Visual browser, integration, production ingress and later protected features are tracked independently. |
