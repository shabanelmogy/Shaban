# Limousine review fixes — contract freeze

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Date | 2026-12-02 |
| Plan | Project doc `claude/LIMOUSINE_END_TO_END_REVIEW_PLAN.md` (PLAN-00) |
| Authorization | Owner, 2026-12-02: «اكيد الضريبة بعد الخصم، والباقى شوف الانسب ونفذ الخطة» |
| Excluded | ZATCA integration (owner deferred 2026-12-02) |
| Mode | Source-only. No builds, tests, browser, database, migrations or commits |

## Decisions

| # | Decision | Outcome | Basis |
|---|---|---|---|
| D1 | Trip tax base | Tax is calculated on `Charges − Discount`. Customer exemption (`PartnerBillingInfo.TaxRule`) and tax-inclusive prices (`TaxInclusion`, `AllPricesWithoutTax`) are deferred to the cross-screen settings review. A discount may not exceed the charges. Manual tax (when `AllowTaxEditingInLimoTrip`) is kept as entered. Saved trips are not recalculated; an unbilled trip uses the new rule on its next update or finish | Owner decision |
| D2 | Limousine invoice correction | Option A now: Void is supported for limousine invoices through the shared invoice action. A voided invoice no longer counts toward the trip billed balance, so the trip becomes billable again. Draft → Approve posting (option B) stays the target and is not implemented here | Recommended option; same flag-only void policy as rental |
| D3 | NoShow billing | Amended 2026-12-02: no-show trips are billable. The user enters the no-show charges when marking no-show (default: the saved trip price); see the amendment below | Owner: «نحاسب عليه»، والمبلغ يكتبه الموظف |
| D4 | Correcting a finished trip | Option A: a Finished trip with no billed portion can be corrected through the Finish dialog with a required reason (≤ 500). History records a new action `FinishCorrected = 9` | Recommended option |
| D5 | External vehicle cost | Recorded on the trip, reconciled against the supplier bill (amendment below). No automatic posting | Speed reference; posting needs link-account settings |
| D6 | Balance key / trip number uniqueness | Keep the trip number as the balance key; enforce one trip per number per tenant with a unique index (amendment below) | Data check clean (2026-12-02) |
| D7 | Quotation → Trip | Deferred (remains Missing) | Needs capacity/consumption contract |
| D8 | Tariff → Trip | Deferred (manual charges remain) | Needs pricing contract |
| D9 | Saved billing settings without a reader | Deferred to the cross-screen settings review | Owner, 2026-12-02 |
| D10 | Limousine invoice screen location | Keep current code: list at `/Invoice/limousine` (tab of the shared invoice list), generation at `/LimousineInvoice/create`, saved invoice at `/LimousineInvoice/view/:id`. The guide is corrected | Verified routes in `invoice.routes.ts` and `limousineinvoice.routes.ts` |

## Retroactive record: consolidated (Single) invoices

Implemented 2026-11-30 → 2026-12-01 without a prior freeze; recorded here as the
current contract (Keep).

- `POST LimousineInvoice/Generate` request: `invoiceDate`, `mode` (`Bulk = 0` default, `Single = 1`), `customerId`, `branchId`, `fromDate`, `toDate`, `description` (≤ 1000), `items[{tripBookingId, totalAmount}]`.
- Bulk: one invoice per selected trip. Single: one invoice for one customer and one branch, one `LimousineInvoiceTrip` line per trip; period defaults to the trips' pickup dates.
- Every new invoice writes its trips to `LimousineInvoiceTrip`; older invoices without lines are read through header `TripNo`.
- A consolidated invoice (more than one line) is read-only (`LimousineInvoiceConsolidatedReadOnly`).
- Response: `Result<LimousineInvoiceGenerationResultVM>` with `invoiceIds`, `invoiceNumbers`, `generatedCount`, `trips[{tripBookingId, tripNo, invoiceId, invoiceNo, customerName, totalAmount}]`.
- Schema: table `LimousineInvoiceTrip` and `IX_LimousineInvoice_TripNo` came in the owner migration `20261201053249_check`.

## Source contract of this slice

| Concern | Owner | Rule |
|---|---|---|
| Discount guard | `TripBookingService.ValidateRequiredAndAmounts`, `FinishCoreAsync` | `Discount > Charges` (or `> TripCharges` at finish) fails with `TripBookingDiscountExceedsCharges` |
| Tax base | `TripBookingService.ResolveTripTaxAsync` | Taxable amount = `Charges − Discount` for Add, Update and Finish |
| Finish history | `FinishCoreAsync` | Notes record the resolved tax, not the entered tax |
| Finish correction | `FinishCoreAsync`, `TripBookingFinishVM.CorrectionReason` | Allowed from Finished only when the trip has no live billed portion; reason required ≤ 500; same validations as Finish; action `FinishCorrected`; success key `TripBookingFinishCorrected` |
| Billed portions | `LimousineInvoiceScope.Portions` | Invoices whose journal is voided are excluded from every billed balance |
| Void | `InvoiceActionService` | `LimousineInvoice` is supported for Void only (not UnApprove). `CanVoid` uses the existing mutable rules (no allocations, no live credit notes). Lock order adds `LimousineInvoice` before `InvoiceBase`. After the void is saved, each trip of the invoice refreshes its `Invoiced` flag |
| Approval reader | `DocumentApprovalSourceReader.AllowsWorkflowReversal` | TripBooking is reversible only while New, Assigned, Dispatched or Started |
| List read | `TripBookingListVM.Discount` | Added for the finish preview |
| UI preview | TripBooking editor and Finish dialog | Preview tax on `charges − discount`; the server stays authoritative |
| UI correction | TripBooking list | `Correct finish` action for Finished, unbilled, unrestricted rows; same Finish permission; required reason field |
| UI void | `action-policy.ts` | `void` added for `limousineBulk` and `limousineSingle`; visibility still comes from server `canVoid` |

