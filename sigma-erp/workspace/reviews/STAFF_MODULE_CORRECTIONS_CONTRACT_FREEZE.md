| Field | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |

# Staff module corrections

On 2026-12-03 the owner authorized implementing the [confirmed review findings](STAFF_MODULE_FULL_STACK_REVIEW.md) and using suitable experimental values for the eight documented rows.

| Concern | Owning rule and reference | Frozen decision |
|---|---|---|
| Alerts access and reads | UI26/UI28 and Customer Alerts' current-session route, read and optional lookup policy | Use existing Staff.Alerts for route, menu, results and export. A staff-selected filter also requires Staff.Lookup in both layers. Cancel and hide data on access or session loss. Restart the unfiltered report when a selected employee becomes unavailable. Keep the existing server-side list/paging contract. |
| Daily and batch attendance | BE8 and the existing StaffService duty write | Reuse the joining-date boundary and localized message. The daily writer requires a populated shift on every saved row, so every submitted day must be on or after joining. Date checks precede mutation under the existing Staff write lock. |
| Redundant forwarding | Master5 05/03 and BaseService | Bind report refresh to the existing search action. Keep one balances retry entry and one alerts refresh entry. Reuse inherited deletion for numeric rows with the existing operation context. |
| Experimental data | Master5 data readiness and current date/storage contracts | Verify the target and existing row values. Set document expiry to one year after issue. Choose available movement dates on or after joining, preserving employee, branch, duration, signed amounts and saved payroll. Use a single guarded SQL transaction. |

The UI guide documents the adopted alerts grant and optional picker. The work needs no model change or migration.
