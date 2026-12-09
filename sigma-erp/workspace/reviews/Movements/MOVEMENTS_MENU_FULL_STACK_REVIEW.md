# Movements menu review, 2026-12-06

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Scope | Six operational sidebar entries and the bilingual Movements guide |

## Journey and authority

The sidebar links NRM, Workshop Movement, Custody Movement, Delivery Movement, Collection Movement and the unified log to their list routes. The first five use UI01 list-owned dialogs. The log is a paged operational reader with a six-tab source viewer and printable check card. The Workshop master has its own menu and remains a related reference. No screenshots were supplied.

The October Movements frontend freeze supplies the original column, filter, date and editor contracts. The NRM, Workshop, Custody, Delivery, Collection and Logs Movement access freezes under `../Authorization` govern the current operations and historical branch ownership. Current approval actions use the existing shared document approval owner. This review changes no permission key, approval transition, financial calculation or document write contract.

Phases 0–6 covered menu discovery, the consumed log contract, list/query changes, editor changes, the existing Collection Delete confirmation, route and lookup integration, and scoped reconciliation. Schema migration and new lifecycle implementation do not apply. Speed actions requiring new lifecycle or financial rules remain outside the frozen contracts.

Speed's 2026-10-27 guide, chapter 9, describes employee custody, non-revenue movements, workshop visits and delivery. The 2026-10-28 Movements menu has the same six workflows. The entry controllers are C1119, C1459, C0755, C0771, C0693 and C1631 respectively. Reference actions such as close, return, send and invoice need their own Sigma domain contracts. Odoo's pinned pickup/return description concerns rental product quantities. It supplies no vehicle check-card answers or Sigma posting rule.

## Findings and reconciliation

| Menu entry | Evidence and approved correction | Operator check |
|---|---|---|
| NRM | Initial filter construction depended on initialized context and lost the permitted employee. Apply the restored filter to the first read. On leaving a direct editor, return the inbound list query. | Open an employee-filtered link, view the record, then confirm employee, month and page. |
| Workshop Movement | Restore the original list query after a direct editor. Bind active supplier/vehicle option sources to shared cache updates, preserve selected labels and use the page or dialog progress owner. | Return from a direct detail link with page and date filters. Change an eligible reference option while the form is open. |
| Custody Movement | Resolve initialization before applying permitted employee and branch filters. Direct detail links load the saved record without mounting the grid or requesting list-filter options. The grid defers progress to the page loader. | Open filtered custody and a direct detail link. Compare first read, visible branch/employee and requested lookups. |
| Delivery Movement | Changing agreement now clears the old vehicle's fuel, mileage and driver context. The explicitly selected execution branch is independent of agreement lookup, and must remain writable at save. | Switch between two agreements for different vehicles and inspect the final branch and readings. |
| Collection Movement | Preserve the explicitly selected receiving branch, clear obsolete vehicle readings, and respect optional driver lookup. Revoke the pending delete confirmation when its access is lost. Persisted collection and settlement guards remain authoritative. | Switch and clear the agreement, then save with an eligible branch and no optional driver. Cancel a delete or withdraw its grant before confirmation. |
| Movement log | The server now applies date mode, reference and displayed plate consistently before paging. It uses the stored actual rental return, matches damage by the saved agreement when present, and widens subtraction before deriving the odometer difference. Unsupported agreement details stay out of row actions. Exports, list reads and queued print use the applied query's grants. The check card keeps source-specific driver and readings distinct and supports checklist retry. | Use two agreements on one vehicle and different departure/return days. Compare the search, counts, Excel, report and check card. Verify an interrupted protected output and retry after checklist failure. |

## Read and action contracts

The log uses `CollectionMovement/GetMovements`. Its 20 grid fields match the serialized projection in this order:

