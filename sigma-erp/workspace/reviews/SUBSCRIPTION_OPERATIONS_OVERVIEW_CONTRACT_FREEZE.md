# Subscription Operations Overview

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Scope | Tier M, administrator operational dashboard and read model |

The platform evolution plan calls for accurate platform status counts. CustomerMVC already exposes its operational dashboard to the Administrator role through SubscriptionAPI's internal credential. The portal roles freeze grants that role all defined platform permissions. The operator home freeze defines `/admin` as an action launcher. The overview is a separate read-only workspace.

Speed's dashboard screen explanation and dated C0762 controller show grouped operational populations and links to work. The pinned Odoo Rental Order Dashboard illustrates orientation by recorded status. Neither reference defines Sigma's company, registration, subscription or quote states. The enrolled state enumerations and the four current portal worklists define the populations below. No screenshot was supplied.

| Concern | Contract and evidence |
|---|---|
| Authority and transport | `/admin/overview` calls `GET /api/portal/operations/overview`. Require `platform-operations.read`, available only through the established Administrator assignment, on the route and endpoint. Include it in shared operator navigation and the bilingual guide. Use the existing session interceptor and a GET-only exact ingress rule. No query parameters, cross-origin change, or caching. |
| Companies | Count live company rows by their saved `TenantStatus`. Read the same unfiltered population as the Company directory. |
| Registrations | Count the existing queue's visible requests with both live parents. Pending, InProgress, Interrupted, Failed and Active are the states. Interrupt an InProgress request with no lease or an expiry at or before the single UTC observation time. Share the query with the worklist. |
| Subscriptions | Count saved `SubscriptionStatus` in the portal subscription worklist's live-company scope. The status is as recorded, including when an expiry sweep is due. |
| Quotes | Count saved `QuoteStatus` for live quote rows, the same population as the quote queue. |
| Response | Existing Result envelope with `companies`, `registrations`, `subscriptions` and `quotes`. Each section is an ordered array of `{ status, count }` for each named status, including zero. Numeric statuses follow the existing enum values. Registration status strings match the worklist. Counts are per section and carry no customer or financial fields. |
| Dashboard UI and references | UI1/UI3, dashboard operational list sections, and BE17 report read model. Adopt `DashboardCardsComponent`'s semantic status lists and worklist links, the portal feature title, shared workspace panel and logical RTL layout. Render status/count rows in definition lists with existing bilingual status labels. Use one internal scroll owner, and existing loading, error and retry behavior. The read refreshes on entry or explicit reload. No filter, table, totals card, chart, editor, print or export. |
| Data and performance | Four bounded group queries with no entity materialization. The queue and subscription parent predicates protect population parity. Apply existing soft-delete filters. No mapping, persistence, schema or revenue/usage policy change. Database collation and timing remain runtime evidence. |

Implementation order: prove the grant, response, population and expiry boundary in isolated tests; extend the report owner and reuse shared worklist queries; wire and verify the guarded Angular view, guide and proxy. Routine design choices are delegated by the owner for a single final review.
