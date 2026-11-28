# Sigma Portal Catalogue and Quote Workflow Contract

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Authority | Owner delegated implementation decisions and asked for the complete platform. The existing public intake and direct onboarding contracts remain authoritative. |

| Concern | Contract |
|---|---|
| Access | Existing approved platform operator identity receives server-checked catalogue and quote policies. Quote conversion also uses the existing registration orchestration. Endpoints are exact method and route pairs in the portal proxy. |
| Catalogue view | Paged product list displays name, code, status and availability. The product detail shows description, editions, modules and plan summary filtered by the selected product. Publish and archive reuse existing domain commands and show their business outcomes. The operator guide distinguishes product status from whether a plan is eligible. |
| Public publication | A public plan must be active and public, with an active public edition and an active published product. The predicate is shared by public discovery and new registration. Supported billing durations remain a separate onboarding gate. |
| Quote queue | Use BE7 typed projection and stable descending quote ID, bounded pages, total, search by company/contact/email and known-status filter. Details expose company/contact, needs, status, offer amount, notes and converted subscription reference. No automatic communication or currency inference. |
| Quote action | New → InReview or Rejected, InReview → Quoted or Rejected, Quoted → Accepted or Rejected. An offer is an explicit nonnegative amount to two decimal places. Accepted records record a customer decision already received by an operator, with a required note. Accepted and rejected are terminal in the review flow. Converted is a separate server outcome. Quote amounts do not write billing state. |
| Conversion | The quote's existing immutable GUID is the stable registration reference. The quote must be Accepted with a saved amount. Reserved quote references are rejected in ordinary onboarding. The authorized conversion route binds the reference to its quote and sends company, selected plan and administrator data through the existing writer. Company comes from the quote. Active registration with a matching GUID and subscription is linked to the quote using its existing SubscriptionId column; a conflict or partial failure never reports completion. Retrying after cross-service activation recovers the same link and does not create a second company. |
| Concurrency and data | Use optimistic concurrency for authoritative quote status/offer/notes and subscription link, protected against stale writes. Accepted or converted quotes cannot be overwritten through legacy generic update/delete. Existing fields, no schema migration in this slice. Use source/bounded in-memory tests; live acceptance remains pending. |
| UI shape | Paged list and separate read-only drill-down for the operational queue. Existing Angular Workshop Job list informed list/filter/rows separation; portal's sibling app owns a shared title, listing state and filter/pager conventions. Quote review action includes note and amount where relevant; conversion reuses UI12 registration steps. Speed guide and dated code maps contain no matching platform-operator workflow. The scoped Odoo rental collection has no matching authority for this internal SaaS flow. |
