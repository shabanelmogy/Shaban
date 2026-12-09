# Administration corrective implementation

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Authorized baseline | [Entry-to-close findings](ADMINISTRATIONS_ENTRY_TO_CLOSE_FULL_STACK_REVIEW.md) |

| Scope | Decision, owner and evidence |
|---|---|
| Agreement import | The two Lease CSVs add a required EndDate with time, matching the ordinary Lease editor and the service's chronological check. The typed request and mapping carry that value to the existing field. All four import writers persist the resolved branch ID. Lease still requires Branch and Rental retains its optional Branch input. The EF owner enforces the saved header scope and the vehicle lookup preserves the existing requirement to be able to transact for the vehicle branch. |
| Import result | Keep the current chunk size, partial commits and explicit submit UI06/05. Count a chunk as saved only after the persistence owner reports success. Failed and skipped rows remain available for correction. No automatic retry. |
| Email templates | Use the result of the single scoped commit after the shared keyed upsert. The route, template-type key and existing input and feedback owners remain the same. |
| In-app help | Expose the existing standalone Approval Documents and Data Reset topics in the system subgroup and explain the updated import format in both languages. |

Owner follow-up excluded the Settings menu and its child screens. The HRM draft was withdrawn. Historical closed import evidence and linked contact-group reclassification have material policy decisions. The corrections above do not require either decision. No schema migration or historical data repair is required for these corrections.
