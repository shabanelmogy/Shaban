| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |

# Support menu remediation contract

7 December 2026. Owner authorized implementation of findings S1–S5 in [the review](SUPPORT_MENU_FULL_STACK_REVIEW.md). Keep the earlier request cells, statuses, SLA selection and snapshot rules, create payloads, filters and full Excel output.

| Slice | Source owner and target | Acceptance |
|---|---|---|
| Files | Shared FileStore, private upload helpers, static-path rejection, permission resolver and shared FileLink. Only the multipart request action can publish new attachments. The authenticated reader reuses SupportRequest.View and verifies exact path ownership on a live request in the caller's tenant. Saved paths keep the existing tenant/folder/name format. | Generic media upload/delete reject this folder. Static access is blocked. Private reads use no-store, and missing or inaccessible content yields no file. Pending-file cleanup remains inside the creation workflow. A legacy file would require a verified filesystem relocation with its existing path preserved. The reviewed experimental tenant had no saved files. No schema change. |
| Route and editor access | CurrentAccessGuard, RouteAccessPolicyRegistry, shared action permissions, EditorDialog and existing current-session lifetime policy. Request View controls list/detail/export/attachment read. Create and Edit require their own operation plus View and Available in the UI. Close requires View and Close. Agreement write editors require View, the corresponding write operation and Validate for the existing advisory name check. | Menu visibility and direct routes agree. View-only actors do not start editors or point actions. Denial during preparation cancels reads. A sent write can settle without publishing stale data to another access context. |
| SLA lifecycle | SLA Service removal and shared tenant SQL write lock used by the request, both correction consumers, and SLA mutation owners. | A live primitive reference in any of the three consumers prevents deletion. Check and save are serialized with writers that change eligibility or reference IDs. Historical snapshots and expiry semantics remain as reviewed. |
| Progress and guide | Shared state message for dialog preparation, EditorDialog save feedback, shared grid/page loading, bilingual support guide. | One preparation status per dialog, errors and retry remain actionable. Both languages explain protected file access and operation prerequisites. |

Source baselines are the October frozen contract, the December full-stack review, UI01 modal lists and the Workshop Job list pattern, UI13/22/26/28, and BE08 shared transaction lock. Execute slices in API-first order, qualify with focused tests and changed-file lint, then reconcile producer/consumer wiring and the in-app guide. Browser and deployed-file acceptance remain owner checks. Rollback must retain static-path rejection wherever private files are in use.
