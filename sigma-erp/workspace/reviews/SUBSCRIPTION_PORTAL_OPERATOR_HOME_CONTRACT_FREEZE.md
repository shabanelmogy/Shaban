# Platform Operator Home and Return Navigation

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Scope | Tier M, existing authenticated portal landing and sign-in behavior |

The operator onboarding and role contracts remain authoritative. Speed's analysis guide and dated R0080 host workspace route establish the usefulness of a distinct platform entry point. The pinned Odoo Rental Orders dashboard illustrates a workflow-first landing page. These references do not establish Sigma permissions or business metrics. The Sigma ERP dashboard demonstrates the shared title and bounded scroll pattern. This portal page is an action launcher without a report or CRUD shape. There is no backend pattern or contract change and no screenshot evidence.

| Concern | Frozen decision |
|---|---|
| Home | Keep /admin as the initial destination. Put the existing Create company and admin action in the shared title slot for onboarding creators. Explain the company → first administrator → review and activation sequence inline. Keep the registration-reference lookup for onboarding readers and identify an invalid reference format before navigation. |
| Workspace links | Use one reactive navigation list for the authenticated header and home. Reuse existing company, catalogue, quote, subscription and finance grants and route paths. Display concise destination descriptions on home. Keep the guide available across roles. Angular guards and SubscriptionAPI remain authoritative. |
| Return after sign-in | The previous manual pattern omits /admin/finance/invoices. Parse the requested return URL and admit a primary internal admin path other than the login path. Preserve query and fragment. Reject other areas, network paths and auxiliary outlets. Angular route matching and guards own destination access. Use /admin for a rejected or absent target. |
| Presentation | Use the existing feature title and theme tokens, semantic links and a bounded responsive content region. Keep bilingual direction, keyboard focus and accessible input feedback. No extra request or calculation is needed to draw the home. |
| Verification | Use the actual Angular routes in isolated tests. Exercise finance deep-link sign-in with query restoration, rejection of non-admin targets, role visibility and same-reference lookup. Build and lint the affected portal sources. Runtime browser acceptance remains separate. |
