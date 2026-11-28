# Subscription Onboarding Worklist and Recovery

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Scope | Tier M, existing onboarding data and recovery routes |

The current onboarding and quote contracts authorize platform readers to inspect saved registration records. Speed guide and dated host Tenants route R0037 supply a company search precedent. The pinned Odoo Rental Orders dashboard shows a status-oriented worklist. Sigma owns all registration status, leasing, identity and quote rules. The Workshop Job approved reference supplies the list shell, filters and pagination. Use screen 01's read variant and the existing routed tracker. No screenshots were supplied.

| Contract | Decision |
|---|---|
| Worklist | /admin/tenant-registrations. GET /api/portal/tenant-registrations/queue requires the existing onboarding read policy. Use visible platform company and subscription rows joined to the saved request. Columns are Company, Company address, Registration reference, Registration state and Setup started. Return only these values. Order by descending tenant ID. Count and project 20 rows per page. |
| Filters | Optional search of at most 250 characters on trimmed company name or address. A complete GUID means exact reference lookup. Optional known registration-state filter. Save filters and page in the route query and retain them on return from details. |
| State | Pending, InProgress, Failed and Active come from registration status. An InProgress row with no live lease is shown as Interrupted so the operator can find it. A live lease uses the existing claim boundary. Unknown persisted states are omitted from the worklist. The state describes registration provisioning. |
| Tracker | Existing detail and legacy MVC routes remain. Portal details add recovery information computed from saved status, lease and reserved quote reference. Open a visible matching quote only for quote readers. Offer direct resume only when its saved request is incomplete, unleased and unreserved and the operator has the existing resume grant. Under a live lease, show the current processing state and refresh. No direct recovery for a missing row. Keep the existing create action restricted to onboarding create. |
| Authority | A quote's GUID reservation, including soft-deleted quote rows, remains governed by the existing registration writer. No quote content, credentials, lease IDs, raw errors or contact fields in the queue. The existing direct and quote writers retain their state and concurrency checks. The read contract grants no write authority. |
| Persistence | No schema or financial effects. The worklist has one count and one bounded no-tracking projection. The tracker reads one request with its scalar parents and one bounded quote reservation lookup. Reads are uncached. |
| Integration and verification | Register the exact GET proxy and a guarded menu entry, reuse FeatureTitle and PortalPager, add bilingual filter/action state and guide, and validate the real endpoints and recovery paths. Avoid a live environment for local scoped tests. |
