# Workshop menu corrections

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Authorization | 2026-12-06, implement the confirmed findings in the Workshop menu review |

| Slice | Existing owner and decision |
|---|---|
| Invoicing and close | The Job write lock serializes invoice creation, Job update and close. Keep the immutable customer while any effective linked invoice exists. The workshop source-invoice editor also keeps the linked debtor fixed. On close reject inconsistent existing debtor links, even when the submitted request has no invoice. Retain editable invoice charges and the independent invoice approval step. |
| Invoice state | One server predicate for effective Invoice and MiscellaneousInvoice links by tenant and JobNo. Live, non-void invoices count for the grid/filter, duplicate prevention and close. A posted, live, non-void journal is additionally required for Gate Pass. Add HasPostedInvoice to the mixed grid and closing summary and HasInvoice to Job details. Lubrication returns false flags. No schema change. |
| Labour evidence | Protect the identity and presence of a labour line with recorded time. Reject Job/group/line removal or worker reassignment until time is removed using the existing audited time-log operation. Preserve other editable inputs. Use the Job transaction lock shared by time and aggregate writers. |
| Route access | Apply the frozen JobEstimation requirements to list, detail, create, edit and report. Restore mixed-list entry for the exact grid operation and at least one visible record type, preserving the server-side per-type filters and existing branch checks. Restore Job and Work Order entry/actions only where current endpoint grants and UI prerequisites can be reconciled. Unknown scope or unsupported inherited endpoints confer no new permission. |
| Catalogue ownership | Clarify what the existing Labour Activities screen writes and which lookup supplies tariff and Job options. A unified catalogue, data mapping or new master-data editor requires a separate domain decision. |

Job list uses the shared grid/action menu (UI5–7). Close uses the existing local action-dialog controls (UI9/13/22). Job editor uses the existing routed template and owned collections (UI13/14). Access uses the shared route policy and API resolver (UI26). Invariant checks go in JobService before tracked mutations (BE8/14/15). Workshop Guide explains the revised operator sequence. Verify focused backend scenarios, Angular compilation, permission tests and changed-file lint. Business decisions in the source review stay open.
