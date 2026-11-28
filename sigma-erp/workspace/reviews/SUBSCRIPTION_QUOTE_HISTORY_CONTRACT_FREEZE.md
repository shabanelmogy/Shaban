# Subscription Quote Status History

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Scope | Tier M, committed quote transitions and protected quote history |

The existing quote contract owns eligibility, amount, accepted offers and registration conversion. The platform plan requests attributable audit in the owning workflow. The existing billing audit contract keeps the generic audit routes service-authenticated and read-only. Speed guide and dated R0372 identify a distinct quotation workflow. Pinned Odoo Sales documentation places confirmation before orders and invoices. The Sigma subscription detail history and UI7/03 establish a read-only history precedent. No screenshot was supplied.

| Concern | Decision |
|---|---|
| Producer | A successful quote review transition or conversion appends one QuoteStatusChanged event to the existing SubscriptionAuditLog table. Stamp the persisted quote ID, old and new status names, UTC time and immutable operator ID from the authenticated platform principal. Service-only calls have no operator ID. Intake, generic contact edits, failed validation, denied transitions and conversion replays add no status event. |
| Consistency | Stage the event in the same EF save as the quote transition. A failed save stores neither its change nor its event. Keep the existing concurrency tokens and detach an unsuccessful event. Existing legacy status and conversion routes use the same domain owner. No historical backfill or retention job. |
| Scoped reader | GET /api/portal/quotes/{id}/history?page=1 requires the existing quote policy and a current quote. History exposes only ID, previous status, next status, UTC time and actor ID. An absent quote returns 404. Count and page the quote's status events only, newest time then ID, 20 per page. Keep raw payloads, contact details, notes and price data out of the history projection. |
| Presentation | Add an on-demand, read-only Status history section inside the existing quote details, using the sibling portal's table, pager and feedback patterns. Refresh an open history after a successful review or reconcile. Use bilingual status labels, and identify operations without an attributed person. |
| Boundaries | Keep the protected legacy audit reader and existing publication, billing and conversion behavior. No new grant, financial effect or schema change. Verify scope, authorization, interaction, rollback and replay with isolated fixtures. |
