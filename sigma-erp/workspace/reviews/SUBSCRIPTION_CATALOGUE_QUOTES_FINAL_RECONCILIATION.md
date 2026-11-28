# Platform Catalogue and Quote Reconciliation

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Scope | Published-plan eligibility, operator catalogue, quote review and durable accepted-quote conversion |
| Date | 2026-11-25 |

## Implemented behavior

| Owner | Source reconciliation |
|---|---|
| Portal catalogue | Paged search by product name/code, status and availability, product detail with editions/modules and separately paged plans, product publish/archive with confirmation. The portal uses the existing product command owner. |
| Public plans | One eligibility predicate for public reads and initial tenant onboarding. Active product and edition gates match. Existing billing terms remain enforced by registration. |
| Quote operations | Bounded operator list and protected detail, explicit review/offer/accept/reject transitions, copied contact information and locale-aware exact decimal transport. The acceptance note records the decision communicated by the customer. |
| Quote conversion | One reserve reference based on the quote GUID. The exact same onboarding writer owns tenant, identity and ERP creation. A quote becomes Converted only after active linked registration. The reconciliation action completes a link if activation succeeded before the quote save. Legacy status/update/delete cannot bypass a settled quote. |
| Integration boundary | Portal path and method allowlist, operator auth checks, scoped legacy product/plan/quote service authentication and explicit public actions. MVC uses Credential configuration and refuses off-origin or insecure service calls. Its generic client checks HTTP and business failure before allowing success feedback. |
| Shared UI | Sibling portal title and pager components, bilingual menus, guides, loading/empty/error states and internal step-based onboarding. Existing ERP reference provided the list/content shape. Portal-native table and confirmation implementations remain local to this independent build. |
| Storage | Existing quote GUID and platform subscription reference. Action concurrency tokens use the current columns and add no model schema or migration. There was no live database operation. |

## Source and verification

| Check | Recorded result |
|---|---|
| Portal production build and scoped lint | npm run build and npm run lint passed. The initial bundle was 457.05 kB raw. |
| Angular focused tests | Quote service, registration service, public subscription service and quote form. 15 passed. |
| Portal proxy verification | node --test proxy.conf.spec.cjs. 4 passed. |
| Platform .NET focused tests | Quote workflow, quote intake, portal onboarding controller, portal authorization and legacy service access. 23 passed. |
| MVC compatibility build | Scoped SiGma.CustomerMVC build using separate artifacts. Zero errors and warnings. |
| Source checks | Scoped Git diff checks and generated packet drift checks passed. |

The contract freeze determines grid columns, fields and filters. Lists use bounded no-tracking projections, a filtered count, and deterministic paging. Actual SQL timing and index review remain pending representative data. The protected direct registration endpoint and existing ERP session flow are retained. The catalogue's nested editors and later subscription, invoicing, settlement, entitlements, scheduled work and reporting remain on the platform evolution plan.

Focused verification uses mocked HTTP and in-memory database fixtures, including bad quote transitions, exact decimal transport, link recovery, duplicate registration prevention, publication visibility and legacy access. The portal guide was extended at /admin/guide. Browser and live-platform acceptance remain outstanding. No agents, deployment or production operations were used.

Suggested changeset messages:

- Portal: feat: add catalogue and quote workflow screens
- Backend: feat: enforce quote transitions and link approved registration
- Documentation: docs: record catalogue and quote release checks
