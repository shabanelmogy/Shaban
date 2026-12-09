# Data Entry Corrections end-to-end review

| Item | Value |
|---|---|
| Status | Draft |
| Owner verification pending | yes |
| Reviewed | 2026-12-07, current working copies |
| Scope | Request and model lists, editors, private evidence files, request closure and approval tracking |
| Mode | Tier M, application-source read-only, with bounded experimental SQL reads |

## Findings

| Priority | Condition and observable effect | Owning source and acceptance criterion |
|---|---|---|
| P1 | A stale editor can silently undo another user's edit on either resource. Both users open the same record. The first adds evidence and saves. The second changes only the description and submits the original file list. The server reads the current row, moves the first user's newly added file into retired history, and replaces the collection. The attachment disappears from the record and loses live-file read access. Concurrent description edits can likewise overwrite one another. | Request service lines 127–147 and model service lines 115–129, under `SigmaBackend/SiGma.Business/Services/DataEntryCorrections/`. The editor sends a full snapshot at `correction-editor.component.ts` lines 281–295. Neither detail nor update carries the revision seen by the editor. The transaction lock serializes saves. The request status concurrency token reflects the state read at save time. Acceptance: reject a stale update, keep the draft and preserve the first editor's changes for both resources, including the bulk update path. |
| P2 | A user with correction editor and upload grants but without media-delete access can upload a draft attachment and then get stuck on Discard. Cleanup returns a failed path, Retry repeats under the same grant, and the pending discard disables further editing. Cancel, Escape and route exit all require successful cleanup. This also occurs when cleanup access is permanently withdrawn after upload. | `correction-editor.component.ts` lines 118–134, 311–345, `document-upload-tracker.service.ts` lines 132–161. Provide an exit that preserves the private file rules and independent grants. Verify ordinary discard, cancelled discard and cleanup failure with this grant combination. |
| P2 | Closed corrections fall through to reversible in the approval source reader. With an enabled policy, an eligible reviewer and a reversible step on the current **closed** revision, the approval workflow can offer and accept Unapprove. This changes the approval step and leaves the correction itself closed. | `DocumentApprovalSourceReader.cs` lines 128–150, `DocumentApprovalService.cs` lines 304–316 and 689. Master4 requires terminal-state alignment for registered documents. A decision made on the open revision may become stale after closure, so verify with an eligible step on the closed revision. Both action availability and the server decision must respect the terminal state. |
| P2 | The error panel's Retry always refreshes the grid. For example, if Excel fails on page two, Retry clears the error and reads the visible list page. No workbook is generated. A failed Close/Delete also receives the same list-only recovery label. | `correction-workspace.component.html` lines 33–36 and `correction-workspace.component.ts` lines 222, 279–297. Retry export against the applied query. Give mutation failures an accurate recovery action and re-confirm destructive operations. |

The above outcomes follow from the current source. No concurrent edits, approval decisions or media operations were executed against the stored sample.

## Coverage and reconciliation

