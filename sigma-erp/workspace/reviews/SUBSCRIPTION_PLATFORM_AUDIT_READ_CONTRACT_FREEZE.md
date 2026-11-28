# Platform Audit Log Read Contract

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Scope | Tier M, protected platform audit list in the Angular operator workspace |

## Evidence and chosen shape

The platform evolution plan calls for a read-only audit viewer. The legacy billing and audit freeze already exposes the audit resource through the Administrator-only CustomerMVC and keeps the legacy API service-authenticated. The role freeze grants the Administrator every defined portal permission and delegates narrower capability sets explicitly. The existing audit table records real quote status changes with entity, action, actor and time. The Angular viewer adopts that same source with a narrow metadata projection. No screenshot was supplied.

Speed's Audit Trail explanation and the separate dated controller C0004 establish the searchable audit-list pattern. The pinned Odoo Rental pickup and return guide records those actions in record history. These references inform discovery and traceability. Sigma already owns history for individual subscriptions and quotes through their protected routes. The new list reads only persisted platform audit rows and does not imply exhaustive action coverage.

| Concern | Owner and decision |
|---|---|
| UI list shape | UI01 and UI1–7 list portion. `Workshop/Job/components/list` supplies title, search/reset and separately scrolling result rows. Use the sibling portal's existing FeatureTitleComponent, workspace styles and PortalPagerComponent, as used by its finance list. No row action, editor, export or details. |
| Backend | BE17 read-only operation within the existing SubscriptionAuditService. Direct typed no-tracking projection with the model's existing soft-delete predicate. No joins, dependencies on other screens, write path, AutoMapper changes, cache or migration. |
| Columns and identity | Event time maps to `performedAt` / `PerformedAt`; action to `action` / `Action`; record type to `entityName` / `EntityName`; record number to `entityId` / `EntityId`; operator identifier to `performedByUserId` / `PerformedByUserId`. `id` / `Id` tracks the row. Raw before/after values, notes and tenant/subscription foreign keys are outside this read. Display unavailable actor and record values explicitly. |
| Filters | Optional trimmed `search` (maximum 80 characters) matches stored entity name or action using database text comparison. Optional `recordId` is a positive 32-bit integer and matches `EntityId`. The portal normalizes Arabic-Indic and Eastern Arabic-Indic digits before serializing the record ID. Omitted filters apply no restriction. The API validates page 1–1,000,000, defaults to 1 and rejects unsupported or repeated query keys. It sorts by UTC time and then ID descending and returns 20 rows with page and total counts. Filters run before counting and paging. |
| Access and routing | `/admin/audit` and `GET /api/portal/audit` use `platform-audit.read`, assigned by Security only through the existing Administrator role, including the legacy administrator list. Cross-company metadata access is the same Administrator boundary present in MVC. The portal route, navigation and bilingual in-app guide use the same grant. The exact browser proxy permits GET only. HTTP caching is disabled. |
| Lifecycle | Route query parameters own the filters and page, with search/reset returning to page one. Cancel stale requests, show one loading state, and expose empty/error with retry. Read recorded metadata as-is. Generic audit routes and writers are unchanged. |

Implement the contract in this order: exercise access and the bounded read with an isolated HTTP fixture, implement the existing audit service projection and grant, connect the lazy route and shared UI, then verify portal navigation, proxy methods and affected builds. The user's instruction delegates routine design decisions and requests a single end review.
