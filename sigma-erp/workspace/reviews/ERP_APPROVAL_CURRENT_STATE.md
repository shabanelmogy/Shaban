# ERP document approvals

| Field | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Latest round | 2026-12-14 · original inventory at SiGma `75fd8122` and Angular `e49c832c`, direct approval rechecked at SiGma `a177d6a8` |

Use the [screen register](ERP_APPROVAL_SCREEN_REVIEW_TRACKER.md#current-approval-routes) for the 76 document keys, entry points and policy picker. The [inventory](ERP_APPROVAL_DOCUMENT_INVENTORY.md) retains the original numbering, including the excluded generic Agreement. Screen coverage does not establish that every native action is blocked by workflow.

- [Inline decisions](ERP_APPROVAL_INLINE_DECISION_CONTRACT_FREEZE.md) and [step reversal](ERP_APPROVAL_UNAPPROVE_CONTRACT_FREEZE.md) govern assigned levels. The register also covers direct approval when no levels exist.
- [Unified invoice posting](UNIFIED_INVOICE_APPROVAL_FEATURE_REVIEW.md#current-invoice-approval) records the six keys and the difference from the December 3 policy requirement. For these sources, direct or final approval and posting share a transaction.

The later [direct eligibility check](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGma.Business/Services/Administration/UsersAndSystem/Approvals/DocumentApprovalService.cs#L700) excludes CustomerDeposit, NonRentalMovement, VehicleExpense and ChangeRequestModel even when there are no levels. The [conditional picker](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGma.Business/Services/Administration/UsersAndSystem/Approvals/DocumentApprovalService.cs#L58) retains history independently. Verify the [four exceptions](SystemAudit/DOCUMENT_LIFECYCLE_MATRIX.md#exceptions) separately from direct approval on eligible keys.

Pending owner checks include the direct path with no policy and an empty policy, disabled levels, a pending attempt after a settings change, view-only branches, stale decisions, posting failure and retry. Verify the linked receipt from deposits and policy visibility with and without prior history. No runtime or database acceptance is recorded in this round.