| Screen or handoff | Evidence checked | Result |
|---|---|---|
| Entry, actors and boundaries (phases 0–1) | Sidebar, `pages/routing.ts`, both feature route arrays, `route-access-policy.ts`, list-host templates and unsaved-exit guards | Two UI01 lists with controlled Create/View/Edit dialogs. Separate BE pattern 1 records. Old create and details links redirect to the corresponding list. The operator registers an issue against support coverage. Correction of the affected business record takes place in its owning workflow. Models do not generate requests. |
| Reference and amendments | [Frozen domain contract](Archive/Completed/2026-10-23/DATA_ENTRY_CORRECTIONS_FULL_STACK_CONTRACT_FREEZE.md), [maintenance plan](DATA_ENTRY_CORRECTIONS_MAINTENANCE_EVOLUTION_PLAN.md), [frozen access amendment](Authorization/DATA_ENTRY_CORRECTIONS_ACCESS_CONTRACT_FREEZE.md), [historical screenshot inventory](Archive/Completed/2026-10-23/DATA_ENTRY_CORRECTIONS_FULL_STACK_REVIEW.md), Speed S148 original text and 2026-10-28 sidebar 27 route R0127, C0338 list, C0336 editor, C0337 logs and linked upload modal | Description, SLA, optional documents, open/closed lists and export match the functional baseline. Sigma combines the lists through a status filter. Newest record ID is the default order, with no close-date cutoff. Speed's single-SLA preselection is absent. Reply log, priority and customer-care coordination are reference differences outside the frozen Sigma contract. The separate model is Sigma-specific. No fresh screenshot or video supplied. The pinned Odoo rental collection has no applicable authority over this support workflow. |
| List, filters and output (phase 2, both lists) | `CorrectionWorkspaceComponent`, `CorrectionApiService`, `Service.ListQuery/GetManyAsync`, both profiles and ListVMs | Request columns EntryNo, DateTime, By, Detail, Status correspond exactly to ListVM Id plus those five fields. Model column Detail corresponds to Id, Detail. Open is 0, Closed is 1, All omits the status predicate. Model has text search only in the filter panel. Search, column filters, sort and paging feed the applied query. Filter before count, deterministic ID tie-break, 15-row default, complete Excel reads in blocks of 100. Both lists retain row identity for actions. No period filter, totals or print contract. Export failure recovery is a finding. |
| Detail, write and data ownership (phase 3) | Both detail/add/update VMs, profiles, services, entity configs, `CorrectionInputPolicy`, Angular form and tracker | Detail, selected agreement IDs and attachment paths are editable. Update adds Id. Server owns number, creation time/actor, lifecycle and request agreement text. The server checks nonblank description up to 10,000, unique positive IDs, and eligible agreements for a changed complete selection. An unchanged historical selection is preserved. EF and AutoMapper persist on the tracked record, with one logical save under tenant correction and SLA locks for add/update. Stale-snapshot conflict handling is missing. |
| State, access and settings (phases 1, 4–5) | `PermissionAuthorizationFilter`, endpoint resolver, reviewed operations, correction access, `SupportSlaAgreementService.AvailableAsync`, settings directory, approval catalog, endpoint rules, source reader and decision service | View grants are resource-specific. Create/Edit need the available-SLA read in the editor. View avoids it. Direct API actions have their own operation grants. Row membership and current context gate UI actions. Request Open → Closed is idempotent, with no reopen; either state permits otherwise-authorized edit/delete. The model has no Close. Company-owned records have no business branch field. Request approval is independent tracking outside NativeSources. No approval check gates Close. The model is absent from the approval catalog. Closed-state reversal is a finding. No financial posting, tax, quantity, settlement or settings output. |
| Private files, failure and reversal (phases 3–5) | FileField/FileLink, EditableRows, DocumentUploadTracker, CorrectionAttachmentPath/Policy, FileStore and CorrectionAttachmentMediaAccess | Private PDF/JPEG/PNG up to 5 MiB, uploader and tenant checked on attachment, live-owner access required for reads, retired references protected. Removal/replacement of a saved file is deferred until successful record save. Soft deletion retains ownership evidence. Sent-save success is latched before cleanup retry. Discard without cleanup access is a finding. |
| Loading, cache and session (phase 5) | Routed components, Layout default page loading, navigation interceptor, list switchMap, editor effects, session trackWrite, direct Available service, shared dialog and protected file reader | List/search/paging/export and row mutations acquire/release page loading. Detail and Available use dialog-local reads with explicit errors and retry; View reads detail only. Save pairs a write lease with the shared dialog overlay. No reference-cache opt-in for list, detail or Available. Private file and approval status are operational reads. Query-only navigation preserves reads; lost access fences publication. Approval and file dialogs follow their shared owners. Actual overlay visibility and timings await visual/runtime verification. |
| Operator guide, language and shared UI (phase 6) | Bilingual `UserGuide/content/data-entry-corrections-guide.ts`, guide reader, sidebar, workspace/editor templates, both vocabularies, FilterPanel, DataTable, EditorDialog, FileField and FieldError | Guide covers both records, historical agreements, edit/close/delete and file cleanup. A scoped static key check located all 52 literal correction keys in both vocabularies plus both enum labels. Labels, keyboard-accessible controls, first-invalid focus, modal close handling and shared theme tokens are present. Guide promises explicit discard, affected by the cleanup finding. |

### Responsive and operation performance

