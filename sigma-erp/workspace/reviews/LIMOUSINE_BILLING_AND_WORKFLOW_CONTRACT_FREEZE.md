# Limousine billing and workflow corrections

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Authorized scope | 2026-12-04. Implement the six [review findings](LIMOUSINE_FEATURE_REVIEW.md) and reconcile the module guide with unified invoice approval. |

| Concern | Owning rule and source | Accepted behavior |
|---|---|---|
| Invoice pricing | BE8/15, InvoiceService → LimousineBillingService.PriceAsync | Price only Finished and NoShow trips under existing writer locks and branch checks. Preserve the rounded proportional share within bounds that keep both the current and remaining net and tax nonnegative. |
| Tax precision | UI19/BE15, FinancialNumberPolicyResolver and TaxPolicyService | Both trip and quotation amounts use the tenant's ledger-compatible base precision for automatic and manual tax. Preserve the optional zero policy. |
| Correct finish | UI09 action dialog shape, Workshop close-job reference, TripBooking finish dialog and list projection | Expose nullable finishedAt as action data, retain the exact stored time for an unchanged correction, require an actual time if missing. First finish defaults to scheduled drop-off. |
| Dispatch | BE8, TripBookingService.ValidateInternalVehicleAsync | Validate type in all internal vehicle dispatches. Only overlap checks are optional under the existing setting. Forced assignment retains its existing overlap guard. |
| Preview | UI19/22, priced action dialog and documentTax | Recompute automatic tax after both settings reads succeed and on edits. Preserve saved optional zero on load and manual entries. |
| Guide | Master7, registered bilingual limousine guide | Explain draft balance reservation, final approval and release on void. |

On correction, a null finish timestamp means to retain the actual timestamp read under the write lock. An explicit value replaces it. First finish always requires an explicit timestamp. No schema, route, permission, migration or new business state is required.
