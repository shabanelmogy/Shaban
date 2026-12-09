# Limousine entry-to-close corrections

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Evidence | [December 6 findings](LIMOUSINE_FEATURE_REVIEW.md#open-findings), [cleanup inventory](LIMOUSINE_FEATURE_REVIEW.md#screen-data-and-correction-decisions), and [overrides](LIMOUSINE_FEATURE_REVIEW.md#overrides-and-forwarders) |

## Scope and ordered slices

1. Keep the existing TripBooking routed aggregate and action dialogs (UI02/09, BE8/14). Protect the editable snapshot with the existing eight-byte SQL row version. Wrap assignment and dispatch in the same tenant TripBooking write lock already used for booking creation and editing. Compare the SQL row version before changing fields or owned documents and advance it on child-only edits.
2. Keep the existing dedicated generation API and shared draft writer (UI08, BE8/15). Give each new Generate submission a client UUID. Persist the key and normalized request hash on every invoice in its batch in the same transaction. An exact replay under the same tenant returns the original IDs subject to current branch access. A changed request using that key, or a request where an original invoice has since been deleted, returns a conflict. A distinct key allows a deliberate second part within the existing cap.
3. Reconcile the existing invoice editor with UI13 and UI17: clear the applied result when Reset cannot search, confirm a mode change with a dirty selection, use a two-month range control, and display a Single invoice's persisted period regardless of line count. Expose the saved IsBulk flag in the detail DTO. Keep the existing Vouchers route and bilingual guide.
4. Simplify the forwarding methods confirmed in review. Reconcile source, affected tests, changed-file lint, the targeted schema migration and data inventory.

## Operator and API decisions

| Concern | Decision and evidence |
|---|---|
| Vehicle continuity | Preserve the saved automatic choice when the current internal vehicle type, driver, planned window and automatic option stay the same on an Assigned, Dispatched or Started trip. An explicit change still goes through resource validation and branch checks. TripBooking owns these decisions. |
| Edit baseline | Detail returns the row version and Update/UpdateList require it. A stale editor receives a localized 409 and retains its draft until the operator reviews the latest details. Existing rowversion schema already supports the contract. |
| Ambiguous invoice response | Keep the exact request available to retry in the open editor. Block changed inputs while that result is unresolved. An explicit departure uses the shared unsaved-changes confirmation. Distinct deliberate submissions use new keys. |
| Existing illustration and policy | Speed explains trip lifecycle and generation, Odoo illustrates draft versus posting/settlement, and Sigma's existing frozen rules govern state, amounts, permissions and invoice branches. No upstream parity redesign is included. |
| Data correction | Preserve confirmed financial history. Existing trips with missing branch, stop, supplier or driver and invoices missing journals need the actual booking/financial evidence listed in the review. Conflicting or unproven replacements are pending. Existing valid rows receive no new operation key. |
| Migration/rollback | Add two nullable columns and a filtered lookup index on the derived invoice table. Roll application and schema forward together. Removing this schema after new submissions loses retry identities, so rollback requires resolving outstanding operations first. |

## Verification

Check stale and child-only snapshots, automatic vehicle continuity and concurrent allocation. Check exact retry, changed payload conflict and two intentional parts. Exercise Single Reset, cancelled and accepted mode switches, cross-month date entry and one-trip Single view/print. Verify deployed columns/index, migration history and existing invoice count on the experimental target. Browser and ledger scenarios remain owner verification.