Both lists and all three modes of both dialogs share the layout owners below. Use the [UI29 matrix](../../ui/29-verification-expectations.md#responsive-consistency-gate). All visual results are pending.

| Layout | Source evidence and expected visible result |
|---|---|
| Request and model list | Shared route host/list panel and fill grid own the viewport and row scroll. Search precedes request status; model displays search alone. Shared FilterPanel has medium tracks at 1250px, filter disclosure below 1200px, and stacked fields/toolbar at 720px. Global page padding changes below 992px. Verify both sides and intermediate widths with long Arabic labels, both themes, keyboard access and the status overlay. |
| Request and model editor | Shared EditorDialog width 840px with 1099px/767px responsive widths, viewport height cap, padded content and fixed footer. Shared editor grids reduce to two columns at 1024px and one at 700px; dialog footer styles change at 620px. Check short height, long SLA names, validation, links and scroll-to-footer using both languages. |
| View / list and Excel | List performs a filtered count plus a page read. The inherited materializer loads whole entities including current and retired file collections and agreement IDs before mapping to lean DTOs. Excel repeats this work for every page. A feature-level projection could reduce transfer without changing the grid contract. View opens with a single detail HTTP read; opening a protected file or approval view adds its own read. |
| Create | Available followed by optional uploads, local form validation, one aggregate POST, server eligibility and file ownership checks, save, any cleanup, then grid refresh. No repeated list bootstrap lookup. |
| Edit | Detail then Available are serial. PUT queries the current row, checks changes and persists the full snapshot, followed by cleanup and refresh. A stale client can remove a newer change. Bulk validates before the batch save. |
| Delete / Close | Confirmation, resource operation, tenant lock, current row and dependency check on deletion, soft delete or one state update, then list refresh. Closing an already closed record returns success. |

The bounded sample is insufficient for a new index recommendation. Before/after timing, SQL plans, Excel at multiple pages and interaction during slow requests remain unmeasured.

### Overrides and forwarding methods

Compared all **15 backend service overrides** (eight request, seven model) with the generic service and their consumers. Keep all 15 for their existing responsibility. The stale-update finding requires strengthening the write contract.

| Members | Caller and disposition |
|---|---|
| Both SearchColumns; request ApplyListOrder | Keep. The list uses resource-specific search fields and request sorting matches its displayed number/actor fallback. All other sort fields use the base owner. |
| Both AddAsync / AddListAsync | Keep. Generic and batch callers require SLA checks, attachment checks, locks, validate-before-save and request-only metadata. |
| Both UpdateCoreAsync / UpdateListAsync | Keep. Inherited UpdateAsync delegates into the hook. Single and batch preserve metadata and retired-file evidence. |
| Both RemoveAsync / HandleActiveAsync | Keep. Generic Delete/Activate callers need the shared correction lock; Delete uses the dependency-aware removal helper. There is no Activate action on the two grids. |

Frontend and boundary forwarding decisions: keep both list-host canDeactivate methods and both route guard callbacks (route-to-mounted-editor contract), the workspace canDeactivate (also blocks pending actions), retryList (access/busy check), editor onDialogEscape (event handling plus dirty exit), the model/request service constructors (controller binding), request close transport and backend controller CloseAsync (endpoint binding/result conversion). The six shared API methods own paging, transport or response policy. Keep both ValidateFilesAsync adapters for uploader lookup and the lock wrappers for their transaction/SLA boundaries. Simplification candidates: displayDate delegates unchanged to formatDisplayDate; attachmentRemovalAllowed wraps canRemoveAttachment solely to preserve a bound callback. Exposing the formatter directly and retaining one bound eligibility callback would preserve their template and EditableRows callers. No extraction or implementation in this review.

### Experimental data and owner acceptance

Bounded SELECTs verified hosted ERP development database `SQL5106.site4now.net / db_a82a9c_sigmaoperations1`, subscription **1007**, on **2026-12-07**. Read only the two resource tables, their SLA / approval dependencies and migration metadata. No raw description, personal name or file path was exported.

| Check | Result and disposition |
|---|---|
| Request data | One stored, live, open request (ID 1), nonempty number, actor, description and SLA text. One selected SLA ID resolves within the subscription. Zero active or retired attachments. No closed record. Retain the request and historical selection. |
| Model and create readiness | Zero model rows. One live active SLA, expired 2026-10-22. Zero eligible options for new requests or models. An authorized owner needs an eligible SLA for a positive create scenario; existing historical edits can retain their selection. No data repair indicated. |
| Approval and schema | Zero live correction approval policies and zero attempts for request 1. Ownership migration `20261110173039_update-auth` is recorded; live ownership columns were readable. The November handoff's pending schema action is resolved on this target. No migration executed. |

Owner acceptance: with an eligible SLA and representative grants, exercise both create/view/edit/delete flows, a stale two-editor save with new evidence, upload followed by discard under upload-only media access, an approved stage on a closed revision with an enabled policy, failure on a later Excel page and a subsequent retry. Verify visual behavior at the intervals above. No build, application tests, lint, browser session, write SQL, migration, commit or deployment ran. Packet drift check passed all eight entries. No subagents were used. Only the review and recent-work index were edited. The existing changes to SLA locking in the two services and shared policy were read as the current source and preserved.

Suggested documentation commit: `docs(corrections): record end-to-end review and experimental data readiness`.

## Remediation reconciliation

The [frozen remediation contract](DATA_ENTRY_CORRECTIONS_REMEDIATION_CONTRACT_FREEZE.md) governs the four fixes authorized after the review. The original findings above record the pre-fix behavior.

| Finding | Source reconciliation |
|---|---|
| Stale edit | The detail profiles generate an edit version from the same persisted fields inspected by the write services. Request and model updates compare that version under their existing transaction boundary before mutation. Batch preparation rejects a stale item before changing any row. The editor echoes the version and retains the draft on a failed save. |
| Discard and private files | The existing tracker still tries cleanup first. After failure the shared close path offers an explicit confirmation and leaves any remaining draft file private. The editor retains its cleanup retry. No new grant, endpoint or cleanup worker. |
| Approval reversal | The common source reader returns false for a closed request. The approval service acquires the correction lock before reading and deciding, so a concurrent close and approval decision are ordered. |
| Retry | The operation supplies the inline error. The retry button dispatches list refresh or Excel according to the failed read. A Close/Delete retry must go through the row and confirmation again. |

The UI01 components, generic service hooks, private-file history and ListVMs still match the earlier layout and field contracts. The bilingual guide describes the four changes. The detail/update version fields require the Angular and API versions to be delivered together. No migration or data repair is needed. Interactive acceptance and SQL lock timing remain pending.

Verification of the remediation.

- Builds: Angular development `npm run ng -- build --configuration=development --output-path=<temporary directory>` succeeded. The scoped .NET test build compiled `SiGma.ServerAPI` and its dependencies into an isolated output directory because the running API locked the default destination.
- Angular tests: `npm run ng -- test --watch=false --browsers=ChromeHeadless --ts-config=<temporary scoped spec config> --include='src/app/modules/Data Entry Corrections/shared/*-access.spec.ts'` passed all 45 tests. The temporary config included the existing test bootstrap and the two correction suites. The standard configuration included unrelated broken specifications. Two existing correction tests used stale numeric action positions after Approval Status was introduced. Their selectors now use the action titles and the rerun passed.
- .NET tests: `dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj --no-restore --filter 'FullyQualifiedName~A_stale_request_update|FullyQualifiedName~A_stale_model_batch|FullyQualifiedName~Removing_a_link_preserves|FullyQualifiedName~A_model_update_retires|FullyQualifiedName~Close_is_idempotent|FullyQualifiedName~DocumentApprovalNativeReversalTests' -m:2 -p:OutDir=<temporary directory>` passed all 11 tests. The fixture registers the independent detail-read context against the same test store and configures the InMemory transaction warning consistently. The earlier 39-test run had 12 failures before those fixture fixes. A separate reproduction confirmed that the existing attachment-ownership query also fails translation in InMemory. That query was outside the four changes and still needs SQL Server acceptance.
- ESLint checked the 13 changed frontend files with the repository configuration. Git whitespace checks passed in the affected repositories with CRLF treated as a line ending. Packet drift check passed all eight entries.

Suggested commits by repository.

- Frontend `fix(corrections): recover draft cleanup and export failures`
- Backend `fix(corrections): guard stale edits and closed approval reversal`
- Documentation `docs(corrections): record remediation results`
