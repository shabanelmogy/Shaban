# Limousine — current state

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Latest review | [2026-12-06 booking through financial closure](LIMOUSINE_FEATURE_REVIEW.md#booking-through-financial-closure) |
| Latest implementation | [Entry-to-close corrections](LIMOUSINE_ENTRY_TO_CLOSE_CORRECTIONS_FINAL_RECONCILIATION.md) |
| Earlier reconciliation | [LIMOUSINE_FIXES_FINAL_RECONCILIATION.md](LIMOUSINE_FIXES_FINAL_RECONCILIATION.md) (130 KB) |

See the [document coverage](LIMOUSINE_FEATURE_REVIEW.md#coverage-by-owning-rule), [45 module service overrides](LIMOUSINE_FEATURE_REVIEW.md#overrides-and-forwarders) and [screen data decisions](LIMOUSINE_FEATURE_REVIEW.md#screen-data-and-correction-decisions). Tenant 1007 still needs source documents for trip and invoice repair. Three exact settings duplicates were retired.

The December 6 implementation addresses all six source findings. Generation replays an operation identity, booking edits check the loaded revision, and an operational trip keeps its automatically assigned vehicle during a notes-only edit. Reset clears the applied selection, mode switches confirm discard, and all Single invoices display their period.

The six December 4 corrections remain present in source. Draft generation reserves a trip portion, final approval posts its journal, and the invoice reaches Closed when effective allocations equal its gross.

## 2026-12-02 round

- Contract: [LIMOUSINE_REVIEW_FIXES_CONTRACT_FREEZE.md](LIMOUSINE_REVIEW_FIXES_CONTRACT_FREEZE.md); plan in the project document `LIMOUSINE_END_TO_END_REVIEW_PLAN.md`.
- Trip tax on charges after discount; discount cannot exceed charges (add, update, finish).
- Limousine invoice Void from `/Invoice` releases the trip billed balance; posted invoices stay non-editable.
- Correct finish for a finished trip with no live invoice, with a required reason and history action `FinishCorrected`.
- `AllowsWorkflowReversal` blocks Finished, Cancelled and NoShow trips.
- Retroactive record of consolidated (Single) invoices and `LimousineInvoiceTrip` (owner migration `20261201053249_check`).
- Invoice list location confirmed: `/Invoice/limousine`; generation `/LimousineInvoice/create`; guide corrected.
- No-show trips are billable: charges entered when marking no-show, correctable with a reason until invoiced (contract amendment).
- External vehicle cost: kept on the trip as in Speed; trips list filter by supplier for reconciling the supplier bill (contract amendment). Automatic posting waits for settings.
- Trip number is the tenant balance key. The hosted database records migration `20261202185418_TripBookingUniqueNo`.
- Deferred: quotation to trip, tariff pricing; customer tax exemption, tax-inclusive prices and unread billing settings wait for the cross-screen settings review.

## Summary (2026-10-31)

- Tariff matrix, collapsible tariff sections, booking branch, explicit forced assignment, quantity precision, paged utilization with complete export, and on-demand finish tax reads are covered by the earlier reconciliation.

## Contracts and plans in force

- [Fixes plan](LIMOUSINE_FIXES_MAINTENANCE_EVOLUTION_PLAN.md) and [base review](LIMOUSINE_FULL_STACK_REVIEW.md).
- Contracts: [trips](LIMOUSINE_TRIPS_CONTRACT_FREEZE.md), [trip billing](LIMOUSINE_TRIP_BILLING_CONTRACT_FREEZE.md), [quotation](LIMOUSINE_QUOTATION_CONTRACT_FREEZE.md), [masters](LIMOUSINE_MASTERS_CONTRACT_FREEZE.md), [continuation](LIMOUSINE_CONTINUATION_CONTRACT_FREEZE.md).
- Detailed work files in `Limousine/`.

## Pending

- Owner verification of the 2026-12-02 contract (seven checks in its last section).

- Full automatic time/distance/waiting charges, tax categories and quotation conversion with trip capacity: partial reference parity.
- Build, tests, demo coverage and runtime acceptance.

See “Open findings” for the December 6 review and “Partial-invoice arithmetic” for the older regression case.