No entity, EF configuration or migration change. `TripBookingAction` is stored as `int`.

## Owner verification

1. Trip with charges 1000, discount 100: tax preview and saved tax use 900.
2. Discount above charges is rejected on save and on finish.
3. Finish a trip, then use Correct finish with a reason; history shows the correction.
4. Generate an invoice for a trip; Correct finish is no longer offered.
5. Void the invoice from `/Invoice`; the trip returns to the invoice candidates with its full remaining amount.
6. A voided invoice with receipts or credit notes cannot be voided (existing guards).
7. Approval workspace: a finished trip shows as not reversible.

## Amendment — billable no-show (2026-12-02)

Owner: no-show trips are charged; the employee enters the amount (no settings
default while settings are under review).

| Concern | Owner | Rule |
|---|---|---|
| Mark no-show | `TripBookingService.MarkNoShowAsync` (now under the `LimousineInvoice` lock) | `TripBookingNoShowVM` adds `Charges`, `Tax`, `CorrectionReason`. With charges: non-negative, money scale, discount ≤ charges, tax on `Charges − Discount` (manual tax when allowed). Older clients without charges keep the saved trip price |
| Correct no-show | same | Allowed from NoShow only when no live billed portion exists; reason required ≤ 500; charges required; history action `NoShowCorrected = 10`; success key `TripBookingNoShowCorrected` |
| Eligibility | `LimousineInvoiceScope.EligibleTrips`, `LimousineInvoiceService.GenerateCoreAsync` | Finished **or NoShow** trips with a positive remaining balance; message `LimousineBillingTripNotFinished` updated |
| UI | TripBooking list | No show opens a dialog (charges, tax preview, notes); `Correct no-show charges` for unbilled NoShow rows; invoice action for Finished and NoShow rows; `tripBookingAccess.noShow` adds the settings, tax and money reads that the dialog loads |

Known effects for owner review:

- Existing NoShow trips keep their saved trip price and now appear among invoice candidates. Review them (or correct their charges) before generating invoices.
- `LIMO_DAILY_REVENUE_REPORT` counts Finished trips only; no-show revenue is not in that report until its contract is amended.
- `TRIP_BOOKING_ACCESS_CONTRACT_FREEZE` lists the earlier no-show requirement; this amendment supersedes it for the no-show action.

Owner checks: mark a dispatched trip as no-show with charges 200 and discount 0 → tax on 200, trip appears in invoice candidates; correct the charges before invoicing; after invoicing, correction is rejected.

## Amendment — external vehicle cost (2026-12-02)

Owner: «شوف المناسب وطبقه». Reference: the Speed trip screens
(`C0920` createOrEdit, `C0925` trips index) store `supplierCharges` and the
supplier on the trip only when the vehicle is external, clear them otherwise,
and offer a supplier filter on the trips list. No supplier bill or journal entry
is created from the trip there.

Decision: keep the same model. The supplier's own bill (Purchases) is the
accounting document for the cost; the trip record is the reconciliation source.
An automatic supplier bill or cost journal at finish is not built now: it needs a
cost account in the limousine link accounts and a supplier tax rule, both in the
settings that wait for the cross-screen settings review.

| Concern | Owner | Rule |
|---|---|---|
| Store | `TripBookingService` (existing) | `SupplierId` and `SupplierCharges` kept for external-vehicle trips; cleared for internal trips; non-negative, money scale |
| Filter | `TripBookingService.ApplyTripBookingFilters` | New list filter `supplierId`: external-vehicle trips of that supplier |
| UI | TripBooking list | Advanced filter `Supplier` (permission `Supplier.Lookup`, `tripBookingFilters.supplierId`) |
| Not changed | — | No grid column for supplier charges: list columns are an exact set in `LimousineWorkspaceConfiguration` (settings review). Supplier charges stay visible in the trip details |

Owner check: two external trips for supplier A and one for supplier B; filter
by A on the trips list → only A's two trips; internal trips never appear.

## Amendment — trip number uniqueness (2026-12-02)

Data check by the owner, live trips: no duplicate trip numbers per subscription,
no empty numbers, no number shared across branches (all three queries empty).

Source evidence: `TripBooking` is not a configured document sequence in
`CodeCreateService`, so `Repository.AddAsync` numbers each new trip
`TRIPBOOKING-<ticks>`; trip creation runs under the trip document lock and no
view model writes `No`. Numbers are therefore unique by construction today.

Decision: keep `TripNo` as the billing balance key (invoice lines, legacy
headers, list, candidates and generation all keep matching by number). Moving
the balance to `TripBookingId` would touch every billing read for no gain once
the number is guaranteed unique. The database now guarantees it.

| Concern | Owner | Rule |
|---|---|---|
| Column | `TripBookingConfig` | `No` becomes `nvarchar(100)` (was `nvarchar(max)`, which cannot be indexed) |
| Index | `TripBookingConfig` | `UX_TripBooking_Subscription_No`: unique on (`SubscriptionId`, `No`), filter `[No] IS NOT NULL`. Soft-deleted trips are included, so a number is never reused |
| Migration | Owner | `dotnet ef migrations add TripBookingUniqueNo` (SiGma.DataAccess), review that it only alters `No` and creates the index, then apply |

Owner check before applying (all rows, deleted included; both must return nothing):

```sql
SELECT SubscriptionId, No, COUNT(*) FROM TripBooking
WHERE No IS NOT NULL GROUP BY SubscriptionId, No HAVING COUNT(*) > 1;
SELECT Id, No FROM TripBooking WHERE LEN(No) > 100;
```