```text
movementNo, movementType, refNo, plateNo, makeAndModel, contact, contactCode,
dateTimeOut, dateTimeIn, kmOut, kmIn, kmDifference, fuelLevelOut, fuelLevelIn,
branchOut, branchIn, notes, isClosed, createdAt, createdBy
```

The additional action and identity fields are movementId, movementKey, source, hasNewDamages and supportsSourceDetail. The final flag distinguishes rental agreements served by the existing detail endpoint from other agreement rows. Collection, delivery, workshop movement and NRM have dedicated readers. Source and session grants are checked separately. The agreement and vehicle IDs used for damage matching are internal to the server. Fixed order and header filters are retained. Exports and report printing fetch every matched page. Record printing first reads the selected detail. Lookup revocation cancels an already pending output, even if access is restored within the same UI update.

The endpoint uses the stored return timestamp, odometer, fuel and visible branch where available. Estimated return dates and prices are outside the projection. A row with no saved driver keeps the check-card driver field empty. The list-level contact can legitimately be the customer. No migration or backfill is needed. The screen consumes the existing persisted records, with no changes to transaction, AutoMapper or attachment ownership.

## Shared owners, performance and readiness

The Job list provides the shared filter panel and fill-grid reference. The module uses DataTable, EditorDialog, ReferenceLookupBindings/Status and ReportPrintService. Operational reads and writes remain direct. Eligible reference watches manage current labels. Dialog reads have local feedback and list reads use page progress. No new global component or product-wide override is introduced.

View cost for direct custody drops the unused list-filter calls. Reference-filtered log reads skip NRM and Workshop queries because these rows expose no reference. The log still combines multiple sources before final grid filtering, counting and paging. Full export repeats the authorized paged query. Create uses the owner's normal validation, one save and list refresh. Collection Delete uses confirmation, server eligibility, delete outcome and refresh. Edit is outside the five movement forms. No measured latency or execution plan establishes a new index requirement.

Test scenarios use isolated fixture records and do not alter application data. For operational acceptance use an accessible working branch, employee, two vehicles with differing readings, a recorded rental return, an agreement without a rental detail reader and separate source/lookup grants. Check both languages, print and cancellation in the application. No user-visible performance figures were measured.

## Verification

The root owns integration, the shared contracts, guide and scoped diff review. Three independent reviews covered NRM/workshop/custody, delivery/collection, and the server-side log reader in parallel to reduce review time. The menu guide is registered at `/UserGuide/movements` and its content is `src/app/modules/UserGuide/content/movements-guide.ts`.

| Check | Result |
|---|---|
| Canonical packets | `Generate-SigmaRecipes.ps1 -Check` verified all eight packets. |
| Angular build | `npm run build -- --configuration development --output-path ../.codex-build/movements-menu-dec/web --progress=false` succeeded. |
| Angular specs | Scoped Angular CLI `ng test --watch=false --browsers=ChromeHeadless` with explicit includes passed 19/19 for custody, NRM and workshop, 13/13 for delivery and collection, and 8/8 for the movement log. |
| Angular lint | Scoped `eslint --no-cache` checked the 25 changed/new TS and HTML files. |
| .NET workspace build | `dotnet build SiGma.ServerAPI/SiGma.ServerAPI.csproj --no-restore` with a temporary output directory succeeded on retry, with 14 existing warnings and zero errors. An earlier attempt encountered a concurrent Sales source compile error. |
| .NET build and tests | `dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj --no-restore --filter 'FullyQualifiedName~MovementLogQueryTests\|FullyQualifiedName~MovementLogAccessContractTests'` built the API and test project and passed 13/13 in the verification worktree. The worktree contains the same four scoped .NET files over `44b75522`. The tests use EF InMemory. |
| Operational acceptance | Interactive application, SQL Server plans and print preview remain owner checks. |

Suggested commits:

- Angular: `fix(movements): preserve filters and movement editor context`
- .NET: `fix(movements): align log queries with stored movement data`
- Docs: `docs(movements): record menu review and verification`
