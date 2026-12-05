# Limousine — current state

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Latest review | [2026-12-04 end-to-end findings](LIMOUSINE_FEATURE_REVIEW.md) |
| Latest implementation | [Billing and workflow reconciliation](LIMOUSINE_BILLING_AND_WORKFLOW_FINAL_RECONCILIATION.md) |
| Earlier reconciliation | [LIMOUSINE_FIXES_FINAL_RECONCILIATION.md](LIMOUSINE_FIXES_FINAL_RECONCILIATION.md) (130 KB) |

The six 2026-12-04 findings are implemented. They cover invoice eligibility, partial VAT allocation, base-currency tax precision, actual finish preservation, dispatch validation and tax previews. The bilingual guide now explains draft reservation and final approval.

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
- Trip number is the tenant balance key. Migration `20261202185418_TripBookingUniqueNo` exists in source. Database application is unverified.
- Deferred: quotation to trip, tariff pricing; customer tax exemption, tax-inclusive prices and unread billing settings wait for the cross-screen settings review.

## Summary (2026-10-31)

- Confirmed fixes implemented: tariff matrix (trip type × tariff group × rate type), mandatory assignment as an explicit event with a saved reason, booking branch independent of the vehicle, precision and cache corrections.
- The rate editor is back to the original tariff sections as collapsible sections (owner's choice after a layout diagnosis).
- Utilization report: first page of 120 rows, then batches on scroll; totals cover the whole period; print and Excel fetch a separate complete response.
- Trip list: termination tax loads only when the termination dialog opens (9 → 7 source reads).
- Trip booking: two horizontal tabs; general data split into six vertical tabs.
- Tariff report: one tab per section of the report response.
- Migration `20261031081301_PreserveTransportationTripDatesAndQuantityPrecision` was edited at the owner's request to drop and re-add the rate check constraint around the type change.

## Contracts and plans in force

- [Fixes plan](LIMOUSINE_FIXES_MAINTENANCE_EVOLUTION_PLAN.md) and [base review](LIMOUSINE_FULL_STACK_REVIEW.md).
- Contracts: [trips](LIMOUSINE_TRIPS_CONTRACT_FREEZE.md), [trip billing](LIMOUSINE_TRIP_BILLING_CONTRACT_FREEZE.md), [quotation](LIMOUSINE_QUOTATION_CONTRACT_FREEZE.md), [masters](LIMOUSINE_MASTERS_CONTRACT_FREEZE.md), [continuation](LIMOUSINE_CONTINUATION_CONTRACT_FREEZE.md).
- Detailed work files in `Limousine/`.

## Pending

- Owner verification of the 2026-12-02 contract (seven checks in its last section).

- Full automatic time/distance/waiting charges, tax categories and quotation conversion with trip capacity: partial reference parity.
- Database migration history, build, tests and runtime acceptance.

See “Findings” and “Partial-invoice arithmetic” in the latest review.
