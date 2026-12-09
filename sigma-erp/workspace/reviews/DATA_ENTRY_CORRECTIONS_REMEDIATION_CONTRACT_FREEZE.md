# Data Entry Corrections remediation

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Authority | Owner authorized the four confirmed findings from the December 7 review |

Scope and acceptance cases are in the [end-to-end review](DATA_ENTRY_CORRECTIONS_FULL_STACK_REVIEW.md). The approved list with a controlled dialog (UI01) and normal entity services (BE13) remain the feature shape.

| Owner and rule | Frozen implementation |
|---|---|
| Existing detail profiles and BE8 transaction boundary | Each detail response carries an opaque edit version derived from the current editable data and request state. PUT and internal bulk update require that version. Compare under the existing write lock before any retirement or mapping. Return the shared 409 conflict on mismatch. Create remains version-free. No schema change or experimental-data backfill is required. |
| EditorDialog and ConfirmationDialog, UI10/13/18 | Try normal cleanup on discard. If it fails, retain the cleanup retry and allow the user to explicitly confirm leaving with remaining private draft files. Use the same exit path for Cancel, X, Escape and navigation. File grants and live-link protections remain in their existing owners. |
| Shared approval source reader, Master4 | A closed correction request cannot reverse an approval decision. View continues to show the closed source state. The shared decision service and dialog consume the same capability. Acquire the correction write lock before resolving the source for an approval decision so the capability check and decision cannot straddle Close. |
| Shared data table/export and state feedback, UI8/22 | Retry reruns the failed list or export operation. Export retry uses the failed applied query while that query is current. Mutation errors retain an operation-specific message and require the user to start the row action and confirmation again. |
| Bilingual in-app guide and acceptance, Master7 | Describe version conflicts, cleanup recovery and output retry. Run targeted regressions and review all three scoped diffs. Verify actual dialog and permission behavior in owner application acceptance. |
